<p align="center"><img src="docs/hunter-at-dawn.jpg" width="100%" alt="The hunter's view at dawn: a rifle on a window ledge, art deco towers rising out of a sea of clouds"></p>

# DEAD ANGLE

One hunter watches the city through a scope. Everyone else climbs a tower, does the jobs and gets out by the roof before dawn.
A first-person game for 2 to 10 players on Mac and Windows, or alone against computers.

## Download

| | |
|---|---|
| **[Download for Mac](https://github.com/Applescotch123/dead-angle-download/releases/latest/download/DEAD-ANGLE-mac.zip)** | macOS 13 or newer (Intel Macs: macOS 11 or newer), 98 MB |
| **[Download for Windows](https://github.com/Applescotch123/dead-angle-download/releases/latest/download/DEAD-ANGLE-windows.zip)** | Windows 10 or 11, 64-bit, 76 MB |

Free. Every version and what changed: [Releases](https://github.com/Applescotch123/dead-angle-download/releases).

[![Plays on Windows and Mac](https://github.com/Applescotch123/dead-angle-download/actions/workflows/check.yml/badge.svg)](https://github.com/Applescotch123/dead-angle-download/actions/workflows/check.yml) Each new version is downloaded, started and played by itself on a fresh Windows PC and a fresh Mac: both games, and a game hosted and joined by address.

## Open it

**Mac**
1. Double-click the zip, then move **DEAD ANGLE** to your Applications folder.
2. Double-click it. The first time, macOS stops it, because the game is not signed by Apple yet. Click **Done**.
3. Open **System Settings → Privacy & Security**, scroll down to "DEAD ANGLE was blocked" and click **Open Anyway**. Confirm with your password. From then on it opens with a double-click.
4. If macOS asks whether the game may find devices on your local network, or accept incoming connections, click **Allow**. Friends need that to join you.

**Windows**
1. Right-click the zip, **Extract All**, **Extract**. Started from inside the zip, the game cannot find its files.
2. Open the **DEAD ANGLE** folder and double-click **DEAD ANGLE.exe**.
3. The first time, Windows says "Windows protected your PC", because the game is not signed yet. Click **More info**, then **Run anyway**.
4. When you host a game, Windows asks whether the game may use the network. Tick **Private networks** and click **Allow access**. Friends need that to join you.

## Play together

1. Everybody: **PLAY WITH FRIENDS**. Everybody needs the same version: the game says so if not.
2. One of you: **HOST A GAME**. The lobby shows the address to send. **COPY** puts it on the clipboard.
3. The others: paste it under **ADDRESS OF THE HOST** and click **JOIN**.

The game asks the host's router to let friends from other homes in by itself. The lobby tells the host how that went:

| The lobby says | What it means |
|---|---|
| Friends join with 81.… | Send that address: anybody can join, from anywhere. |
| Friends at home join with 192.168.… | Friends on the same Wi-Fi can join with it. For friends elsewhere, see below. |

**Friends from other homes cannot join?** Two ways, the same as in most games without servers:
- **Port forwarding:** in your router's settings, send **port 24545 (UDP)** to your computer. Friends then join with your internet address.
- **Tailscale** (free, for Mac and Windows, [tailscale.com](https://tailscale.com)): everybody installs it and joins the same network. Friends join with the host's Tailscale address, which begins with 100. This also works when your internet provider shares one address among many homes.

## The game

- **The runners** climb the tower floor by floor and do its jobs: cut the right wire, find the wrong sum, turn two keys at once, open the safe. Then they call the helicopter and get out by the roof. Walk, don't run: then you spot the hunter's traps from 4 m.
- **The hunter** watches from a window across the street, with a rifle and a few bullets. They move between windows, switch the lights, lock doors, and set traps in the first half minute.
- **The rat:** one runner may secretly help the hunter.
- **SNIPERS ONLY:** everybody has a rifle, in a dark quarter of the city. The last one standing wins.
- **Alone:** **THE ESCAPE** and **SNIPERS ONLY** on the first screen start a game against computers.

- **New here?** **LEARN TO PLAY** on the first screen: eight short stages, back and forth with the arrow keys.
- **Everything is unlocked** in this version: every outfit, accessory, ashtray and rifle hangs in the **WARDROBE**, under YOURS.
- **Voices:** hold **V** to talk. **SETTINGS, VOICE**; on a Mac, first click **SWITCH IT ON** there.

**SETTINGS** lists every key. Settings, coins and clothes stay on your computer.

## Credits

Made with the [Godot Engine](https://godotengine.org) (MIT licence). Uses GodotSteam (MIT licence); Steam is not needed. Every licence is in the game under **CREDITS**.
