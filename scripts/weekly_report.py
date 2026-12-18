#!/usr/bin/env python3
"""Generate a weekly Markdown report for AIxPlayer stars and release downloads."""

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


def fetch_current_summary(repo: str, token: str | None) -> tuple[int, int, list[tuple[str, int]]]:
    repo_info = github_get_json(f"https://api.github.com/repos/{repo}", token)
    stars = int(repo_info.get("stargazers_count", 0))  # type: ignore[union-attr]

    releases = github_get_json(f"https://api.github.com/repos/{repo}/releases?per_page=10", token)
    total_downloads = 0
    release_rows: list[tuple[str, int]] = []
    for rel in releases:  # type: ignore[attr-defined]
        tag = str(rel.get("tag_name", "unknown"))
        rel_dl = sum(int(a.get("download_count", 0)) for a in rel.get("assets", []))
        total_downloads += rel_dl
        release_rows.append((tag, rel_dl))

    return stars, total_downloads, release_rows


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo", default=os.environ.get("GITHUB_REPOSITORY", "youppos/AIxPlayer"))
    parser.add_argument("--history", type=Path, required=True)
    parser.add_argument("--md-out", type=Path, required=True)
    args = parser.parse_args()

    token = os.environ.get("GITHUB_TOKEN")
    owner = args.repo.split("/")[0]
    stars_now, dl_now, release_rows = fetch_current_summary(args.repo, token)

    history: list[dict] = []
    if args.history.exists():
        history = json.loads(args.history.read_text(encoding="utf-8"))

    tz_cn = dt.timezone(dt.timedelta(hours=8))
    now_cn = dt.datetime.now(tz_cn)
    week_ago_date = (now_cn - dt.timedelta(days=7)).strftime("%Y-%m-%d")

    baseline = None
    if history:
        older = [h for h in history if str(h.get("date", "")) <= week_ago_date]
        baseline = older[-1] if older else history[0]

    stars_delta = stars_now - int(baseline["stars"]) if baseline else 0
    dl_delta = dl_now - int(baseline["downloads"]) if baseline else 0
    base_date = baseline["date"] if baseline else now_cn.strftime("%Y-%m-%d")

    stars_delta_str = f"+{stars_delta}" if stars_delta >= 0 else str(stars_delta)
    dl_delta_str = f"+{dl_delta}" if dl_delta >= 0 else str(dl_delta)

    rel_lines = "\n".join(f"| `{tag}` | **{cnt}** |" for tag, cnt in release_rows) or "| 暂无 | 0 |"

    md = f"""### 📊 AIxPlayer 每周数据周报（{now_cn.strftime('%Y-%m-%d')}）

> 对比基准日：`{base_date}` ｜ 统计时间：`{now_cn.strftime('%Y-%m-%d %H:%M')} (UTC+8)`

| 指标 | 当前累计 | 近 7 天变化 |
| :--- | :---: | :---: |
| ⭐️ **Stars** | **{stars_now}** | `{stars_delta_str}` |
| ⬇️ **Releases 下载量** | **{dl_now}** | `{dl_delta_str}` |

#### 各版本下载分布

| 版本 | 下载次数 |
| :--- | :---: |
{rel_lines}

cc @{owner}
"""
    args.md_out.parent.mkdir(parents=True, exist_ok=True)
    args.md_out.write_text(md, encoding="utf-8")
    print(f"Generated weekly markdown report: stars={stars_now} ({stars_delta_str}), downloads={dl_now} ({dl_delta_str})")


if __name__ == "__main__":
    main()
