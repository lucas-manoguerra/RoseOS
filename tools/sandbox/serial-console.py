#!/usr/bin/env python3
"""Connect the local terminal to the RoseOS QEMU serial console socket."""
from __future__ import annotations

import os
import select
import socket
import sys
import termios
import tty

SOCKET_PATH = "/iso-work/roseos-serial.sock"


def main() -> int:
    client = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    try:
        client.connect(SOCKET_PATH)
    except OSError as error:
        print(f"Cannot connect to {SOCKET_PATH}: {error}", file=sys.stderr)
        print("Start the VM with tools/sandbox/run-vm.sh first.", file=sys.stderr)
        return 1

    stdin_fd = sys.stdin.fileno()
    old_settings = None
    if sys.stdin.isatty():
        old_settings = termios.tcgetattr(stdin_fd)
        tty.setraw(stdin_fd)

    print("\r\nConnected to RoseOS serial console. Press Ctrl+] to disconnect.\r\n", file=sys.stderr)
    try:
        while True:
            readable, _, _ = select.select([client, stdin_fd], [], [])
            if client in readable:
                data = client.recv(4096)
                if not data:
                    break
                os.write(sys.stdout.fileno(), data)
            if stdin_fd in readable:
                data = os.read(stdin_fd, 4096)
                if not data or b"\x1d" in data:
                    break
                client.sendall(data)
    except KeyboardInterrupt:
        pass
    finally:
        if old_settings is not None:
            termios.tcsetattr(stdin_fd, termios.TCSADRAIN, old_settings)
        client.close()
        print("\r\nDisconnected from RoseOS serial console.", file=sys.stderr)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
