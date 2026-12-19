#!/usr/bin/python3
"""Naushnikning play/pause tugmasi bosilganda "toggle" chiqaradi.

GNOME media tugmalarni MPRIS orqali faol pleerga uzatadi; bu skript
har bir PlaybackStatus o'zgarishini "toggle" satri bilan bildiradi.
"""
import sys
from gi.repository import GLib, Gio


def on_change(conn, sender, obj, iface, sig, params):
    try:
        if iface != "org.mpris.MediaPlayer2.Player":
            return
        changed = params[1]
        if changed.lookup_value("PlaybackStatus", None) is not None:
            sys.stdout.write("toggle\n")
            sys.stdout.flush()
    except Exception:
        pass


def main() -> None:
    bus = Gio.bus_get_sync(Gio.BusType.SESSION, None)
    bus.signal_subscribe(
        None,
        "org.freedesktop.DBus.Properties",
        "PropertiesChanged",
        None,
        "org.mpris.MediaPlayer2.Player",
        0,
        on_change,
    )
    loop = GLib.MainLoop()
    loop.run()


if __name__ == "__main__":
    main()
