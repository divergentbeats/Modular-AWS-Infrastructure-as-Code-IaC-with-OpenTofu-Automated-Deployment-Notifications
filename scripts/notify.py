#!/usr/bin/env python3
"""Send deployment confirmation email via Apprise (Gmail SMTP)."""

from __future__ import annotations

import argparse
import os
import sys
from pathlib import Path
from urllib.parse import quote

from dotenv import load_dotenv

ENV_PATH = Path(__file__).resolve().parent.parent / ".env"
load_dotenv(ENV_PATH)


def _require_env(name: str) -> str:
    value = os.getenv(name, "").strip()
    if not value:
        print(f"Missing {name} in {ENV_PATH}", file=sys.stderr)
        sys.exit(1)
    return value


def main() -> int:
    parser = argparse.ArgumentParser(description="Notify recipient after IaC resource creation.")
    parser.add_argument("--service", required=True, help="AWS service name (e.g. S3, Lambda)")
    parser.add_argument("--name", required=True, help="Resource name or identifier")
    parser.add_argument("--arn", required=True, help="Resource ARN")
    parser.add_argument("--region", required=True, help="AWS region")
    args = parser.parse_args()

    smtp_user = _require_env("SMTP_USER")
    smtp_password = _require_env("SMTP_APP_PASSWORD")
    recipient = _require_env("RECIPIENT_EMAIL")

    import apprise

    body = (
        "DevOps Lab OpenTofu — deployment confirmation\n\n"
        f"Service: {args.service}\n"
        f"Name:    {args.name}\n"
        f"ARN:     {args.arn}\n"
        f"Region:  {args.region}\n"
    )

    url = (
        f"mailtos://{quote(smtp_user, safe='')}:{quote(smtp_password, safe='')}@smtp.gmail.com:465"
        f"/?to={quote(recipient, safe='')}&from={quote(smtp_user, safe='')}&format=html&mode=ssl"
    )

    app = apprise.Apprise()
    app.add(url)

    title = f"[devops-lab] {args.service} created: {args.name}"
    if not app.notify(body=body.replace("\n", "<br/>"), title=title):
        print("Apprise failed to send notification", file=sys.stderr)
        return 1

    print(f"Notification sent to {recipient}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())