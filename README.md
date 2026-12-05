<h1 align="center">Hill Rider</h1>

<p align="center">
  A 3D off-road driving game for web and Android.
</p>

<p align="center">
  <a href="https://hill-rider.online/"><strong>Play online</strong></a>
  &nbsp;·&nbsp;
  <a href="https://github.com/mdjunayet10/Hill-Rider/releases/latest"><strong>Download the Android APK</strong></a>
</p>

<p align="center">
  <a href="https://hill-rider.online/">
    <img src="docs/images/garage.webp" alt="Hill Rider's 3D garage showing the Trailbird 4x4 and the Clover Valley trail card" width="960">
  </a>
</p>

## Take on the trails

Climb steep grades, carry speed through dips, and manage your fuel between pickups. Hill Rider renders the terrain, driver, and vehicles in 3D and uses a side-on camera so you can read the road ahead.

- **Drive and explore.** Pick up coins, gems, and fuel as you tackle different trails. The HUD shows your fuel, distance, speed, and progress toward the finish.
- **Build your garage.** Unlock maps and vehicles, change your paint, and upgrade the engine, suspension, tires, and fuel tank.
- **Track your progress.** Chase distance records and achievements. Play as a guest or sign in to sync your progress to your account.

![The Trailbird 4x4 climbing a hill on Clover Valley in the live game](docs/images/clover-valley.webp)

## Play on web or Android

| Platform | How to start | Controls |
| --- | --- | --- |
| **Desktop browser** | Open [hill-rider.online](https://hill-rider.online/) and select **Play**. | **D** or **Right Arrow** for gas. **A** or **Left Arrow** for brake. |
| **Mobile browser** | Open the game in landscape and select **Play**. | Tap the on-screen **Gas** and **Brake** pedals. |
| **Android app** | Get the signed APK from the [latest GitHub release](https://github.com/mdjunayet10/Hill-Rider/releases/latest). The release supports Android 7.0 or later on compatible 64-bit devices. | Tap the on-screen pedals. |

## Built with

| Area | Tools and implementation |
| --- | --- |
| **Engine and gameplay** | **Godot 4.6** and **GDScript** power the vehicle simulation, progression, menus, and HUD. The driving code models wheel contact, suspension, and traction on slopes. |
| **3D graphics and terrain** | Godot's **Compatibility renderer**, **glTF/GLB** models, and shaders render the vehicles and environments. **ArrayMesh** builds terrain in chunks, and **MultiMesh** draws repeated scenery. |
| **Sound** | Godot audio players handle in-game sound effects from WAV assets. |
| **Web** | The Godot web export runs with **WebAssembly** and **WebGL 2**. An **HTML, CSS, and JavaScript** shell handles loading, browser input and audio, and the account bridge. **Firebase Hosting** serves the game. |
| **Android** | The Godot Android export is distributed as a **signed APK**. A native **Java** plugin connects to the **Google Mobile Ads SDK** for rewarded ads. The web build has a **Google H5 Games Ads** integration. |
| **Accounts and saves** | **Firebase Authentication** supports Google sign-in and email/password accounts. **Cloud Firestore** syncs signed-in progress, and guest progress saves locally. |

## Languages and their roles

| Language | What it does in Hill Rider |
| --- | --- |
| **GDScript** | Runs the current Godot game, including driving, terrain generation, menus, progression, and the public driving sample. |
| **Godot Shading Language** | Renders terrain, roads, water, foliage, and vehicle paint. |
| **JavaScript** | Handles the browser launcher, sign-in, and audio. It also powers backend workers and browser tests. |
| **HTML and CSS** | Structure and style the browser shell, loading screen, and account recovery pages. |
| **Java** | Connects the current Android game to Google sign-in and rewarded ads. |
| **Python** | Exports builds, prepares 3D assets, and runs automated checks. |
| **SQL and Firestore Rules** | Define backend tables, migrations, and access rules for cloud saves. |
| **Dart, Kotlin, and Swift** | Dart powers the earlier Flutter edition. Kotlin and Swift cover its native Android and iOS code, with Gradle build scripts in Kotlin DSL. |
| **Shell and Windows Batch** | Launch local tools and run the Gradle wrapper. |

## Standalone Godot sample

The [sample project](sample/) is a compact driving demo with a 270 m trail. Open [sample/project.godot](sample/project.godot) in Godot 4.6 and press **F5**. The [sample guide](docs/sample-guide.md) explains the controls, terrain, and movement code.

## Report a bug

Include your device, browser or app version, and what you were doing when the issue happened. [Open a bug report](https://github.com/mdjunayet10/Hill-Rider/issues/new?template=bug-report.yml)
