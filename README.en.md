<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/hero-en-gelap.svg">
    <img src="assets/hero-en-terang.svg" width="100%" alt="SuriotaDesk: a phone taps the office PC, an orange bridge grows to the computer, then a cursor appears there and opens a folder">
  </picture>
</p>

<p align="center">
  <a href="https://github.com/GifariKemal/SuriotaDesk/releases"><img alt="Release" src="https://img.shields.io/github/v/release/GifariKemal/SuriotaDesk?include_prereleases&label=version&color=1C5FA8&labelColor=12355B"></a>
  <a href="LICENSE"><img alt="License AGPL-3.0" src="https://img.shields.io/badge/license-AGPL--3.0-1C5FA8?labelColor=12355B"></a>
  <a href="https://github.com/rustdesk/rustdesk"><img alt="Based on RustDesk 1.5.5" src="https://img.shields.io/badge/based%20on-RustDesk%201.5.5-F2643D?labelColor=12355B"></a>
  <img alt="Rust and Flutter" src="https://img.shields.io/badge/made%20with-Rust%20%2B%20Flutter-1C5FA8?labelColor=12355B">
</p>

<p align="center">
  <a href="README.md">Bahasa Indonesia</a> | <b>English</b> | <a href="STYLING.md">Design guide</a> | <a href="https://gifarikemal.github.io/SuriotaDesk/">Clickable prototype</a>
</p>

<p align="center">
  <a href="#download"><img src="assets/menu-unduh-en.svg" height="42" alt="Download"></a>
  <a href="#how-it-works"><img src="assets/menu-cara-en.svg" height="42" alt="How it works"></a>
  <a href="#use-your-own-server"><img src="assets/menu-server-en.svg" height="42" alt="Your own server"></a>
  <a href="#security"><img src="assets/menu-aman-en.svg" height="42" alt="Security"></a>
  <a href="#license-and-copyright"><img src="assets/menu-lisensi-en.svg" height="42" alt="License"></a>
</p>

SuriotaDesk controls computers and phones remotely through a server you own. The engine is [RustDesk](https://github.com/rustdesk/rustdesk): Rust for the core, Flutter for the interface. This repo adds a brand, its own update path and install scripts. We built it for our team at PT Surya Inovasi Prioritas (SURIOTA) in Batam, Indonesia, and opened it to everyone.

**Who is it for?** IT teams that want to hold their own server and set up many devices with one script. We use the server and installer scripts in this repo ourselves. The SuriotaDesk branded app is still early. If you just need a ready-made remote desktop, [official RustDesk](https://rustdesk.com) is enough.

## What is available today

| | Status |
|---|---|
| **Windows x64** | released, and we use it. Tested between two laptops: click, scroll, typing and clipboard, both ways |
| **Windows ARM and Linux** | included in the release, but we have not tested these automated builds |
| **Android** | released. Phone controlling a computer: tested. Viewing the phone screen from a computer: tested. Controlling the phone from a computer: not tested in SuriotaDesk yet |
| **Your own server** | ready, and we run it with both the SuriotaDesk and official RustDesk clients |
| **Automatic updates** | on in Windows, tested on x64. Linux uses a timer we have not tested, Android is installed by hand |
| **New interface** | the main screen on Windows is done. The remote session bar, file transfer and phone screens come next |
| **Windows certificate, iPhone** | not scheduled |

## Download

<p>
  <a href="https://github.com/GifariKemal/SuriotaDesk/releases"><img src="assets/unduh-windows.svg" width="240" alt="Download for Windows x64, .exe"></a>
  <a href="https://github.com/GifariKemal/SuriotaDesk/releases"><img src="assets/unduh-linux.svg" width="240" alt="Download for Linux x64, .deb"></a>
  <a href="https://github.com/GifariKemal/SuriotaDesk/releases"><img src="assets/unduh-android.svg" width="240" alt="Download for Android universal, .apk"></a>
</p>

The buttons open the releases page. If the file for your device is not there, its build has not finished.

| Device | File | Notes |
|---|---|---|
| Windows 10/11, Intel or AMD | `rustdesk-<version>-x86_64.exe` | runs without installing. Installing needs `1.5.5-5` or newer; use the `.exe`, we have not tested the `.msi` |
| Windows on ARM | `rustdesk-<version>-aarch64.exe` | |
| Ubuntu and Debian | `rustdesk-<version>-x86_64.deb` or `-aarch64.deb` | |
| Android | `suriotadesk-<version>-universal.apk` | do not install an APK named `rustdesk-` from a *Pre-release*, it carries a test signature |

File names still start with `rustdesk-` because the build system and the updater look for that name.

> [!WARNING]
> The `.exe` has no code signing certificate yet, so Windows SmartScreen will warn you. Compare its SHA-256 with the one on the releases page before opening it: `Get-FileHash .\file-name.exe`

### Try it in three steps

1. Download and open the app on two devices. On Ubuntu or Debian: `sudo apt install ./rustdesk-<version>-x86_64.deb`
2. On the computer you want to control, note the **ID** and **one-time password** in its main window.
3. On the other device, type that ID, connect, then enter the password.

Without further setup this connection uses RustDesk's public server. To use your own, continue with [Use your own server](#use-your-own-server).

## How it works

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/cara-kerja-en-gelap.svg">
    <img src="assets/cara-kerja-en-terang.svg" width="640" alt="Devices register an ID with the server, connect directly, or are relayed by the server when the direct path is blocked">
  </picture>
</p>

The server does two jobs. `hbbs` keeps track of IDs and introduces devices to each other. `hbbr` passes data along when the network blocks a direct path. The session is encrypted between the two devices, so `hbbr` only forwards it.

<details>
<summary><b>The connection, step by step</b></summary>

1. **Register.** Both devices send their ID to `hbbs` and check in regularly.
2. **Look up.** Your device asks for the target ID. `hbbs` tells the target computer that someone wants to connect.
3. **Try the direct path.** Both devices open a connection to each other. If that works, the server is out of the path.
4. **Use the relay.** If the network blocks the direct path, both connect to `hbbr`, which forwards the encrypted data as is.
5. **Check permission.** The target computer asks for a password or for approval by the person in front of it. Only then is the screen sent.

</details>

## Use your own server

> [!IMPORTANT]
> Without your own server the app uses RustDesk's public servers. We do not offer a public server.

**You need** a Linux server with a public IP and Docker Compose, plus [uv](https://docs.astral.sh/uv/) and Python 3 on your laptop. Get this repo **on both the server and the laptop**, then run every command from its folder:

```bash
git clone https://github.com/GifariKemal/SuriotaDesk
cd SuriotaDesk
```

**1. On the server: open these ports** in the firewall:

| Port | Purpose |
|---|---|
| `21115/tcp` | NAT type test |
| `21116/tcp` and `21116/udp` | ID registration and connection setup |
| `21117/tcp` | relay |

Keep `21118` and `21119` closed unless you use the web client. Both trust an IP header that can be forged.

**2. On the server: start it**, then copy its public key. The key follows `Key:` in the log.

```bash
docker compose -f server/compose.yml up -d
docker compose -f server/compose.yml logs hbbs | grep "Key:"
```

**3. On your laptop: check it.** Every line should start with `OK`. The `--public` option also confirms that ports `21118` and `21119` are closed.

```bash
python server/check_server.py server.example.com PUBLIC_KEY --public
```

**4. On your laptop: create client packages** that carry your server's address and key:

```bash
uv run client/make_config.py server.example.com PUBLIC_KEY GifariKemal/SuriotaDesk
```

Without `GifariKemal/SuriotaDesk` at the end, the packages install the **official RustDesk client**.

**5. On each device: install.** Copy the files from `client/dist/` on the laptop to the device:

| Device | How |
|---|---|
| Windows | PowerShell as admin: `powershell -ExecutionPolicy Bypass -File install-windows.ps1` |
| Ubuntu, Debian | `sudo bash install-linux.sh` |
| Android | install `suriotadesk-<version>-universal.apk` from the [latest release](https://github.com/GifariKemal/SuriotaDesk/releases/latest), open Settings, tap the QR icon, then scan `android-qr.png` from the laptop screen |

For machines without an operator, add `-Unattended` on Windows or `--unattended` on Linux. The random password is shown once.

> [!TIP]
> Share `client/dist/` with your team only, because anyone holding the key can use your relay.

<details>
<summary><b>Setting the server in the app, without scripts</b></summary>

Open Settings > Network > ID/Relay server. Put your server's address in **ID server** and the public key from step 2 in **Key**. The other fields can stay empty.

</details>

<details>
<summary><b>The key leaked, or the server needs an update</b></summary>

- **Replace the key:** stop the server, delete `id_ed25519` and `id_ed25519.pub` from the `rustdesk-data` volume and start it again. The server creates a new key, and every client needs it.
- **Update the server:** change the image version in `server/compose.yml`, then run `docker compose -f server/compose.yml up -d`. IDs and the key stay, because they live in the volume.
- **Back up that volume.** If the key is lost, every client has to be set up again.

</details>

## Security

- **Sessions are encrypted** between the two devices. The relay forwards data it cannot read.
- **Set the server key on every client.** The key lets a client verify that it is talking to the right device.
- **The server owner can still see** which IDs and IP addresses connect to each other.
- **Windows files are not code signed yet.** Each file's SHA-256 is on the releases page, and the [build logs](https://github.com/GifariKemal/SuriotaDesk/actions) are public.
- **Who runs this:** PT Surya Inovasi Prioritas (SURIOTA), Batam, Indonesia, [suriota.com](https://suriota.com). The repo lives under its maintainer's GitHub account, and SURIOTA holds the update signing key.

## What it can do

All of these come from RustDesk:

- **Remote control:** screen, mouse, keyboard, clipboard and sound
- **Files:** send and fetch in both directions
- **Terminal:** a shell on the target computer without opening its screen
- **TCP tunnel:** bring a remote port to your laptop, such as RDP or a database
- **Unattended access:** a permanent password for servers and unstaffed machines
- **Remote power-on:** Wake-on-LAN, if the target supports it

### Compared with RustDesk

| | Official RustDesk | SuriotaDesk |
|---|---|---|
| Name, icons, colors | RustDesk | SuriotaDesk |
| Update source | `api.rustdesk.com` | this repo's releases page |
| Windows update signing key | held by RustDesk | held by SURIOTA |
| Automatic updates | opt-in | on by default |
| Android application ID | `com.carriez.flutter_hbb` | `com.suriota.desk` |
| Build targets | every platform | Windows, Linux (`.deb`), Android |

Every change is in [`suriota.patch`](suriota.patch), [`prepare.py`](prepare.py) and the [`tampilan`](tampilan) folder (the interface).

## Interface

**This is the app, not a mockup.** Taken from release `1.5.5-2` on Windows, set to Indonesian. The ID, password and device names are examples.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/aplikasi-windows-gelap.png">
  <img src="assets/aplikasi-windows-terang.png" width="100%" alt="SuriotaDesk on Windows: this device's ID and password on the left, five devices on the right, one of them online">
</picture>

### Where it is going

**The images below are not in the app yet.** They show the design we are working toward, with Indonesian text. Click to open the [prototype](https://gifarikemal.github.io/SuriotaDesk/): the connect buttons, search and dark mode all work.

<a href="https://gifarikemal.github.io/SuriotaDesk/">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/layar-windows-gelap.png">
    <img src="assets/layar-windows-terang.png" width="100%" alt="Windows prototype: the device list with one connected computer">
  </picture>
</a>

<p align="center">
  <img src="assets/layar-hp-1.png" width="23%" alt="iPhone prototype: device list">
  <img src="assets/layar-hp-2.png" width="23%" alt="iPhone prototype: controlling a computer">
  <img src="assets/layar-hp-3.png" width="23%" alt="Android prototype: sharing the screen with separate permissions">
  <img src="assets/layar-hp-4.png" width="23%" alt="Android prototype: incoming request from an unknown device">
</p>

From left to right: device list, controlling a computer, sharing a phone screen, and an incoming request from an unknown device.

<details>
<summary><b>More screens: remote session and file transfer</b></summary>
<br>
<img src="assets/layar-sesi.png" width="100%" alt="Linux prototype controlling a Windows computer">
<br><br>
<img src="assets/layar-file.png" width="100%" alt="File transfer prototype at 67 percent">
</details>

### Light and dark

Every screen is designed for both modes, with text contrast above WCAG AA. The images on this page follow your GitHub theme too.

<p align="center">
  <a href="https://gifarikemal.github.io/SuriotaDesk/"><img src="assets/mode-en.svg" width="680" alt="The SuriotaDesk window changing from light mode to dark mode"></a>
</p>

The rules for color, type and motion are in [STYLING.md](STYLING.md).

## Updates

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/alur-update-en-gelap.svg">
    <img src="assets/alur-update-en-terang.svg" width="640" alt="RustDesk releases, the patch is applied, GitHub Actions builds, the owner checks it, then devices receive it">
  </picture>
</p>

**On since `1.5.5-5`.** Each new RustDesk release gets our patch and is rebuilt. Devices are offered an update only after the owner has tried it and published it. *Pre-release* files can be downloaded before that check.

| Device | How updates arrive |
|---|---|
| Windows | automatic, postponed during a session. Metadata is signed with Ed25519 and verified by the app |
| Linux | a daily timer from the installer in `client/`, postponed during a session, SHA-256 verified |
| Android | a notice in the app, installed by hand |

## Questions

<details>
<summary><b>Is it free?</b></summary>

Yes, with no time limit and no paid edition. The only cost is a server, if you run your own.
</details>

<details>
<summary><b>Can it control an Android phone?</b></summary>

Yes. The phone being controlled has to turn on the screen sharing service and the accessibility permission. Android asks for screen recording permission again each time the service starts.

> [!WARNING]
> **Do not turn this on for a phone with banking apps.** While the accessibility permission is on, banking apps may block themselves, and anyone with that phone's ID and password can see and tap its screen. If it is already on, turn it off in Settings > Accessibility. Controlling a computer *from* the phone does not need this permission.
</details>

<details>
<summary><b>Why is there no iPhone version?</b></summary>

iOS does not let an app control an iPhone's screen from outside. Using an iPhone as the controller is possible, but this repo does not build it yet.
</details>

## For developers

The `main` branch holds the patch, icons and scripts, **not the application source**. The full source lives in a **tag** with the same version number as RustDesk, for example [`1.5.5`](https://github.com/GifariKemal/SuriotaDesk/tree/1.5.5).

<details>
<summary><b>Repo contents and build flow</b></summary>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/alur-build-en-gelap.svg">
    <img src="assets/alur-build-en-terang.svg" width="600" alt="RustDesk source plus patch and icons becomes a tag, is built by GitHub Actions, then released">
  </picture>
</p>

| Location | Contents |
|---|---|
| [`suriota.patch`](suriota.patch) | code changes against RustDesk |
| [`prepare.py`](prepare.py) | fetches RustDesk, applies the patch and the brand |
| [`config.json`](config.json) | release repo address and update public key |
| [`setup_github.py`](setup_github.py) | sets up keys and a release repo for a new fork |
| [`merek/`](merek) | icons, laid out like the source tree |
| [`publish/`](publish) | signs the update metadata |
| [`server/`](server), [`client/`](client) | self-hosted server and client installers |
| [`docs/`](docs) | prototype site |
| [`assets/`](assets) | images on this page |

</details>

<details>
<summary><b>Building the app</b></summary>

```bash
python prepare.py 1.5.5     # full source in build/
```

Continue with the [RustDesk build guide](https://rustdesk.com/docs/en/dev/build/) inside `build/`.

Prefer not to install build tools? Create your own repo, set `repo` in `config.json`, run `prepare.py`, then push the result as a tag. GitHub Actions in that repo does the build.

</details>

## Help out

Bug reports and suggestions help us most right now, especially from devices we do not have. Open an [issue](https://github.com/GifariKemal/SuriotaDesk/issues/new/choose) or read [CONTRIBUTING.md](CONTRIBUTING.md) first. Please keep vulnerabilities out of issues and follow [SECURITY.md](SECURITY.md).

> [!CAUTION]
> Use it only on devices you own or have permission to access. Taking control of someone else's computer without consent is illegal.

## License and copyright

SuriotaDesk is derived from [RustDesk](https://github.com/rustdesk/rustdesk) and uses the same license, [GNU AGPL-3.0](LICENSE).

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/lisensi-en-gelap.svg">
    <img src="assets/lisensi-en-terang.svg" width="640" alt="You may use it for free, change it and share it. You must provide the source of your version and keep the copyright and license. The SuriotaDesk name and emblem are not included, and there is no warranty">
  </picture>
</p>

| Part | Copyright | License |
|---|---|---|
| Application, protocol and the scripts in `publish/` | Purslane Tech Pte. Ltd. and [RustDesk contributors](https://github.com/rustdesk/rustdesk/graphs/contributors) | [AGPL-3.0](LICENSE) |
| Patch, other scripts and documentation in this repo | (c) 2026 PT Surya Inovasi Prioritas (SURIOTA) | [AGPL-3.0](LICENSE) |
| SuriotaDesk name and emblem | (c) 2026 PT Surya Inovasi Prioritas (SURIOTA) | not licensed for reuse |
| `hbbs` and `hbbr` server | Purslane Tech Pte. Ltd. and [its contributors](https://github.com/rustdesk/rustdesk-server) | [AGPL-3.0](https://github.com/rustdesk/rustdesk-server/blob/master/LICENSE), downloaded separately |
| Plus Jakarta Sans typeface | [Tokotype](https://github.com/tokotype/PlusJakartaSans) | [SIL OFL 1.1](https://openfontlicense.org) |
| JetBrains Mono typeface, on the prototype site | [JetBrains](https://github.com/JetBrains/JetBrainsMono) | [SIL OFL 1.1](https://openfontlicense.org) |
| Third-party libraries | their respective owners | listed in `rustdesk.sbom.json` on the [releases page](https://github.com/GifariKemal/SuriotaDesk/releases) |

<details>
<summary><b>If you want to share a modified version</b></summary>

1. Provide its full source, or a link to it, together with the files you share.
2. Use AGPL-3.0 as well, and leave existing copyright notices in place.
3. State that you changed it, and when.
4. If others use your version over a network, they are entitled to its source too (section 13).
5. Replace the name and emblem with your own. Saying "based on SuriotaDesk" is fine.

Using it inside a company without distributing it does not require you to open your source. This summary is not legal advice; the [LICENSE](LICENSE) text applies.

</details>

The RustDesk name belongs to its owner. SuriotaDesk is not an official RustDesk product and is not supported by them.

---

<p align="center">
  <a href="https://gifarikemal.github.io/SuriotaDesk/"><img src="docs/jembatan/svg/ikon.svg" width="56" alt="SuriotaDesk emblem"></a>
</p>
<p align="center">
  <a href="https://suriota.com">suriota.com</a> |
  <a href="https://github.com/GifariKemal/SuriotaDesk/releases">Releases</a> |
  <a href="STYLING.md">Design guide</a> |
  <a href="CONTRIBUTING.md">Contributing</a> |
  <a href="SECURITY.md">Report a vulnerability</a> |
  <a href="LICENSE">License</a>
</p>
<p align="center"><sub>Copyright (c) 2026 PT Surya Inovasi Prioritas (SURIOTA), Batam, Indonesia. Based on RustDesk, copyright Purslane Tech Pte. Ltd.</sub></p>
