# Amphetamine — manual post-install configuration

`install.sh` installs the Amphetamine app (via `mas`). The rest below **cannot be
automated** — it's GUI-driven, needs an admin password, and one piece is a
root-owned `sudoers` file — so do it **once per machine**, by hand.

**Goal:** keep the Mac awake with the lid closed, on battery *or* adapter, so
remote tools (e.g. Rex) stay reachable.

## Steps (per machine)

1. **Launch Amphetamine** (menu-bar pill icon) and set it to open at login
   (Amphetamine → Preferences → General, or System Settings → Login Items).
2. **Allow lid-closed awake:** pill icon → **Quick Preferences** →
   **uncheck "Allow system sleep when display is closed."**
3. **Start a session:** pill icon → **Start New Session** → **Indefinitely**.
   (Nothing keeps the Mac awake until a session is running.)
4. **Approve Power Protect** (Apple Silicon — prompted on the first
   Closed-Display session): authenticate with Touch ID / admin password. This
   lets Amphetamine survive plugging/unplugging power during a lid-closed
   session. Manual installer, if the in-app prompt ever fails:
   <https://x74353.github.io/Amphetamine-Power-Protect/>
5. **Fail-safe (only if needed):** if Closed-Display Mode doesn't hold, install
   **Amphetamine Enhancer** and enable its **"Closed-Display Mode Fail-Safe."**
6. **Test:** session on → close the lid → unplug/replug the adapter → connect to
   Rex from another machine. If it stays reachable, you're done.

## What Power Protect installs (for reference / reversal)

- `~/Library/Application Scripts/com.if.Amphetamine/powerProtect.scpt`
- `/private/etc/sudoers.d/amphetamine_powerProtect` — makes exactly
  `pmset -a disablesleep 1` and `pmset -a disablesleep 0` passwordless; nothing
  else. Reverse via Amphetamine's preferences (removes Power Protect), or delete
  that sudoers file.

## Caveats

With sleep suppressed the Mac never sleeps, so on battery it drains to empty, and
a closed lid means less airflow and more heat. Start a session when you need it
and **End Session** when you don't, rather than leaving it on permanently.
