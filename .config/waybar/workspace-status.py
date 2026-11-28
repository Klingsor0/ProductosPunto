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
    workspace_id = sys.argv[1]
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
    workspaces = {}
    workspace_ids = {}
    active_id = None
    previous = None
    urgent = False
    payload = ""

    with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as connection:
        connection.connect(str(event_socket))
        with connection.makefile(encoding="utf-8", errors="replace") as events:
            event = "configreloaded"
            while True:
                if event in placement_events:
                    entries = query("workspaces")
                    workspaces = {str(item["id"]): item["monitor"] for item in entries}
                    workspace_ids = {item["name"]: str(item["id"]) for item in entries}
                    active_id = next(
                        (str(monitor["activeWorkspace"]["id"]) for monitor in query("monitors")
                         if monitor["name"] == output),
                        None,
                    )
                elif event == "workspacev2":
                    switched_id, _, name = payload.partition(",")
                    if switched_id not in workspaces:
                        switched_id = workspace_ids.get(name)
                    if workspaces.get(switched_id) == output:
                        active_id = switched_id

                state = {"text": "", "class": ""}
                if workspaces.get(workspace_id) == output:
                    active = active_id == workspace_id
                    if active:
                        urgent = False
                    elif event == "urgent" and not urgent:
                        address = payload.removeprefix("0x")
                        urgent = any(
                            client["address"].removeprefix("0x") == address
                            and str(client["workspace"]["id"]) == workspace_id
                            for client in query("clients")
                        )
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
