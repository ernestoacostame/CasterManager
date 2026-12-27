# CasterManager

<p align="center">
  <img src="assets/app_icon.png" width="96" height="96" alt="CasterManager Logo" />
</p>

<p align="center">
  <strong>Native Linux Desktop Management Suite & Audio Controller for RØDECaster Duo, Pro II, Streamer X and PodMic USB</strong>
</p>

<p align="center">
  <a href="#castermanager">English</a> | <a href="#castermanager-español">Español</a> | <a href="#castermanager-deutsch">Deutsch</a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Linux-orange.svg" alt="Platform Linux" />
  <img src="https://img.shields.io/badge/UI-Qt%206%20%7C%20QML-41cd52.svg" alt="Qt 6 / QML" />
  <img src="https://img.shields.io/badge/Language-Python%20%2F%20Rust-blue.svg" alt="Python / Rust" />
  <img src="https://img.shields.io/badge/License-MIT-yellow.svg" alt="License MIT" />
</p>

---

<img width="1310" height="900" alt="castermanager_pad" src="https://github.com/user-attachments/assets/5dcc845d-d8d3-434e-983b-0a5dfff4e30e" />
<img width="1310" height="900" alt="castermanager_update" src="https://github.com/user-attachments/assets/59566adc-08ff-4615-a996-47fda0b60521" />
<img width="1310" height="898" alt="castermanager_microsd" src="https://github.com/user-attachments/assets/b47c0ba0-83d9-4fbd-9873-70aaecbcb35a" />
<img width="1310" height="900" alt="castermanager_podmic" src="https://github.com/user-attachments/assets/271ffa2b-1632-4566-b077-e76f75e3e8a8" />
<img width="1310" height="898" alt="castermanager_rodecaster" src="https://github.com/user-attachments/assets/351346f4-15c4-43f1-8e2c-77fa84add138" />
<img width="1310" height="949" alt="castermanager_streamerx" src="https://github.com/user-attachments/assets/7a120609-642d-469c-a131-81224b88eecc" />



## Overview

**CasterManager** is a native, modern, and comprehensive Linux desktop suite created for the **RØDECaster Duo**, **RØDECaster Pro II**, **RØDE Streamer X**, and **RØDE PodMic USB** audio devices. Built on Qt 6 (PyQt6 + QML) with a high-performance Rust protocol bridge (`rcp2-cli`) and a native USB HID controller, it delivers a complete management interface matching and extending official desktop utilities: live fader mixing, input routing, per-channel audio processing (APHEX®, compressor, gate, EQ, VoxLab™), SMART Pads customization (sounds & hardware Voice FX), MicroSD recording transfers, OTA firmware updates with Beta channel support, and hardware device configuration. Multiple RØDE devices can be connected simultaneously and switched seamlessly from the sidebar.

---

## Key Features

### 🎚️ Live Audio Mixer & Fader Control
- **Interactive Multi-Channel Fader Strips:** Real-time bi-directional level synchronization with the console hardware.
- **Physical vs. Virtual Fader Architecture:**
  - Clearly identifies physical hardware sliders (`[FÍSICO]`) and software virtual faders (`[VIRTUAL]`).
  - Allows full interactive control of virtual faders (e.g., SMART Pads audio, Bluetooth, USB Chat) directly from the Linux desktop, updating console levels in real time.
- **Channel Mute & Listen (Solo):** Instant toggle buttons with hardware LED color matching.
- **Headphone Submixes (Duo / Pro II):** Switch to *My Headphones*, pick **🎧 1 / 🎧 2** (1–4 on Pro II) and set a personal level and mute per channel. The output is switched to *Custom* on the console, each channel can be re-linked to the main fader, and *Reset to Main* restores the output to the Main Mix.
- **Input Source Routing Matrix:** Reassign any channel on the fly from the pool of available sources:
  - Neutrik Combo XLR 1 & 2 (with +48V Phantom Power badges)
  - Wireless Series IV dual internal receivers
  - USB 1 Audio Main (Multichannel 24-bit / 48 kHz)
  - USB 2 Audio Chat (automatic mix-minus)
  - Bluetooth Stereo (A2DP & call routing)
  - SMART Pads audio stream
  - TRRS Headset microphone

### ✨ Audio Processing (DSP, APHEX® & VoxLab)
- **Signal Chain Strip:** Preamp gain, +48V phantom power and phase flip per input.
- **Full Channel Strip:** High-pass filter, Noise Gate, De-esser, 3-band EQ and Compressor, read from and written to the device in real time.
- **APHEX® Processing:** Aural Exciter (mix & tune) and Big Bottom (drive & tune).
- **VoxLab Mode:** Simplified *Depth / Sparkle / Punch* controls plus voice presets; the active voice profile is inferred from the real values stored on the device.

### 📺 RØDE Streamer X Support
- **Hardware sync:** The input dial cycles Mic/Line → Headset → Wireless and moves the matching fader in the app (Mic/Line 0–76 dB, Headset 0–40 dB).
- **Physical Mic Mute button** (`emergencyMuteActive`) mirrored bi-directionally with the on-screen MUTE.
- **Clean UI:** Only the controls the Streamer X really has are shown (no LISTEN/Solo, no headphone submix selector). The headphone dial is an autonomous hardware control and is left to the device.
- **Recording-friendly stream mix:** The USB 1 loopback is cut from the capture mix so PC audio no longer leaks into your microphone track in a DAW.
- **UNIFY-style virtual devices for PipeWire:** Game, Chat, Music, System and Stream Mix sinks/sources, so each source can be recorded on its own track (e.g. in a DAW: Voice from `Streamer X Analog Stereo`, music from `UNIFY-Music`, jingles from `UNIFY-Game`).
- **USB Multitrack mode (what RØDE UNIFY unlocks on macOS/Windows):** one switch writes `outputMultiMode = 2`; the unit re-enumerates as *Streamer X Main Multitrack* (USB PID `0x0055`) with **9 capture channels**. CasterManager then creates named sources for your DAW: **Streamer X - Micrófono** (ch 1), **Headset** (ch 2), **Wireless** (ch 3), **SMART Pads** (ch 4-5, stereo) and **Canales 6-7 / 8-9**. The UNIFY virtual devices are rebuilt automatically for the new layout. Note: PC audio is not part of the hardware multitrack (UNIFY mixes it in software on macOS too); record it from `UNIFY-Music`, `UNIFY-Game`, etc.
- **4 SMART Pads per bank** with sounds and Voice FX.

### 🎙️ RØDE PodMic USB Support
- **Native USB HID Driver:** Communicates directly with `/dev/hidraw*` on the PodMic USB (USB PID `0x004a`) without external daemons or proprietary dependencies.
- **Digital Preamp & Mute Control:** Dedicated 0–63 dB preamp gain fader with real-time level and hardware mute synchronization.
- **Integrated APHEX® DSP Processing:**
  - **VoxLab™ Mode:** Intuitive *Depth / Sparkle / Punch* macro controls and voice preset switching matching the internal DSP.
  - **Advanced Channel Mode:** Granular control over the onboard High-Pass Filter (discrete *75 Hz* and *150 Hz* modes), Noise Gate, Compressor, and APHEX® (Aural Exciter & Big Bottom).
- **Tailored Adaptive UI:** Automatically hides console-only features (SMART Pads, MicroSD storage & recording transfers, phantom power, phase flip, monitor routing, and screen brightness), displaying a clean, responsive layout suited specifically for a USB dynamic broadcast microphone.
- **Zero-Latency Headphone Monitoring:** Detects and documents the onboard 3.5mm headphone amplifier and rotary volume wheel.
- **Firmware Version Checking:** Compares installed firmware directly against official RØDE releases (v1.1.9).

### 🔀 Multiple Devices
- Connect a RØDECaster, Streamer X, and PodMic USB simultaneously and switch between them seamlessly from the sidebar.
- Each device maintains its own hardware icon, node layout, faders, DSP parameters, and pads; queued writes and in-flight syncs from the previous device are discarded on switch.
- A device without USB permission no longer blocks the one you are controlling.

### 🎛️ SMART Pads Customizer (Sounds & Voice FX)
- **Interactive Matrix View:** 2x3 (Duo) and 2x4 (Pro II) grid layouts across all 8 banks (up to 48 / 64 total pads).
- **Sound Playback Management:**
  - Import audio via file dialog or Drag & Drop (`.wav`, `.mp3`, `.ogg`, `.flac`, `.aac`).
  - Export assigned audio files directly to your PC.
  - Play modes: `Toggle` (play/pause), `One Shot` (complete playback), `Hold` (momentary).
  - Loop, Replay, gain trim (-12 dB to +12 dB), and 12 hardware LED colors.
- **Hardware Voice FX Presets:**
  - Assign native voice effects directly to pads: **Voice Disguise**, **Megaphone**, **Large Robot**, **Pitch Shift**, **Monster**, and **Small Robot**.
  - Target channel selector: route effects to **Mic 1** or **Mic 2**.
  - Trigger mode: **Latch (Toggle)** or **Hold (Momentary)**.
- **Mixer Actions:** Assign hardware Censor Bleep and Ducking functions.

### 🎙️ MicroSD Recording Management & USB Transfer
- **Real-Time Storage Monitoring:** Displays MicroSD capacity, used space, and free space (supports 32 GB, 64 GB, 128 GB, 256 GB+ cards).
- **One-Click USB Mass Storage Mode:** Automatically switches the console to transfer mode and mounts the MicroSD partition in Linux. Only partitions that physically belong to a RØDE USB device are mounted/unmounted — your own drives are never touched.
- **Podcast Take Browser:** Parses `Meta.xml` metadata for recorded episodes, showing take name, date, time, duration, channel format (Stereo Mix vs. 24-bit Multichannel), and file size.
- **Quick Folder Access:** Open any take folder directly in your default file manager (Dolphin, Nautilus, Nemo, Thunar) with one click.
- **Quick Eject (`⏏`):** Safely unmounts the card and returns the console to live audio mode.

### ⚙️ Hardware & Device Configuration
- **Unified Screen & Button Backlight:** Synchronized brightness sliders controlling both rotary encoder dials and idle/inactive buttons uniformly without delay.
- **Metering Scale Modes:** Switch between **Default** (standard unity gain markers) and **Broadcast** (dBFS precision scale with compressor gain reduction meters).
- **Headphone Profiles:** Configure output impedance and tuning (RØDE NTH-100, High Sensitivity, Low Sensitivity).
- **Audio Routing & Protection:** Auto-mute monitor outputs when faders are raised, auto-mute Bluetooth when mic is live, pre/post-fader listen (PFL/AFL), and multitrack modes.
- **Haptics & USB MIDI:** Enable or adjust tactile vibration and USB MIDI bi-directional communication.
- **OTA Firmware Updates & Beta Channel (RØDECaster Duo & Pro II):**
  - Integrated update checking against online official RØDE manifests (`http://update.rode.com/manifest.json` and `rcp2-mini-manifest.json`).
  - Full update lifecycle management: checking, downloading, installing, and rebooting the console.
  - Optional **Beta Firmware Channel** toggle to test early pre-release builds published by RØDE.
  - Safe firmware status detection for Streamer X and PodMic USB.

### 🌐 Multilingual Interface & Desktop Integration
- **i18n Support:** Fully translated interface in **English**, **Spanish** and **German** with instant switching and persistent `QSettings`.
- **System Desktop Integration:** Complete XDG hicolor icon theme (16x16 up to 256x256 + scalable SVG) and Wayland/X11 taskbar integration.
- **Anti-Freeze Daemon (`castermanager-drain`):** High-performance systemd background daemon that drains USB HID queues continuously, preventing firmware lockups even when the GUI is closed.

---

## Requirements

- **Operating System:** Linux (Arch, Ubuntu, Debian, Fedora, openSUSE, etc.)
- **Python:** 3.10+
- **Qt 6:** `python-pyqt6`, `qt6-declarative` (QML)
- **System Tools:** `udev`, `udisksctl`, `lsblk`

### Package Installation

**Arch Linux / Manjaro:**
```bash
sudo pacman -S python python-pyqt6 qt6-declarative
```

**Ubuntu / Debian / Linux Mint:**
```bash
sudo apt install python3 python3-pyqt6 python3-pyqt6.qtquick
```

**Fedora:**
```bash
sudo dnf install python3 python3-pyqt6 qt6-qtdeclarative
```

---

## Installation

Clone the repository and run the automated installation script:

```bash
git clone https://github.com/ernestoacostame/CasterManager.git
cd CasterManager
./install.sh
```

### What `install.sh` does:
1. Verifies Python 3 and PyQt6 dependencies.
2. Installs `udev` rules (`/etc/udev/rules.d/99-castermanager.rules`) for non-root USB access.
3. Configures kernel module quirks (`/etc/modprobe.d/99-rodecaster-quirks.conf`) to prevent USB HID buffer saturation.
4. Prepares the native backend CLI binary.
5. Installs and enables the background HID drain daemon (`castermanager-drain.service`) in your systemd user session.
6. Installs system icons across all hicolor resolutions and creates the desktop application launcher (`CasterManager`).

---

## Running the Application

Launch CasterManager from your application menu or start it from terminal:

```bash
./run.sh
```

---

## Hardware Compatibility

| Model | Supported | Physical Controls | Virtual Faders | SMART Pads |
| :--- | :---: | :---: | :---: | :---: |
| **RØDECaster Duo** | Yes | 4 Faders, 2 Pots | 2 Software Faders | 6 per bank (2x3) |
| **RØDECaster Pro II** | Yes | 6 Faders, 4 Pots | 3 Software Faders | 8 per bank (2x4) |
| **RØDE Streamer X** | Yes | Input dial, Headphone dial, Mic Mute | Stream mix levels | 4 per bank (2x2) |
| **RØDE PodMic USB** | Yes | Headphone volume dial | Preamp gain fader (0–63 dB) | N/A (Microphone) |

### Known Limitations
- The SMART Pads **MIDI** tab and Reverb/Echo pad effects are not yet written to the hardware.
- The Streamer X headphone dial is not reported by the firmware, so it is not shown in the app.

---

## Preventing Console Freezes on Linux (The USB HID Quirk)

RØDECaster consoles communicate via USB HID packets. A firmware characteristic causes the device to block indefinitely if an input report write cannot complete when Linux closes or neglects the device handle.

CasterManager solves this with a two-layer approach:
1. **Systemd User Daemon (`castermanager-drain.service`):** Runs continuously in the background, consuming <5 MB of RAM and ~0% CPU, ensuring that incoming HID packets are drained at all times.
2. **Kernel Quirk (`usbhid.quirks`):** For complete kernel-level handling, `/etc/modprobe.d/99-rodecaster-quirks.conf` is installed by `install.sh`. You can also append `usbhid.quirks=0x19f7:0x0093:0x00000400` to your bootloader (e.g., GRUB `GRUB_CMDLINE_LINUX_DEFAULT`).

---

## Support & Donations

If you find **CasterManager** helpful and would like to support its ongoing development, maintenance, and Linux audio hardware support, consider making a donation:

[![Buy Me a Coffee](https://img.shields.io/badge/Buy%20Me%20a%20Coffee-FFDD00?style=for-the-badge&logo=buy-me-a-coffee&logoColor=black)](https://www.buymeacoffee.com/ernestoacostame)
[![Ko-fi](https://img.shields.io/badge/Ko--fi-F16061?style=for-the-badge&logo=ko-fi&logoColor=white)](https://ko-fi.com/ernestoacostame)
[![PayPal](https://img.shields.io/badge/PayPal-00457C?style=for-the-badge&logo=paypal&logoColor=white)](https://www.paypal.com/paypalme/elav)

- ☕ **Buy Me a Coffee:** [buymeacoffee.com/ernestoacostame](https://www.buymeacoffee.com/ernestoacostame)
- 💖 **Ko-fi:** [ko-fi.com/ernestoacostame](https://ko-fi.com/ernestoacostame)
- 🅿️ **PayPal:** [paypal.com/paypalme/elav](https://www.paypal.com/paypalme/elav)

Thank you for your support!

---

## Credits & Acknowledgements

This project was made possible thanks to the work and research of the open-source community:

- **[rcp2-cli](https://github.com/jnbr/rcp2-cli) by jnbr:** Reverse engineering of the RØDECaster Pro II and Duo USB protocol (`rcp2-protocol`, `rcp2-core`), CLI, and mass-storage tooling.
- **The Linux Audio & RØDECaster Reverse Engineering Community:**
  - Community research on `rodecaster-utility` and protocol structures.
  - The [open-caster](https://github.com/) project and Linux driver experimentation.
  - Community work around [rodecaster-control](https://github.com/) and PipeWire routing profiles.

---

## Disclaimer

CasterManager is an independent open-source project and is not affiliated, associated, authorized, endorsed by, or in any way officially connected with RØDE Microphones or Freedman Electronics. All product and company names are trademarks™ or registered® trademarks of their respective holders.

---

## License

This project is licensed under the [MIT License](LICENSE).

---
---

# CasterManager (Español)

<p align="center">
  <img src="assets/app_icon.png" width="96" height="96" alt="Logo de CasterManager" />
</p>

<p align="center">
  <strong>Suite de gestión de escritorio y controlador de audio para RØDECaster Duo, Pro II, Streamer X y PodMic USB en Linux</strong>
</p>

<p align="center">
  <a href="#castermanager">English</a> | <a href="#castermanager-español">Español</a> | <a href="#castermanager-deutsch">Deutsch</a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Plataforma-Linux-orange.svg" alt="Plataforma Linux" />
  <img src="https://img.shields.io/badge/Interfaz-Qt%206%20%7C%20QML-41cd52.svg" alt="Qt 6 / QML" />
  <img src="https://img.shields.io/badge/Lenguajes-Python%20%2F%20Rust-blue.svg" alt="Python / Rust" />
  <img src="https://img.shields.io/badge/Licencia-MIT-yellow.svg" alt="Licencia MIT" />
</p>

---

## Descripción

**CasterManager** es una suite de escritorio nativa, moderna y completa para Linux, diseñada para los dispositivos de audio **RØDECaster Duo**, **RØDECaster Pro II**, **RØDE Streamer X** y **RØDE PodMic USB**. Construida con Qt 6 (PyQt6 + QML), respaldada por un puente de protocolo en Rust (`rcp2-cli`) y un controlador nativo USB HID, proporciona una suite de gestión completa equivalente y superior a las herramientas de escritorio oficiales: mezclador de faders en vivo, matriz de enrutamiento, procesamiento de audio por canal (APHEX®, compresor, puerta de ruido, EQ, VoxLab™), personalización de SMART Pads (sonidos y efectos de voz por hardware), transferencia de grabaciones en MicroSD, actualizaciones de firmware OTA con canal Beta y configuración general del hardware. Puedes conectar varios dispositivos RØDE a la vez y cambiar entre ellos fluidamente desde la barra lateral.

---

## Características Principales

### 🎚️ Mezclador de Audio en Vivo y Control de Faders
- **Tiras de Fader Interactivas Multicanal:** Sincronización bidireccional en tiempo real con el hardware de la consola.
- **Arquitectura de Faders Físicos vs. Virtuales:**
  - Identificación visual clara entre potenciómetros deslizantes reales (`[FÍSICO]`) y faders virtuales por software (`[VIRTUAL]`).
  - Control interactivo de los faders virtuales (audio de SMART Pads, Bluetooth, USB Chat) directamente desde la pantalla de Linux, moviendo el fader y modificando el volumen real de la consola al instante.
- **Silencio (Mute) y Escucha (Listen / Solo):** Botones con retroiluminación LED sincronizada por hardware.
- **Submezclas de Auriculares (Duo / Pro II):** Cambia a *Mis Auriculares*, elige **🎧 1 / 🎧 2** (1–4 en el Pro II) y ajusta un nivel y un mute personal por canal. La salida pasa a modo *Personalizado* en la consola, cada canal puede volver a vincularse al fader principal y *Restablecer a Principal* devuelve la salida a la Mezcla Principal.
- **Matriz de Enrutamiento de Entradas:** Asignación de fuentes de entrada a cualquier canal en vivo:
  - Neutrik Combo XLR 1 y 2 (con indicadores de alimentación Phantom +48V)
  - Receptores duales integrados Wireless Series IV (2.4 GHz)
  - Audio USB 1 Principal (Multicanal 24-bit / 48 kHz)
  - Audio USB 2 Chat (con mix-minus automático integrado)
  - Bluetooth Stereo (A2DP y llamadas de voz)
  - Reproductor interno de SMART Pads
  - Micrófono de auriculares Headset TRRS

### ✨ Procesamiento de Audio (DSP, APHEX® y VoxLab)
- **Cadena de Señal:** Ganancia de preamplificador, alimentación Phantom +48V e inversión de fase por entrada.
- **Tira de Canal Completa:** Filtro paso alto, Puerta de Ruido, De-esser, EQ de 3 bandas y Compresor, leídos y escritos en el dispositivo en tiempo real.
- **Procesamiento APHEX®:** Aural Exciter (mezcla y sintonía) y Big Bottom (drive y sintonía).
- **Modo VoxLab:** Controles simplificados *Profundidad / Brillo / Pegada* y presets de voz; el perfil activo se deduce de los valores reales guardados en el dispositivo.

### 📺 Soporte para RØDE Streamer X
- **Sincronización con el hardware:** El dial de entrada alterna Mic/Línea → Headset → Inalámbrico y mueve el fader correspondiente en la app (Mic/Línea 0–76 dB, Headset 0–40 dB).
- **Botón físico de Mute del micrófono** (`emergencyMuteActive`) sincronizado en ambos sentidos con el MUTE en pantalla.
- **Interfaz limpia:** Solo se muestran los controles que la Streamer X tiene (sin LISTEN/Solo ni selector de submezcla). El dial de auriculares es un control autónomo del hardware.
- **Mezcla de captura apta para grabar:** Se corta el retorno de USB 1 en la mezcla de captura, así el audio del PC ya no se cuela en la pista del micrófono en tu DAW.
- **Dispositivos virtuales estilo UNIFY para PipeWire:** Game, Chat, Music, System y Stream Mix, para grabar cada fuente en su propia pista (p. ej. en un DAW: Voz desde `Streamer X Analog Stereo`, música desde `UNIFY-Music`, jingles desde `UNIFY-Game`).
- **Modo Multipista USB (lo que RØDE UNIFY desbloquea en macOS/Windows):** un interruptor escribe `outputMultiMode = 2`; la unidad se vuelve a anunciar como *Streamer X Main Multitrack* (PID USB `0x0055`) con **9 canales de captura**. CasterManager crea entonces fuentes con nombre para tu DAW: **Streamer X - Micrófono** (canal 1), **Headset** (2), **Wireless** (3), **SMART Pads** (4-5, estéreo) y **Canales 6-7 / 8-9**. Los dispositivos virtuales UNIFY se reconstruyen solos para el nuevo modo. Nota: el audio del PC no forma parte de la multipista del hardware (en macOS UNIFY también lo mezcla por software); grábalo desde `UNIFY-Music`, `UNIFY-Game`, etc.
- **4 SMART Pads por banco** con sonidos y efectos de voz.

### 🎙️ Soporte para RØDE PodMic USB
- **Controlador Nativo USB HID:** Comunicación directa mediante `/dev/hidraw*` con el PodMic USB (PID USB `0x004a`) sin demonios externos ni dependencias privativas.
- **Control de Ganancia de Preamp Digital y Mute:** Fader dedicado de 0 a 63 dB con nivel en tiempo real y sincronización bidireccional del botón de silencio físico.
- **Procesamiento DSP APHEX® Integrado:**
  - **Modo VoxLab™:** Ajustes macro intuitivos de *Profundidad / Brillo / Pegada* y cambio de presets de voz adaptados al DSP interno.
  - **Modo de Canal Avanzado:** Control granular sobre el Filtro Paso Alto (modos discretos de *75 Hz* y *150 Hz*), Puerta de Ruido, Compresor y APHEX® (Aural Exciter y Big Bottom).
- **Interfaz Adaptativa a la Medida:** Oculta automáticamente funciones exclusivas de consolas (SMART Pads, almacenamiento MicroSD, alimentación phantom +48V, inversión de fase, matriz de monitores y brillo de pantalla), ofreciendo un diseño limpio y optimizado para un micrófono broadcast dinámico USB.
- **Monitoreo de Auriculares con Latencia Cero:** Detección y documentación del amplificador de auriculares de 3.5 mm integrado y dial físico de volumen.
- **Verificación de Versión de Firmware:** Comprobación directa de la versión instalada frente a las versiones oficiales publicadas por RØDE (v1.1.9).

### 🔀 Varios Dispositivos a la Vez
- Conecta una RØDECaster, una Streamer X y un PodMic USB simultáneamente y cambia entre ellos fluidamente desde la barra lateral.
- Cada dispositivo conserva su propio icono de hardware, mapa de nodos, faders, parámetros DSP y pads; al cambiar se descartan las escrituras pendientes y las sincronizaciones en curso del dispositivo anterior.
- Un dispositivo sin permisos USB ya no bloquea al que estás controlando.

### 🎛️ Gestor de SMART Pads (Sonidos y Efectos de Voz FX)
- **Matriz Visual Interactiva:** Diseños 2x3 (Duo) y 2x4 (Pro II) en los 8 bancos (hasta 48 o 64 pads en total).
- **Gestión de Pistas de Audio:**
  - Carga mediante selector o Arrastrar y Soltar (`.wav`, `.mp3`, `.ogg`, `.flac`, `.aac`).
  - Exportación directa del archivo de audio del pad hacia tu computadora.
  - Modos de reproducción: `Toggle` (reproducir/pausar), `One Shot` (disparo completo) y `Hold` (mantener presionado).
  - Bucle (`Loop`), reinicio rápido (`Replay`), ganancia (-12 dB a +12 dB) y 12 colores LED oficiales.
- **Efectos de Voz FX por Hardware:**
  - Asignación de efectos de voz nativos del firmware: **Voice Disguise**, **Megaphone**, **Large Robot**, **Pitch Shift**, **Monster** y **Small Robot**.
  - Selector de canal destino: enruta el efecto a **Mic 1** o **Mic 2**.
  - Comportamiento de disparo: **Alternar (Latch)** o **Mantener (Hold)**.
- **Acciones de Mezclador:** Botón de censura (Censor Bleep) y atenuación automática (Ducking).

### 🎙️ Gestor de Grabaciones en MicroSD y Modo Transferencia USB
- **Monitoreo de Almacenamiento en Tiempo Real:** Detección de tarjetas MicroSD (32 GB, 64 GB, 128 GB, 256 GB+), espacio usado y porcentaje disponible.
- **Modo Transferencia de un Clic:** Pone la consola en modo de transferencia USB y monta automáticamente la partición exFAT de la MicroSD en el sistema Linux. Solo se montan/desmontan particiones que pertenecen físicamente a un dispositivo USB de RØDE: tus discos nunca se tocan.
- **Explorador de Tomas Grabadas:** Lee el archivo `Meta.xml` de cada grabación y muestra el nombre del podcast, fecha, hora, duración exacta, formato (Estéreo o Multicanal de 24 bits) y tamaño en disco.
- **Acceso Directo a Archivos:** Botón para abrir la carpeta de la grabación directamente en tu gestor de archivos favorito (Dolphin, Nautilus, Nemo, Thunar).
- **Botón de Expulsión Rápida (`⏏`):** Desmonta la tarjeta y devuelve la consola al modo normal con un solo clic desde la barra lateral.

### ⚙️ Configuración del Dispositivo
- **Brillo Unificado de Pantalla y Botones:** Sliders sin retardo que sincronizan simultáneamente los diales giratorios activos y todos los botones en reposo (Mute, Solo, REC, Pads).
- **Vúmetros (Metering):** Alterna entre **Default** (VU estándar de ganancia unitaria) y **Broadcast** (escala dBFS precisa con reducción de ganancia de compresor).
- **Perfiles de Auriculares:** Ajustes para RØDE NTH-100, alta sensibilidad y baja sensibilidad.
- **Enrutamiento y Protección:** Silenciado automático de monitores al subir faders de micro, silenciado de Bluetooth, escucha pre/post-fader (PFL/AFL) y modos de grabación multitrack.
- **Vibración Háptica y Control MIDI:** Configura la respuesta táctil de los pads y la comunicación MIDI bidireccional por USB.
- **Actualizaciones de Firmware OTA y Canal Beta (RØDECaster Duo y Pro II):**
  - Comprobación integrada contra los manifiestos oficiales de RØDE en línea (`http://update.rode.com/manifest.json` y `rcp2-mini-manifest.json`).
  - Ciclo completo de actualización: comprobación, descarga, instalación y reinicio de la consola.
  - Selector opcional de **Canal de Firmware Beta** para probar versiones previas publicadas por RØDE.
  - Detección segura de estado de firmware para Streamer X y PodMic USB.

### 🌐 Interfaz Multilingüe e Integración con el Escritorio
- **Idiomas:** Interfaz completa en **Español**, **Inglés** y **Alemán**, configurable desde la ventana de ajustes y guardada con persistencia en `QSettings`.
- **Integración XDG:** Icono nativo en todas las resoluciones estándar de `hicolor` (16x16 hasta 256x256 + SVG vectorial) compatible con Wayland y X11.
- **Demonio Anti-Bloqueo (`castermanager-drain`):** Servicio systemd en segundo plano que consume los reportes HID 24/7 con ~0% de CPU, garantizando que el firmware nunca se bloquee.

---

## Requisitos del Sistema

- **Sistema Operativo:** Linux (Arch, Ubuntu, Debian, Fedora, openSUSE, etc.)
- **Python:** 3.10 o superior
- **Qt 6:** `python-pyqt6`, `qt6-declarative` (QML)
- **Herramientas de sistema:** `udev`, `udisksctl`, `lsblk`

### Instalación de Dependencias

**Arch Linux / Manjaro:**
```bash
sudo pacman -S python python-pyqt6 qt6-declarative
```

**Ubuntu / Debian / Linux Mint:**
```bash
sudo apt install python3 python3-pyqt6 python3-pyqt6.qtquick
```

**Fedora:**
```bash
sudo dnf install python3 python3-pyqt6 qt6-qtdeclarative
```

---

## Instalación

Clona el repositorio y ejecuta el script de instalación automática:

```bash
git clone https://github.com/ernestoacostame/CasterManager.git
cd CasterManager
./install.sh
```

### Lo que realiza `install.sh`:
1. Verifica las dependencias de Python 3 y PyQt6.
2. Instala las reglas `udev` (`/etc/udev/rules.d/99-castermanager.rules`) para acceso USB HID sin privilegios de root.
3. Instala los quirks de kernel (`/etc/modprobe.d/99-rodecaster-quirks.conf`) para prevenir saturación de buffers.
4. Prepara el binario del backend CLI (`bin/rcp2-cli`).
5. Registra, habilita e inicia el servicio en segundo plano (`castermanager-drain.service`) en systemd.
6. Instala los iconos de la aplicación en el tema estándar del sistema (`hicolor`) y crea el lanzador de escritorio (`CasterManager`).

---

## Ejecución

Puedes abrir CasterManager desde el menú de aplicaciones de tu entorno (KDE Plasma, GNOME, etc.) o por terminal con:

```bash
./run.sh
```

---

## Compatibilidad de Hardware

| Modelo | Soportado | Controles Físicos | Faders Virtuales | SMART Pads |
| :--- | :---: | :---: | :---: | :---: |
| **RØDECaster Duo** | Sí | 4 Faders, 2 Pots | 2 Faders Virtuales | 6 por banco (2x3) |
| **RØDECaster Pro II** | Sí | 6 Faders, 4 Pots | 3 Faders Virtuales | 8 por banco (2x4) |
| **RØDE Streamer X** | Sí | Dial de entrada, dial de auriculares, Mute de micro | Niveles de Stream Mix | 4 por banco (2x2) |
| **RØDE PodMic USB** | Sí | Dial de volumen de auriculares | Fader de ganancia de preamp (0–63 dB) | N/A (Micrófono) |

### Limitaciones Conocidas
- La pestaña **MIDI** de los SMART Pads y los efectos Reverb/Echo aún no se escriben en el hardware.
- El firmware de la Streamer X no informa del dial de auriculares, por eso no se muestra en la app.

---

## Prevención de Bloqueos en Linux (USB HID Quirk)

Las consolas RØDECaster se comunican mediante paquetes USB HID. Una particularidad de su firmware hace que la consola se bloquee indefinidamente si intenta enviar reportes y el host cierra la lectura del dispositivo.

CasterManager soluciona este problema mediante dos capas:
1. **Servicio Systemd de Usuario (`castermanager-drain.service`):** Corre silenciosamente en segundo plano, asegurando que los reportes de progreso y estado sean consumidos en todo momento sin afectar el rendimiento.
2. **Quirk de Módulo de Kernel (`usbhid.quirks`):** Para soporte nativo a nivel de kernel, `install.sh` instala `/etc/modprobe.d/99-rodecaster-quirks.conf`. También puedes añadir `usbhid.quirks=0x19f7:0x0093:0x00000400` a la línea de comandos de GRUB (`GRUB_CMDLINE_LINUX_DEFAULT`).

---

## Apoyo y Donaciones

Si encuentras útil **CasterManager** y te gustaría apoyar su desarrollo continuo, mantenimiento y soporte de hardware de audio en Linux, puedes considerar hacer una donación:

[![Buy Me a Coffee](https://img.shields.io/badge/Buy%20Me%20a%20Coffee-FFDD00?style=for-the-badge&logo=buy-me-a-coffee&logoColor=black)](https://www.buymeacoffee.com/ernestoacostame)
[![Ko-fi](https://img.shields.io/badge/Ko--fi-F16061?style=for-the-badge&logo=ko-fi&logoColor=white)](https://ko-fi.com/ernestoacostame)
[![PayPal](https://img.shields.io/badge/PayPal-00457C?style=for-the-badge&logo=paypal&logoColor=white)](https://www.paypal.com/paypalme/elav)

- ☕ **Buy Me a Coffee:** [buymeacoffee.com/ernestoacostame](https://www.buymeacoffee.com/ernestoacostame)
- 💖 **Ko-fi:** [ko-fi.com/ernestoacostame](https://ko-fi.com/ernestoacostame)
- 🅿️ **PayPal:** [paypal.com/paypalme/elav](https://www.paypal.com/paypalme/elav)

¡Muchas gracias por tu apoyo!

---

## Créditos y Agradecimientos

Este proyecto es posible gracias al trabajo previo y a la investigación de la comunidad open-source:

- **[rcp2-cli](https://github.com/jnbr/rcp2-cli) por jnbr:** Extraordinaria ingeniería inversa del protocolo USB de RØDECaster Pro II y Duo (`rcp2-protocol`, `rcp2-core`), CLI y utilidades de almacenamiento eMMC.
- **Comunidad de Audio y Reverse Engineering de RØDECaster en Linux:**
  - Investigación de la comunidad en `rodecaster-utility`.
  - El proyecto [open-caster](https://github.com/) y experimentación con controladores Linux.
  - El trabajo comunitario en [rodecaster-control](https://github.com/) y perfiles de enrutamiento PipeWire.

---

## Descargo de Responsabilidad (Disclaimer)

CasterManager es un proyecto de código abierto independiente y no está afiliado, asociado, autorizado ni respaldado de ninguna manera por RØDE Microphones ni Freedman Electronics. Todos los nombres de productos y marcas comerciales pertenecen a sus respectivos propietarios.

---

## Licencia

Este proyecto está distribuido bajo la licencia [MIT](LICENSE).

---
---

# CasterManager (Deutsch)

<p align="center">
  <img src="assets/app_icon.png" width="96" height="96" alt="Logo von CasterManager" />
</p>

<p align="center">
  <strong>RØDECaster Duo, RØDECaster Pro II, Streamer X und PodMic USB unter Linux einrichten und steuern</strong>
</p>

<p align="center">
  <a href="#castermanager">English</a> | <a href="#castermanager-español">Español</a> | <a href="#castermanager-deutsch">Deutsch</a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Plattform-Linux-orange.svg" alt="Plattform Linux" />
  <img src="https://img.shields.io/badge/UI-Qt%206%20%7C%20QML-41cd52.svg" alt="Qt 6 / QML" />
  <img src="https://img.shields.io/badge/Sprachen-Python%20%2F%20Rust-blue.svg" alt="Python / Rust" />
  <img src="https://img.shields.io/badge/Lizenz-MIT-yellow.svg" alt="Lizenz MIT" />
</p>

---

## Überblick

Mit **CasterManager** kannst du dein Mikrofon oder Mischpult direkt unter Linux einrichten. Je nach Gerät regelst du die Eingangsverstärkung, mischst einzelne Kanäle, bearbeitest den Klang deiner Stimme oder belegst die SMART Pads. Aufnahmen vom RØDECaster kannst du über USB auf deinen Rechner übertragen.

Die Oberfläche basiert auf Qt 6, PyQt6 und QML. Für die Mischpulte und den Streamer X nutzt CasterManager das in Rust geschriebene Programm `rcp2-cli`. Mit dem PodMic USB kommuniziert die Anwendung direkt über USB HID.

### Auf Deutsch umstellen

Öffne über das Zahnrad oben rechts die Einstellungen. Wähle **Deutsch** und klicke auf **Schließen**. CasterManager übernimmt die Sprache sofort und merkt sich die Auswahl für den nächsten Start.

[Installation unter Linux](#installation-unter-linux) · [Unterstützte Geräte](#unterstützte-geräte) · [PodMic USB einrichten](#podmic-usb-einrichten) · [Bekannte Einschränkungen](#bekannte-einschränkungen)

---

## Funktionen

### 🎚️ Live Mixer und Fader

CasterManager zeigt die Pegel der einzelnen Kanäle an und gleicht die Fader mit dem Mischpult ab. **PHYS** kennzeichnet einen Fader am Gerät, **VIRT** einen virtuellen Fader. So kannst du auch die Lautstärke für SMART Pads, Bluetooth und Sprachchat direkt am Rechner regeln.

* Mit **STUMM** schaltest du einen Kanal stumm. Mit **SOLO** hörst du ihn einzeln ab.
* Unter **Kopfhörer (Submix)** wählst du den gewünschten Kopfhörerausgang. Beim Duo stehen zwei Ausgänge zur Verfügung, beim Pro II vier. Du kannst den Pegel einzelner Kanäle unabhängig vom Hauptmix ändern, Kanäle stummschalten oder wieder mit dem Hauptmix koppeln. **Hauptmix übernehmen** setzt den gesamten Kopfhörermix zurück.
* Um eine Eingangsquelle zu ändern, wählst du unter **Audioeinstellungen** zuerst den Kanal und dann eine der verfügbaren Quellen aus.

### Eingangsquellen für Duo und Pro II

* Mikrofone und Instrumente an den Kombibuchsen von Neutrik, bei geeigneten Eingängen mit 48 V Phantomspeisung
* Die beiden integrierten Funkempfänger der Serie IV beim Duo
* USB 1 Audio für den Hauptmix mit 24 Bit und 48 kHz, USB 1 Chat mit automatischem Mix Minus und USB 2 Audio für ein zweites Gerät
* Bluetooth für Stereoton und Anrufe, der interne Audioplayer der SMART Pads und ein Headset mit TRRS Anschluss

### ✨ Klangbearbeitung mit DSP, APHEX® und VoxLab™

Öffne **Klangbearbeitung** und wähle den gewünschten Eingang. Die Signalkette zeigt, welche Prozessoren aktiv sind.

* **VoxLab™** bietet drei Regler für deine Stimme. **Tiefe** gibt den Bässen mehr Fülle, **Brillanz** betont die Höhen und **Druck** steuert die Kompression. Über die Stimmprofile kannst du passende Voreinstellungen auswählen.
* Unter **Erweitert** stellst du die Prozessoren einzeln ein. Je nach Gerät stehen Vorverstärker, Phantomspeisung, Phasenumkehr, Hochpassfilter, Noise Gate, De Esser, Equalizer mit drei Bändern und Kompressor zur Verfügung.
* Bei **APHEX®** bearbeitest du die Höhen mit dem Aural Exciter™ und die Bässe mit Big Bottom™. Welche Parameter du ändern kannst, hängt vom Gerät ab.

### 📺 RØDE Streamer X

Mit dem Eingangsregler wechselst du zwischen **Mic/Line**, **Headset** und **Funk**. Die Fader für Mic/Line (0 bis 76 dB) und Headset (0 bis 40 dB) folgen den Einstellungen am Gerät. Die Stummschaltung des Mikrofons lässt sich am Gerät und in der Anwendung bedienen. Die Kopfhörerlautstärke regelst du direkt am Streamer X. Pro Bank stehen vier SMART Pads zur Verfügung.

Unter **Geräteeinstellungen → Audio & UNIFY** kannst du virtuelle Audiogeräte in PipeWire einrichten. Weise beispielsweise einem Spiel `UNIFY-Game`, dem Sprachchat `UNIFY-Chat` und dem Musikplayer `UNIFY-Music` zu. Für Systemtöne und den fertigen Stream stehen `UNIFY-System` und `UNIFY-StreamMix` bereit.

Im **Mehrspurmodus über USB** setzt CasterManager `outputMultiMode = 2`. Der Streamer X meldet sich daraufhin als *Streamer X Main Multitrack* mit der Produktkennung `0x0055` neu an. Bei aktivem UNIFY Profil verteilt CasterManager die neun Eingangskanäle auf sechs Quellen.

| Kanäle | Quelle in PipeWire | Signal |
| :--- | :--- | :--- |
| 1 | `UNIFY-Mic` | Mikrofon |
| 2 | `UNIFY-Headset` | Headset |
| 3 | `UNIFY-Wireless` | Funk |
| 4 und 5 | `UNIFY-Pads` | SMART Pads in Stereo |
| 6 und 7 | `UNIFY-Aux6-7` | Weiteres Stereopaar |
| 8 und 9 | `UNIFY-Aux8-9` | Weiteres Stereopaar |

Wenn du auch den Ton vom Rechner aufnehmen möchtest, wähle in deiner Aufnahmesoftware zusätzlich die passende virtuelle Quelle, etwa `UNIFY-Music`. Die neun Kanäle des Geräts enthalten diesen Ton nicht.

### PodMic USB einrichten

Schließe dein **RØDE PodMic USB** über USB an und wähle es in der Seitenleiste aus. CasterManager greift über `/dev/hidraw*` direkt auf das Mikrofon zu (Produktkennung `0x004a`). Dafür brauchst du keine zusätzliche Software von RØDE.

1. Unter **Audioeinstellungen** regelst du die Eingangsverstärkung und schaltest das Mikrofon stumm. Der Fader zeigt den Wert in Prozent an. In der erweiterten Ansicht entspricht die Anzeige einem Bereich von 0 bis 63 dB.
2. Unter **Klangbearbeitung** wählst du **VoxLab™** oder **Erweitert**. Der Wechsel schaltet auch den Verarbeitungsmodus im Mikrofon um. In der erweiterten Ansicht kannst du den Hochpassfilter ausschalten oder auf 75 bzw. 150 Hz stellen. Für Noise Gate, Kompressor, Aural Exciter und Big Bottom wählst du jeweils, ob der Effekt aktiv sein soll.
3. Über den Kopfhörerausgang (3,5 mm) am Mikrofon kannst du deine Stimme direkt abhören. Die Lautstärke stellst du mit dem Drehregler am Mikrofon ein.
4. Unter **Geräteeinstellungen → System → Firmware Update** siehst du die installierte Version. **Nach Updates suchen** vergleicht sie beim PodMic USB mit der in CasterManager hinterlegten Version `1.1.9`. Die Anwendung fragt dafür keinen Server ab und installiert auf diesem Mikrofon keine Firmware.

### 🔀 Mehrere Geräte

Du kannst mehrere unterstützte Geräte gleichzeitig anschließen. Wähle in der Seitenleiste das Gerät aus, das du bearbeiten möchtest. CasterManager lädt beim Wechsel die Kanäle, Fader, Klangparameter und Pads des gewählten Geräts. Ausstehende Änderungen für das vorherige Gerät werden verworfen. Fehlen die Zugriffsrechte für ein Gerät, kannst du die übrigen weiterhin verwenden.

### 🎛️ SMART Pads anpassen

Wähle unter **SMART Pads anpassen** eine der acht Bänke und anschließend ein Pad. Beim Duo kannst du insgesamt 48 Pads belegen, beim Pro II 64 und beim Streamer X 32.

* Unter **Sound** kannst du mit **Datei wählen** eine Audiodatei laden, sie auf die markierte Fläche ziehen oder einen Werkssound auswählen. Duo und Pro II unterstützen WAV, MP3, OGG, FLAC und AAC. Beim Streamer X stehen WAV und MP3 zur Verfügung. Mit **Audio exportieren** speicherst du den Sound auf deinem Rechner.
* **Umschalten** startet oder pausiert die Wiedergabe. **Einmal** spielt den Sound bis zum Ende. Bei **Halten** hörst du ihn nur, solange du das Pad drückst. Zusätzlich kannst du eine Schleife aktivieren, den Sound erneut starten, den Gain von −12 bis +12 dB einstellen und eine von zwölf Farben wählen.
* Unter **Effekte** kannst du Stimmeffekte wie Megafon, Roboter, Stimmverfremdung und Tonhöhenänderung kombinieren. Beim Duo und Pro II wählst du Mikrofon 1 oder 2 als Ziel. Der Effekt bleibt je nach Einstellung bis zum nächsten Tastendruck oder nur für die Dauer des Tastendrucks aktiv.
* Unter **Mixer** kannst du einem Pad die Funktionen **Zensurton**, **Einblenden / Ausblenden** oder **Ducking** zuweisen. Ducking senkt die Lautstärke der übrigen Kanäle, sobald du sprichst. Duo und Pro II bieten zusätzlich *Trash Talk*.

### 🎙️ Aufnahmen von der microSD Karte übertragen

Beim Duo und Pro II zeigt die Seitenleiste an, wie viel vom gesamten Speicherplatz der Karte belegt ist.

1. Öffne **Aufnahmen übertragen** und wähle **USB Übertragung aktivieren**. Das Mischpult wechselt in den Übertragungsmodus und CasterManager bindet die Speicherkarte unter Linux ein.
2. Wähle eine Aufnahme aus. CasterManager liest Name, Datum, Uhrzeit, Dauer und Aufnahmeart aus der Datei `Meta.xml`. Du kannst die Aufnahme anhören, umbenennen oder exportieren.
3. Wähle zum Exportieren WAV, MP3 oder FLAC. CasterManager verwendet FFmpeg und die Datei `Stereo Mix.wav`. Fehlt sie, verwendet die Anwendung eine andere WAV Datei der Aufnahme. Für eine vollständige Mehrspuraufnahme kopierst du den gesamten Aufnahmeordner im Dateimanager.
4. Schließe offene Dateien auf der Karte. Wähle **Übertragung beenden** oder klicke auf **⏏**, bevor du die Karte entfernst. Das Mischpult kehrt in den normalen Audiobetrieb zurück.

### ⚙️ Geräteeinstellungen

* **Ausgabe** bietet Kopfhörerprofile für den RØDE NTH-100 sowie für Modelle mit hoher oder geringer Empfindlichkeit. Du kannst die Monitore beim Hochziehen eines Faders automatisch stummschalten, beim Sprechen die Lautstärke über Bluetooth senken und das Signal vor (PFL) oder nach dem Fader (AFL) abhören.
* Unter **Display** stellst du je nach Modell die Helligkeit von Bildschirm und Tasten, die Vibration und die Pegelanzeigen ein. **Standard** markiert den Pegel bei unveränderter Verstärkung. **Broadcast** zeigt eine Skala in dBFS und die Pegelabsenkung durch den Kompressor.
* Unter **System** findest du die Geräteinformationen, die installierte Firmware Version und bei unterstützten Geräten die MIDI Steuerung über USB.
* Auf dem **Duo und Pro II** kannst du unter **Firmware Update** nach Updates suchen, die Firmware herunterladen, installieren und das Mischpult neu starten. Zur Auswahl stehen **Stable** und **Beta**. Lass das Gerät während der Installation eingeschaltet und angeschlossen.

### 🌐 Sprachen und Desktopintegration

Du kannst jederzeit zwischen **Español**, **English** und **Deutsch** wechseln. CasterManager speichert die Auswahl mit `QSettings`. Der Starter im Anwendungsmenü und die Symbole für die Taskleiste funktionieren unter Wayland und X11. Der Dienst `castermanager-drain` läuft unabhängig vom Programmfenster.

---

## Systemvoraussetzungen

* Linux mit Python ab Version 3.10, PyQt6 und Qt 6 mit Qt Quick, QML, Multimedia und SVG
* Git zum Herunterladen des Projekts und `udev` für den Gerätezugriff
* `systemd` für die Hintergrunddienste, PipeWire und WirePlumber für die Audiointegration
* `udisksctl` und `lsblk` für die Übertragung von Aufnahmen, FFmpeg für den Audioexport
* Für das UNIFY Profil des Streamer X zusätzlich `pactl` und die PulseAudio Kompatibilität von PipeWire

Die mitgelieferte Datei `bin/rcp2-cli` ist für Linux auf x86_64 ausgelegt.

### Pakete installieren

Die folgenden Befehle installieren Python, Git und die Bibliotheken für die Oberfläche. Je nach Distribution und Version können sich die Paketnamen unterscheiden.

**Arch Linux und Manjaro**

```bash
sudo pacman -S --needed git python python-pyqt6 qt6-declarative qt6-multimedia qt6-svg
```

**Ubuntu, Debian und Linux Mint**

```bash
sudo apt update
sudo apt install git python3 python3-pyqt6 python3-pyqt6.qtquick python3-pyqt6.qtmultimedia \
  qml6-module-qtquick qml6-module-qtquick-window qml6-module-qtquick-controls \
  qml6-module-qtquick-templates qml6-module-qtquick-layouts qml6-module-qtquick-shapes \
  qml6-module-qtquick-dialogs qml6-module-qtqml-workerscript qml6-module-qtmultimedia libqt6svg6
```

**Fedora und Nobara**

```bash
sudo dnf install git python3 python3-pyqt6 qt6-qtdeclarative qt6-qtmultimedia qt6-qtsvg
```

---

## Installation unter Linux

Wähle einen dauerhaften Speicherort ohne Leerzeichen im Pfad. Der Starter und die Hintergrunddienste verweisen später direkt auf diesen Ordner. Führe das Installationsskript mit deinem normalen Benutzerkonto aus. Es fordert bei Bedarf über `sudo` die nötigen Rechte an.

> **Hinweis für gemeinsam genutzte Rechner**
>
> Die [Geräteregeln](udev/99-castermanager.rules) erlauben allen lokalen Benutzern, über die HID Schnittstellen Daten von RØDE Geräten zu lesen und an sie zu senden. Bei der Einrichtung von WirePlumber kann der Ton kurz aussetzen.

```bash
git clone https://github.com/ernestoacostame/CasterManager.git
cd CasterManager
./install.sh
```

### Was das Installationsskript einrichtet

1. [`install.sh`](install.sh) prüft, ob Python 3 und die grundlegenden Module von PyQt6 verfügbar sind. Bei fehlenden Modulen schlägt es je nach Paketverwaltung einen Installationsbefehl vor.
2. Es installiert die Geräteregeln unter `/etc/udev/rules.d/99-castermanager.rules`, lädt sie neu und passt die Zugriffsrechte der angeschlossenen RØDE Geräte an.
3. Es hinterlegt unter `/etc/modprobe.d/99-rodecaster-quirks.conf` eine Konfiguration für das Kernelmodul `usbhid`.
4. Es prüft, ob die mitgelieferte Datei `bin/rcp2-cli` ausführbar ist. Fehlt sie, sucht es nach einem bereits vorhandenen lokalen Build.
5. Es richtet die Benutzerdienste `castermanager-drain.service` und `castermanager-censor.service` ein und versucht, beide zu starten. Der zweite Dienst setzt den Zensurton des Streamer X im Mehrspurmodus für `UNIFY-Mic` um. Außerdem installiert das Skript eine Regel für die Gerätenamen in PipeWire und startet WirePlumber neu.
6. Es installiert die Symbole und legt **CasterManager** im Anwendungsmenü an.

---

## Anwendung starten

Öffne **CasterManager** im Anwendungsmenü oder führe im Projektordner folgenden Befehl aus.

```bash
./run.sh
```

Das [Startskript](run.sh) prüft die benötigten Module von PyQt6 und versucht, den Dienst `castermanager-drain` neu zu starten. Schließe dein Gerät über USB an. Falls es in der Seitenleiste fehlt, klicke auf **Nach Geräten suchen**.

---

## Unterstützte Geräte

| Modell | Bedienelemente am Gerät | Virtuelle Fader und weitere Regler | SMART Pads pro Bank |
| :--- | :--- | :--- | :--- |
| **RØDECaster Duo** | 4 Fader, 2 Drehregler | 2 virtuelle Fader | 6 (2 × 3) |
| **RØDECaster Pro II** | 6 Fader, 4 Drehregler | 3 virtuelle Fader | 8 (2 × 4) |
| **RØDE Streamer X** | Eingangsregler, Kopfhörerregler, Mikrofonstummschaltung | Pegel für den Stream | 4 (2 × 2) |
| **RØDE PodMic USB** | Drehregler für die Kopfhörerlautstärke | Eingangsverstärkung und Stummschaltung | Keine |

### Bekannte Einschränkungen

* Der Reiter **MIDI** der SMART Pads dient als Vorschau. Die Einstellungen werden noch nicht an das Gerät übertragen. Ob Hall und Echo auf dem jeweiligen Gerät übernommen werden, ist noch nicht bestätigt.
* Beim Streamer X meldet die Firmware die Stellung des Kopfhörerreglers nicht an CasterManager. Die Anwendung zeigt daher keinen Regler dafür an.
* Beim PodMic USB überträgt CasterManager einige Detailwerte der erweiterten Klangbearbeitung noch nicht an das Mikrofon. Dazu gehören die Schwelle, Attack und Release von Noise Gate und Kompressor sowie die Frequenzabstimmung der Effekte von APHEX®.
* Für das PodMic USB und den Streamer X zeigt CasterManager die installierte Firmware Version an. Updates lassen sich nur auf dem Duo und Pro II installieren.

---

## Wenn das Mischpult unter Linux nicht mehr reagiert

Die Mischpulte der Reihe RØDECaster senden fortlaufend Statusmeldungen über USB HID. Wenn Linux diese Meldungen nicht mehr abholt, können die Tasten oder das Display des Mischpults blockieren. CasterManager nutzt zwei Maßnahmen, um das zu verhindern.

1. Der Benutzerdienst [`castermanager-drain`](bin/castermanager-drain) liest die Meldungen auch dann weiter aus, wenn das Programmfenster geschlossen ist.
2. Die [Konfiguration für `usbhid`](udev/99-rodecaster-quirks.conf) setzt für ausgewählte Geräte die Option `HID_QUIRK_ALWAYS_POLL`. Damit fragt der Kernel das Gerät fortlaufend ab. Die Liste enthält Kennungen für Duo, Pro II und Streamer X. Für das PodMic USB mit der Produktkennung `0x004a` ist dort kein Eintrag vorgesehen.

Den Status des Benutzerdienstes kannst du im Terminal prüfen.

```bash
systemctl --user status castermanager-drain.service
```

---

## Unterstützung und Spenden

Wenn dir CasterManager hilft, kannst du mit einer Spende die Weiterentwicklung, Wartung und Unterstützung weiterer Audiogeräte unter Linux fördern.

[![Buy Me a Coffee](https://img.shields.io/badge/Buy%20Me%20a%20Coffee-FFDD00?style=for-the-badge&logo=buy-me-a-coffee&logoColor=black)](https://www.buymeacoffee.com/ernestoacostame)
[![Ko-fi](https://img.shields.io/badge/Ko--fi-F16061?style=for-the-badge&logo=ko-fi&logoColor=white)](https://ko-fi.com/ernestoacostame)
[![PayPal](https://img.shields.io/badge/PayPal-00457C?style=for-the-badge&logo=paypal&logoColor=white)](https://www.paypal.com/paypalme/elav)

Vielen Dank für deine Unterstützung!

---

## Mitwirkende und Danksagung

CasterManager baut auf der Arbeit vieler Menschen auf, die Audiogeräte unter Linux nutzbar machen.

* **jnbr** hat mit [`rcp2-cli`](https://github.com/jnbr/rcp2-cli) das USB Protokoll des RØDECaster Pro II und Duo untersucht und Werkzeuge für die Kommandozeile und den Zugriff auf den Massenspeicher entwickelt. Dazu gehören `rcp2-protocol` und `rcp2-core`.
* Die Community hat mit Untersuchungen zu `rodecaster-utility`, Experimenten mit Treibern für Linux im Projekt `open-caster` sowie Arbeiten an `rodecaster-control` und den Routingprofilen für PipeWire beigetragen.

---

## Hinweis zu RØDE und Markenrechten

CasterManager ist ein unabhängiges quelloffenes Projekt. Es besteht keine offizielle Verbindung zu RØDE Microphones oder Freedman Electronics. Keines der beiden Unternehmen hat das Projekt autorisiert oder offiziell unterstützt. Alle Produktnamen und Firmennamen sind Marken oder eingetragene Marken ihrer jeweiligen Inhaber.

---

## Lizenz

CasterManager steht unter der [MIT Lizenz](LICENSE).
