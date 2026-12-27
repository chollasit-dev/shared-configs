"""List matching Codex chats without reading their messages."""

import argparse
import json
import os
from pathlib import Path
import sqlite3


def select_chats(connection, scope, cwd, level11, thread_id):
    connection.row_factory = sqlite3.Row
    chats = connection.execute("""
        SELECT id, cwd, rollout_path, COALESCE(NULLIF(name, ''), title) AS title
        FROM threads
        WHERE source NOT LIKE '%"subagent"%'
        ORDER BY updated_at DESC, id
    """)
    current_found = False
    for chat in chats:
        if scope == "this":
            if chat["id"] != thread_id:
                continue
            current_found = True
        else:
            directory = Path(chat["cwd"]).resolve()
            if not directory.is_relative_to(level11):
                continue
            if scope == "cwd" and directory != cwd:
                continue

        title = chat["title"] or ""
        if scope == "this" and not title.strip():
            raise SystemExit("Current chat title unavailable")
        if title.startswith("Issue: "):
            description = title.removeprefix("Issue: ").strip()
            if description:
                yield {**dict(chat), "description": description}

    if scope == "this" and not current_found:
        raise SystemExit("Current chat title unavailable")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("scope", choices=["all", "cwd", "this"])
    scope = parser.parse_args().scope
    cwd = Path.cwd()
    level11 = (Path.home() / "projects/jobs/level11").resolve()
    if scope == "cwd" and not cwd.is_relative_to(level11):
        parser.error("Current working directory is outside Level11")

    codex_home = Path(os.environ.get("CODEX_HOME", Path.home() / ".codex"))
    database = codex_home / "state_5.sqlite"
    with sqlite3.connect(database.resolve().as_uri() + "?mode=ro", uri=True) as connection:
        matches = select_chats(connection, scope, cwd, level11, os.getenv("CODEX_THREAD_ID"))
        print(json.dumps(list(matches), indent=2))


if __name__ == "__main__":
    main()
