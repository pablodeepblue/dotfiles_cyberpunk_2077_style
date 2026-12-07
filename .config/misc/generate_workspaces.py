
#!/usr/bin/env python3

import json
import os
import shutil
import subprocess
from pathlib import Path


def detect_main_output():
    # Sway / Wayland
    if os.environ.get("SWAYSOCK") and shutil.which("swaymsg"):
        outputs = json.loads(
            subprocess.check_output(
                ["swaymsg", "-t", "get_outputs", "-r"],
                text=True
            )
        )

        active = [o for o in outputs if o.get("active")]

        focused = next(
            (o for o in active if o.get("focused")),
            None
        )

        if focused:
            return focused["name"]

        if active:
            return active[0]["name"]

    # i3 / X11
    if shutil.which("xrandr"):
        result = subprocess.check_output(
            ["xrandr", "--query"],
            text=True
        )

        connected = []

        for line in result.splitlines():
            parts = line.split()

            if len(parts) >= 2 and parts[1] == "connected":
                connected.append(parts[0])

                if "primary" in parts:
                    return parts[0]

        if connected:
            return connected[0]

    raise RuntimeError("Could not detect a connected main display.")


def generate_config(output, maxws=11):
    lines = []

    # Workspace output assignment
    for i in range(1, maxws):
        lines.append(f"workspace {i} output {output}")

    lines.append("")

    # Workspace variables
    for i in range(1, maxws):
        lines.append(f'set $ws{i} "{i}"')

    lines.append("")

    # Keyboard mapping
    keys = list("1234567890")

    for i in range(1, maxws):
        key = keys[(i - 1) % 10]
        modifier = "Control+" if i > 10 else ""

        lines.append(
            f"bindsym $mod+{modifier}{key} workspace $ws{i}"
        )

    lines.append("")

    # Move containers between workspaces
    for i in range(1, maxws):
        key = keys[(i - 1) % 10]
        modifier = "Control+" if i > 10 else ""

        lines.append(
            f"bindsym $mod+Shift+{modifier}{key} "
            f"move container to workspace number $ws{i}"
        )

    return "\n".join(lines) + "\n"


def main():
    output = detect_main_output()

    config_file = Path(__file__).resolve().parent / "workspaces.conf"

    config_file.write_text(generate_config(output))

    print(f"Main display: {output}")
    print(f"Generated: {config_file}")


if __name__ == "__main__":
    main()
