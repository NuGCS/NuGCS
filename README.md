<p align="center">
  <img src="resources/icons/android_512x512.png" width="112" height="112" alt="NusantaraGCS paper aircraft">
</p>

<h1 align="center">NusantaraGCS</h1>
<p align="center"><strong>NuGCS · A ground control station for fixed-wing ArduPilot pilots</strong></p>
<p align="center">
  <a href="https://github.com/NuGCS/NuGCS/releases/download/v1.0rc/NusantaraGCS-v1.0rc-Windows-x64.zip"><strong>Download for Windows x64</strong></a>
  &nbsp; · &nbsp; <a href="https://github.com/NuGCS/NuGCS/releases/tag/v1.0rc">Release notes and checksum</a>
  &nbsp; · &nbsp; <a href="https://github.com/NuGCS/NuGCS/issues">Report an issue</a>
</p>

NuGCS puts flight modes, camera selection and a switchable heads-up display within reach on the flight screen. Keep the map open while you check a USB video feed, or bring the video forward and read attitude and telemetry over the image.

> **v1.0rc is our first release candidate.** Use it for simulator and bench testing only. This build has not been validated for flight.

## What changed in NuGCS

| Where to look | What you can do |
| --- | --- |
| **Flight view** | See the connected vehicle’s available flight modes in a scrollable row. The active mode is highlighted. |
| **Video / USB** | Pick a capture device by name and select a supported camera format. Stop recording before switching sources. |
| **HUD** | Overlay a pitch and roll horizon, ground speed, heading and relative altitude on video. A lost link replaces the readings with a warning. |
| **Picture-in-picture** | Drag the resize handle to adjust how much of the map or video you see. NuGCS remembers the size. Double-click the handle to reset it. |
| **Parameters → Full tree** | Review descriptions and edit writable values. Check defaults, choices and ranges where the firmware provides them. A limit is not necessarily a recommended setting. |
| **Sensor Calibration** | Access **Recalibrate Gyro** and **Level Accelerometer** directly from ArduPilot setup. Leveling sets the horizon trim and requires prior six-position calibration. |

The blue paper aircraft and blue-to-black toolbar identify NuGCS. Information messages appear lower on the screen to keep the horizon visible. Confirmations stay centered.

## Try it in five minutes

1. Download the Windows ZIP above and extract the **entire folder**. Run `bin\NusantaraGCS.exe`. Keep the included Qt libraries and plugin folders together.
2. Start an ArduPlane simulator and connect it to NuGCS. Compare the highlighted flight mode with the simulator’s current mode.
3. Connect a USB camera or capture adapter. Open **Video / USB**, select the device, then turn on **HUD**. Change the simulated aircraft’s attitude and watch the horizon respond.
4. Resize the inset, restart NuGCS and check that the size was saved. Open **Full tree** and compare a familiar parameter with the simulator’s value.

A fresh setup favors English, the outdoor color scheme, ArduPilot, fixed-wing aircraft, metric units, decimal degrees and Google Satellite. Existing preferences may override these defaults.

## Help test the release

[Open a NuGCS issue](https://github.com/NuGCS/NuGCS/issues/new) with your Windows version, display scaling, firmware or simulator version, and the steps that reproduce the problem. Include what you expected and what happened. For video issues, add the capture device and selected format. Remove personal details and coordinates from screenshots and logs.

## Project and source

NusantaraGCS is an independent fork of [QGroundControl](https://github.com/mavlink/qgroundcontrol). We build on its mission and survey planning, maps, MAVLink communication and vehicle setup. Thanks to the QGroundControl contributors for that foundation.

- [Compare v1.0rc with its upstream base](https://github.com/NuGCS/NuGCS/compare/d21e80c9f980a335ebf965d32c4a05d2149bb3dd...v1.0rc)
- [Upstream build guide](https://docs.qgroundcontrol.com/master/en/qgc-dev-guide/getting_started/) · [Local development notes](AGENTS.md)
- [Licensing](.github/COPYING.md) · [Apache 2.0](LICENSE-APACHE) · [GPL 3.0](LICENSE-GPL)
