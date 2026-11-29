"""JSON file storage for devices and pending command queue."""
import json
import threading
from pathlib import Path
from datetime import datetime


class Store:
    def __init__(self, data_dir="data"):
        self.dir = Path(data_dir)
        self.dir.mkdir(parents=True, exist_ok=True)
        self.devices_path = self.dir / "devices.json"
        self.commands_path = self.dir / "commands.json"
        self._lock = threading.RLock()
        self._devices = self._load(self.devices_path, {})
        self._commands = self._load(self.commands_path, {})

    def _load(self, path, default):
        try:
            if path.exists():
                return json.loads(path.read_text())
        except Exception:
            pass
        return default

    def _save(self, path, data):
        path.write_text(json.dumps(data, indent=2))

    # ------------------------------------------------------------------ #
    # Devices
    # ------------------------------------------------------------------ #
    def get_devices(self):
        with self._lock:
            return dict(self._devices)

    def set_device(self, device_id, info):
        with self._lock:
            entry = {
                **info,
                "registered_at": info.get("registered_at", datetime.now().isoformat()),
                "last_seen": datetime.now().isoformat(),
            }
            self._devices[device_id] = entry
            self._save(self.devices_path, self._devices)

    def heartbeat(self, device_id):
        with self._lock:
            if device_id in self._devices:
                self._devices[device_id]["last_seen"] = datetime.now().isoformat()
                self._save(self.devices_path, self._devices)

    # ------------------------------------------------------------------ #
    # Command queue
    # ------------------------------------------------------------------ #
    def pop_commands(self, device_id):
        """Return and clear all pending commands for a device."""
        with self._lock:
            cmds = self._commands.get(device_id, [])
            if cmds:
                self._commands[device_id] = []
                self._save(self.commands_path, self._commands)
            return list(cmds)

    def add_command(self, device_id, command):
        with self._lock:
            self._commands.setdefault(device_id, []).append(command)
            self._save(self.commands_path, self._commands)
