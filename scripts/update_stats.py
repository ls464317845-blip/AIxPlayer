#!/usr/bin/env python3
"""Fetch GitHub repo stars & release downloads, append daily snapshot, and render separate SVGs."""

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


def nice_max(val: int, min_floor: int = 8) -> int:
    if val <= min_floor:
        return min_floor
    # Round up to a multiple of 4 so 4 grid intervals are always clean integers
    raw = int(val * 1.15) + 1
    step = max(4, 10 ** (len(str(raw)) - 1))
    if raw <= step * 2:
        step = max(4, step // 2)
    rounded = ((raw + step - 1) // step) * step
    return ((rounded + 3) // 4) * 4


def render_single_chart(
    history: list[dict],
    metric_key: str,
    title: str,
    unit_label: str,
    accent: str,
    out_path: Path,
) -> None:
    recent = history[-30:]
    latest = recent[-1]
    prev = recent[-2] if len(recent) >= 2 else latest

    now_val = int(latest[metric_key])
    delta = now_val - int(prev[metric_key]) if len(recent) >= 2 else 0
    delta_str = f"+{delta}" if delta >= 0 else str(delta)

    width, height = 600, 340
    pad_l, pad_r, pad_t, pad_b = 58, 28, 96, 52
    plot_w = width - pad_l - pad_r
    plot_h = height - pad_t - pad_b

    vals = [int(d[metric_key]) for d in recent]
    y_min = 0
    y_max = nice_max(max(vals) if vals else 0, min_floor=8)
    n = len(recent)

    def x_pos(idx: int) -> float:
        if n == 1:
            return pad_l + plot_w * 0.12
        return pad_l + (idx / (n - 1)) * plot_w

    def y_pos(v: int) -> float:
        ratio = (v - y_min) / max(1, y_max - y_min)
        return pad_t + plot_h * (1.0 - ratio)

    pts = [(x_pos(i), y_pos(v)) for i, v in enumerate(vals)]

    def pts_str(p: list[tuple[float, float]]) -> str:
        return " ".join(f"{x:.1f},{y:.1f}" for x, y in p)

    def area_path(p: list[tuple[float, float]]) -> str:
        if len(p) <= 1:
            return ""
        base_y = pad_t + plot_h
        coords = " ".join(f"L {x:.1f} {y:.1f}" for x, y in p)
        return f"M {p[0][0]:.1f} {base_y:.1f} {coords} L {p[-1][0]:.1f} {base_y:.1f} Z"

    # Horizontal grid lines (5 ticks, 4 intervals)
    grid_lines = []
    for k in range(5):
        frac = k / 4.0
        gy = pad_t + plot_h * (1.0 - frac)
        tick_val = int(round(y_min + (y_max - y_min) * frac))
        stroke_attr = 'stroke="#334155" stroke-width="1.2"' if k == 0 else 'stroke="#1E293B" stroke-width="1" stroke-dasharray="4 4"'
        grid_lines.append(
            f'<line x1="{pad_l}" y1="{gy:.1f}" x2="{width - pad_r}" y2="{gy:.1f}" {stroke_attr}/>'
        )
        grid_lines.append(
            f'<text x="{pad_l - 10}" y="{gy + 4:.1f}" text-anchor="end" class="font-base axis-y">{tick_val}</text>'
        )

    # X axis date labels (up to 6 labels)
    x_labels = []
    step_x = max(1, (n - 1) // 5) if n > 1 else 1
    label_indices = set(range(0, n, step_x))
    label_indices.add(n - 1)
    for i in sorted(label_indices):
        date_short = str(recent[i]["date"])[5:]  # MM-DD
        xp = x_pos(i)
        x_labels.append(
            f'<text x="{xp:.1f}" y="{pad_t + plot_h + 22}" text-anchor="middle" class="font-base axis-x">{date_short}</text>'
        )

    # Line / area / points
    area_el = f'<path d="{area_path(pts)}" fill="url(#areaGrad)"/>' if len(pts) > 1 else ""
    line_el = (
        f'<polyline fill="none" stroke="{accent}" stroke-width="2.6" stroke-linecap="round" '
        f'stroke-linejoin="round" points="{pts_str(pts)}"/>'
        if len(pts) > 1
        else f'<line x1="{pad_l}" y1="{pts[0][1]:.1f}" x2="{width - pad_r}" y2="{pts[0][1]:.1f}" '
             f'stroke="{accent}" stroke-width="1.4" stroke-opacity="0.35" stroke-dasharray="5 5"/>'
    )

    circles = "\n  ".join(
        f'<circle cx="{x:.1f}" cy="{y:.1f}" r="4" fill="#0F172A" stroke="{accent}" stroke-width="2.2"/>'
        for x, y in pts
    )

    # Value callout on the latest point
    lx, ly = pts[-1]
    latest_label = (
        f'<text x="{lx:.1f}" y="{max(pad_t + 12, ly - 10):.1f}" text-anchor="middle" '
        f'class="font-base val-tag">{now_val}</text>'
    )

    date_range = (
        f'{recent[0]["date"]} ~ {recent[-1]["date"]}'
        if len(recent) > 1
        else f'{recent[0]["date"]}'
    )

    svg = f"""<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {width} {height}" width="{width}" height="{height}" role="img" aria-label="{title}">
  <defs>
    <linearGradient id="bgGrad" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" stop-color="#0A0F1E"/>
      <stop offset="100%" stop-color="#0F172A"/>
    </linearGradient>
    <linearGradient id="areaGrad" x1="0%" y1="0%" x2="0%" y2="100%">
      <stop offset="0%" stop-color="{accent}" stop-opacity="0.28"/>
      <stop offset="100%" stop-color="{accent}" stop-opacity="0.0"/>
    </linearGradient>
    <style>
      .font-base {{ font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", "PingFang SC", "Microsoft YaHei", sans-serif; }}
      .title {{ font-size: 18px; font-weight: 700; fill: #F8FAFC; }}
      .subtitle {{ font-size: 12px; fill: #94A3B8; }}
      .pill-text {{ font-size: 13px; font-weight: 600; fill: #F1F5F9; }}
      .axis-y {{ font-size: 11.5px; fill: #94A3B8; }}
      .axis-x {{ font-size: 11.5px; fill: #94A3B8; }}
      .axis-title {{ font-size: 11.5px; fill: {accent}; font-weight: 600; }}
      .val-tag {{ font-size: 12px; font-weight: 700; fill: {accent}; }}
    </style>
  </defs>

  <rect width="{width}" height="{height}" rx="16" fill="url(#bgGrad)"/>

  <!-- Header -->
  <text x="26" y="38" class="font-base title">{title}</text>
  <text x="26" y="58" class="font-base subtitle">{date_range} · 最近 {len(recent)} 天</text>

  <!-- Summary Pill -->
  <rect x="410" y="22" width="164" height="36" rx="10" fill="#131C33" stroke="{accent}" stroke-opacity="0.55" stroke-width="1.2"/>
  <circle cx="428" cy="40" r="4.5" fill="{accent}"/>
  <text x="440" y="44.5" class="font-base pill-text">{now_val} ({delta_str} 今日)</text>

  <!-- Y Axis Title -->
  <text x="{pad_l - 10}" y="{pad_t - 12}" text-anchor="end" class="font-base axis-title">{unit_label}</text>

  <!-- Grid -->
  {"".join(grid_lines)}

  <!-- Data -->
  {area_el}
  {line_el}
  {circles}
  {latest_label}

  <!-- X Axis Dates -->
  {"".join(x_labels)}
  <text x="{width - pad_r}" y="{pad_t + plot_h + 40}" text-anchor="end" class="font-base subtitle">日期 (UTC+8)</text>
</svg>
"""
    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(svg, encoding="utf-8")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo", default=os.environ.get("GITHUB_REPOSITORY", "youppos/AIxPlayer"))
    parser.add_argument("--data", type=Path, required=True)
    parser.add_argument("--stars-svg", type=Path, required=True)
    parser.add_argument("--downloads-svg", type=Path, required=True)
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

    render_single_chart(
        history=history,
        metric_key="stars",
        title="Stars 每日趋势",
        unit_label="次数",
        accent="#F59E0B",
        out_path=args.stars_svg,
    )
    render_single_chart(
        history=history,
        metric_key="downloads",
        title="Releases 下载量每日趋势",
        unit_label="次数",
        accent="#38BDF8",
        out_path=args.downloads_svg,
    )
    print(f"Updated stats for {today}: stars={stars}, downloads={downloads}")


if __name__ == "__main__":
    main()
