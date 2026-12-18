#!/usr/bin/env python3
"""Fetch GitHub repo stars & release downloads, append daily snapshot, and render SVG."""

from __future__ import annotations

import argparse
import datetime as dt
import json
import os
import urllib.request
from pathlib import Path


def github_get_json(url: str, token: str | None) -> object:
    headers = {
        "Accept": "application/vnd.github+json",
        "User-Agent": "AIxPlayer-Stats-Bot",
    }
    if token:
        headers["Authorization"] = f"Bearer {token}"
    req = urllib.request.Request(url, headers=headers)
    with urllib.request.urlopen(req, timeout=30) as resp:
        return json.loads(resp.read().decode("utf-8"))


def fetch_repo_stats(repo: str, token: str | None) -> tuple[int, int]:
    repo_info = github_get_json(f"https://api.github.com/repos/{repo}", token)
    stars = int(repo_info.get("stargazers_count", 0))  # type: ignore[union-attr]

    total_downloads = 0
    page = 1
    while True:
        releases = github_get_json(
            f"https://api.github.com/repos/{repo}/releases?per_page=100&page={page}",
            token,
        )
        if not releases:
            break
        for rel in releases:  # type: ignore[attr-defined]
            for asset in rel.get("assets", []):
                total_downloads += int(asset.get("download_count", 0))
        if len(releases) < 100:  # type: ignore[arg-type]
            break
        page += 1

    return stars, total_downloads


def nice_max(val: int, min_floor: int = 5) -> int:
    if val <= min_floor:
        return min_floor
    # Round up to a clean tick multiple
    step = max(1, 10 ** (len(str(val)) - 1))
    if val <= step * 2:
        step = max(1, step // 2)
    return ((val + step - 1) // step) * step


def render_svg(history: list[dict], out_path: Path) -> None:
    recent = history[-30:]
    latest = recent[-1]
    prev = recent[-2] if len(recent) >= 2 else latest

    stars_now = int(latest["stars"])
    dl_now = int(latest["downloads"])
    stars_delta = stars_now - int(prev["stars"]) if len(recent) >= 2 else 0
    dl_delta = dl_now - int(prev["downloads"]) if len(recent) >= 2 else 0

    stars_delta_str = f"+{stars_delta}" if stars_delta >= 0 else str(stars_delta)
    dl_delta_str = f"+{dl_delta}" if dl_delta >= 0 else str(dl_delta)

    width, height = 1200, 460
    pad_l, pad_r, pad_t, pad_b = 82, 82, 105, 68
    plot_w = width - pad_l - pad_r
    plot_h = height - pad_t - pad_b

    dl_vals = [int(d["downloads"]) for d in recent]
    star_vals = [int(d["stars"]) for d in recent]

    dl_min = 0
    dl_max = nice_max(max(dl_vals) if dl_vals else 0, min_floor=10)
    star_min = 0
    star_max = nice_max(max(star_vals) if star_vals else 0, min_floor=5)

    n = len(recent)

    def x_pos(idx: int) -> float:
        if n == 1:
            return pad_l + plot_w / 2
        return pad_l + (idx / (n - 1)) * plot_w

    def y_dl(v: int) -> float:
        ratio = (v - dl_min) / max(1, dl_max - dl_min)
        return pad_t + plot_h * (1.0 - ratio)

    def y_star(v: int) -> float:
        ratio = (v - star_min) / max(1, star_max - star_min)
        return pad_t + plot_h * (1.0 - ratio)

    dl_pts = [(x_pos(i), y_dl(v)) for i, v in enumerate(dl_vals)]
    star_pts = [(x_pos(i), y_star(v)) for i, v in enumerate(star_vals)]

    def pts_str(pts: list[tuple[float, float]]) -> str:
        return " ".join(f"{x:.1f},{y:.1f}" for x, y in pts)

    def area_path(pts: list[tuple[float, float]]) -> str:
        if not pts:
            return ""
        base_y = pad_t + plot_h
        if len(pts) == 1:
            x, y = pts[0]
            return f"M {x - 40:.1f} {base_y:.1f} L {x - 40:.1f} {y:.1f} L {x + 40:.1f} {y:.1f} L {x + 40:.1f} {base_y:.1f} Z"
        coords = " ".join(f"L {x:.1f} {y:.1f}" for x, y in pts)
        return f"M {pts[0][0]:.1f} {base_y:.1f} {coords} L {pts[-1][0]:.1f} {base_y:.1f} Z"

    # Grid lines (5 steps)
    grid_lines = []
    for k in range(5):
        frac = k / 4.0
        gy = pad_t + plot_h * (1.0 - frac)
        dl_tick = int(round(dl_min + (dl_max - dl_min) * frac))
        star_tick = int(round(star_min + (star_max - star_min) * frac))
        grid_lines.append(
            f'<line x1="{pad_l}" y1="{gy:.1f}" x2="{width - pad_r}" y2="{gy:.1f}" '
            f'stroke="#1E293B" stroke-width="1" stroke-dasharray="4 4"/>'
        )
        grid_lines.append(
            f'<text x="{pad_l - 12}" y="{gy + 4:.1f}" text-anchor="end" '
            f'class="font-base axis-dl">{dl_tick}</text>'
        )
        grid_lines.append(
            f'<text x="{width - pad_r + 12}" y="{gy + 4:.1f}" text-anchor="start" '
            f'class="font-base axis-star">{star_tick}</text>'
        )

    # X axis date labels (at most ~7 labels)
    x_labels = []
    step_x = max(1, (n - 1) // 6) if n > 1 else 1
    label_indices = set(range(0, n, step_x))
    label_indices.add(n - 1)
    for i in sorted(label_indices):
        date_short = str(recent[i]["date"])[5:]  # MM-DD
        xp = x_pos(i)
        x_labels.append(
            f'<text x="{xp:.1f}" y="{pad_t + plot_h + 24}" text-anchor="middle" '
            f'class="font-base axis-date">{date_short}</text>'
        )

    dl_circles = "\n    ".join(
        f'<circle cx="{x:.1f}" cy="{y:.1f}" r="4" fill="#0F172A" stroke="#38BDF8" stroke-width="2.2"/>'
        for x, y in dl_pts
    )
    star_circles = "\n    ".join(
        f'<circle cx="{x:.1f}" cy="{y:.1f}" r="4" fill="#0F172A" stroke="#F59E0B" stroke-width="2.2"/>'
        for x, y in star_pts
    )

    dl_poly = (
        f'<polyline fill="none" stroke="#38BDF8" stroke-width="2.8" stroke-linecap="round" '
        f'stroke-linejoin="round" points="{pts_str(dl_pts)}"/>'
        if len(dl_pts) > 1
        else ""
    )
    star_poly = (
        f'<polyline fill="none" stroke="#F59E0B" stroke-width="2.8" stroke-linecap="round" '
        f'stroke-linejoin="round" points="{pts_str(star_pts)}"/>'
        if len(star_pts) > 1
        else ""
    )

    date_range = (
        f'{recent[0]["date"]} ~ {recent[-1]["date"]}'
        if len(recent) > 1
        else f'{recent[0]["date"]}'
    )

    svg = f"""<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {width} {height}" width="{width}" height="{height}" role="img" aria-label="AIxPlayer Star 与下载量每日趋势">
  <defs>
    <linearGradient id="bgGrad" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" stop-color="#0A0F1E"/>
      <stop offset="50%" stop-color="#0F172A"/>
      <stop offset="100%" stop-color="#0B1224"/>
    </linearGradient>
    <linearGradient id="dlArea" x1="0%" y1="0%" x2="0%" y2="100%">
      <stop offset="0%" stop-color="#38BDF8" stop-opacity="0.28"/>
      <stop offset="100%" stop-color="#38BDF8" stop-opacity="0.0"/>
    </linearGradient>
    <linearGradient id="starArea" x1="0%" y1="0%" x2="0%" y2="100%">
      <stop offset="0%" stop-color="#F59E0B" stop-opacity="0.22"/>
      <stop offset="100%" stop-color="#F59E0B" stop-opacity="0.0"/>
    </linearGradient>
    <style>
      .font-base {{ font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", "PingFang SC", "Microsoft YaHei", sans-serif; }}
      .title {{ font-size: 22px; font-weight: 700; fill: #F8FAFC; }}
      .subtitle {{ font-size: 13px; fill: #94A3B8; }}
      .pill-text {{ font-size: 13.5px; font-weight: 600; fill: #F1F5F9; }}
      .axis-dl {{ font-size: 12px; fill: #38BDF8; font-weight: 500; }}
      .axis-star {{ font-size: 12px; fill: #F59E0B; font-weight: 500; }}
      .axis-date {{ font-size: 12px; fill: #94A3B8; }}
      .footer {{ font-size: 12px; fill: #64748B; }}
    </style>
  </defs>

  <rect width="{width}" height="{height}" rx="18" fill="url(#bgGrad)"/>

  <!-- Header -->
  <text x="44" y="48" class="font-base title">AIxPlayer · Star 与下载量每日趋势</text>
  <text x="44" y="72" class="font-base subtitle">统计周期：{date_range}（每日北京时间定时快照 · 最近 {len(recent)} 天）</text>

  <!-- Summary Pills -->
  <rect x="650" y="26" width="245" height="44" rx="12" fill="#131C33" stroke="#38BDF8" stroke-opacity="0.55" stroke-width="1.3"/>
  <circle cx="672" cy="48" r="5" fill="#38BDF8"/>
  <text x="686" y="53" class="font-base pill-text">Downloads: {dl_now} ({dl_delta_str})</text>

  <rect x="912" y="26" width="245" height="44" rx="12" fill="#131C33" stroke="#F59E0B" stroke-opacity="0.55" stroke-width="1.3"/>
  <circle cx="934" cy="48" r="5" fill="#F59E0B"/>
  <text x="948" y="53" class="font-base pill-text">Stars: {stars_now} ({stars_delta_str})</text>

  <!-- Axis Labels -->
  <text x="{pad_l - 12}" y="{pad_t - 14}" text-anchor="end" class="font-base axis-dl">下载量</text>
  <text x="{width - pad_r + 12}" y="{pad_t - 14}" text-anchor="start" class="font-base axis-star">Stars</text>

  <!-- Grid -->
  {"".join(grid_lines)}

  <!-- Areas & Lines -->
  <path d="{area_path(dl_pts)}" fill="url(#dlArea)"/>
  <path d="{area_path(star_pts)}" fill="url(#starArea)"/>
  {dl_poly}
  {star_poly}

  <!-- Points -->
  {dl_circles}
  {star_circles}

  <!-- X Axis Dates -->
  {"".join(x_labels)}

  <!-- Footer -->
  <text x="{width // 2}" y="{height - 16}" text-anchor="middle" class="font-base footer">Auto-updated daily via GitHub Actions (UTC+8) · Data stored in stats branch</text>
</svg>
"""
    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(svg, encoding="utf-8")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo", default=os.environ.get("GITHUB_REPOSITORY", "youppos/AIxPlayer"))
    parser.add_argument("--data", type=Path, required=True)
    parser.add_argument("--svg", type=Path, required=True)
    args = parser.parse_args()

    token = os.environ.get("GITHUB_TOKEN")
    stars, downloads = fetch_repo_stats(args.repo, token)

    tz_cn = dt.timezone(dt.timedelta(hours=8))
    today = dt.datetime.now(tz_cn).strftime("%Y-%m-%d")

    history: list[dict] = []
    if args.data.exists():
        history = json.loads(args.data.read_text(encoding="utf-8"))

    updated = False
    for entry in history:
        if entry.get("date") == today:
            entry["stars"] = stars
            entry["downloads"] = downloads
            updated = True
            break
    if not updated:
        history.append({"date": today, "stars": stars, "downloads": downloads})

    history.sort(key=lambda x: str(x.get("date", "")))
    args.data.parent.mkdir(parents=True, exist_ok=True)
    args.data.write_text(json.dumps(history, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")

    render_svg(history, args.svg)
    print(f"Updated stats for {today}: stars={stars}, downloads={downloads}")


if __name__ == "__main__":
    main()
