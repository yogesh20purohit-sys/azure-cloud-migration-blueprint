#!/usr/bin/env python3
"""Post-cutover endpoint DNS, TLS, and HTTP smoke validator."""

import argparse
import socket
import ssl
import sys
import time
import urllib.error
import urllib.request
from urllib.parse import urlparse


def check_endpoint(url: str, timeout: int = 10) -> bool:
    parsed = urlparse(url)
    host = parsed.hostname
    port = parsed.port or (443 if parsed.scheme == "https" else 80)

    try:
        resolved_ip = socket.gethostbyname(host)
        start = time.perf_counter()
        req = urllib.request.Request(url, method="GET")
        context = ssl.create_default_context() if parsed.scheme == "https" else None
        with urllib.request.urlopen(req, timeout=timeout, context=context) as resp:
            elapsed_ms = (time.perf_counter() - start) * 1000
            print(f"[PASS] {url} -> IP={resolved_ip}:{port} HTTP={resp.status} Latency={elapsed_ms:.1f}ms")
            return 200 <= resp.status < 400
    except (urllib.error.URLError, socket.gaierror, ssl.SSLError) as exc:
        print(f"[FAIL] {url} -> {exc}")
        return False


def main() -> int:
    parser = argparse.ArgumentParser(description="Validate post-cutover Azure endpoints.")
    parser.add_argument("--endpoints", nargs="+", required=True, help="List of HTTP/HTTPS URLs to verify.")
    args = parser.parse_args()

    results = [check_endpoint(url) for url in args.endpoints]
    return 0 if all(results) else 1


if __name__ == "__main__":
    sys.exit(main())
