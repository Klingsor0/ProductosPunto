#!/usr/bin/env python3
"""Stream one numbered Hyprland workspace to a Waybar custom module."""

import json
import os
from pathlib import Path
import socket
import subprocess
import sys


def query(command):
    return json.loads(subprocess.check_output(["hyprctl", "-j", command], timeout=2))


def main():
    workspace_id = int(sys.argv[1])
    label = sys.argv[2]
    output = os.environ["WAYBAR_OUTPUT_NAME"]
    event_socket = (
        Path(os.environ["XDG_RUNTIME_DIR"]) / "hypr"
        / os.environ["HYPRLAND_INSTANCE_SIGNATURE"] / ".socket2.sock"
    )
    placement_events = {
        "createworkspacev2", "destroyworkspacev2", "moveworkspacev2",
        "monitoraddedv2", "monitorremovedv2", "configreloaded",
    }
    owner = None
    previous = None
    urgent = False
    payload = ""

    with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as connection:
        connection.connect(str(event_socket))
        with connection.makefile(encoding="utf-8", errors="replace") as events:
            event = "configreloaded"
            while True:
                if event in placement_events:
                    owner = next(
                        (item["monitor"] for item in query("workspaces") if item["id"] == workspace_id),
                        None,
                    )
                if event == "urgent" and owner == output:
                    address = payload.removeprefix("0x")
                    urgent = urgent or any(
                        client["address"].removeprefix("0x") == address
                        and client["workspace"]["id"] == workspace_id
                        for client in query("clients")
                    )
                if event in placement_events or event in {"workspacev2", "focusedmon", "urgent"}:
                    state = {"text": "", "class": ""}
                    if owner == output:
                        active = any(
                            monitor["name"] == output and monitor["activeWorkspace"]["id"] == workspace_id
                            for monitor in query("monitors")
                        )
                        if active:
                            urgent = False
                        style = "active" if active else "urgent" if urgent else ""
                        state = {"text": label, "class": style}
                    if state != previous:
                        print(json.dumps(state), flush=True)
                        previous = state

                line = events.readline()
                if not line:
                    return
                event, _, payload = line.rstrip("\n").partition(">>")


if __name__ == "__main__":
    main()
