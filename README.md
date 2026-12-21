# Sundown Flip

A cosy, addictive one-tap game. You play as a little slime that boings from wall to wall, climbing up through a glowing sunset sky. Dodge spikes, spinning gears and falling spike balls as you rise from the sunset hills, through the clouds and into the stars.

![Sundown Flip](covers/cover-landscape-1920x1080.png)

**▶ Play it: [aaditmuk.com/sundown-flip](https://aaditmuk.com/sundown-flip/)**

## Game modes

- **Levels:** 40 hand-made levels across 4 worlds (Golden Hills, Red Clouds, Twilight, Starfall), from Easy to Insane. Beat each level to unlock the next.
- **Endless:** climb as high as you can while the game gets faster and harder.
- **Race:** go 1v1 against a bot to the finish line on Easy, Medium or Hard.

Collect gems to unlock 9 slime skins and upgrade the power-ups: Shield, Slow-mo, Magnet, Tiny and Speed up. Mellow lofi music plays in the background.

## Controls

- **Hold** to squish the slime against the wall, **let go** to boing across to the other wall.
- Touch anywhere on a phone. On a computer, use the left mouse button, **Space**, **Up arrow** or **W**.
- **P** or **Esc** pauses.

## What's in this repository

| Folder | What it is |
| --- | --- |
| [`web/`](web) | The game itself. `web/src/game.html` is the source; `web/dist/index.html` is the finished single-file game (fonts built in) that you upload to CrazyGames or open in any browser. |
| [`android-app/`](android-app) | The Android app (Capacitor). Open `android-app/android` in Android Studio. See [`android-app/ANDROID-GUIDE.md`](android-app/ANDROID-GUIDE.md). |
| [`covers/`](covers) | The three CrazyGames cover images (1920×1080, 800×1200, 800×800). |

## Building

The game is plain HTML5 Canvas and JavaScript with no game engine. Music and graphics are made in code.

**Web / CrazyGames build:**

```sh
cd web
npm install
sh build.sh        # writes dist/index.html
```

Upload `web/dist/index.html` to CrazyGames. See [`web/SETUP.md`](web/SETUP.md) for the submission settings.

**Android app:**

```sh
cd android-app
npm install        # Capacitor parts the Android project links to
sh build-web.sh    # copies web/dist/index.html into the app (without the CrazyGames SDK)
```

Then open `android-app/android` in Android Studio and press **Run ▶**. Details are in the [Android guide](android-app/ANDROID-GUIDE.md).

## Notes

- Online 1v1 races and the online leaderboard are built in but switched off (`ONLINE_RACES` in `web/src/game.html`). They would need a Firebase project. `web/src/fb.js`, `firebase-config.js` and `database.rules.json` are kept for that.
- On CrazyGames, progress is saved with the CrazyGames SDK. In a browser or the Android app, it's saved on the device.
