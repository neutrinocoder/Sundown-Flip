# Sundown Flip: Android app

This folder is a ready-made Android app project for Sundown Flip. You open it in **Android Studio** (Google's free app-making program) to put the game on your phone, or to make the file Google Play needs.

What's different from the CrazyGames version:

- **Portrait only:** it fills tall phone screens.
- **Back button:** the phone's Back button pauses the game, goes back a screen, and closes the app from the main menu.
- **Leaving the app:** the game pauses and goes quiet when you switch to another app.
- **Icon and splash:** it has its own app icon (including the Android 13+ themed icon) and a splash screen.
- **No ads, nothing online:** progress is saved on the phone.

## What you need

- A computer (Windows, Mac or Linux) with an internet connection
- Your Android phone and its USB cable

## 1. Install Android Studio

Download it free from **developer.android.com/studio** and install it with the default options. On first launch, let it download the Android SDK it asks for.

## 2. Open the project

**From the zip:** unzip `sundown-flip-android.zip` somewhere easy, like your Documents folder.

**From GitHub:** you also need **Node.js** (nodejs.org). In this `android-app` folder, run `npm install` once. That downloads the Capacitor parts the project links to into `node_modules`.

Then:

1. In Android Studio choose **Open**, then pick the **`android`** folder *inside* this folder. Don't pick the outer folder.
2. If it asks, choose **Trust Project**.
3. Wait while it says **Gradle sync** at the bottom. The first time, it downloads what it needs, which can take 5–15 minutes. Wait until it finishes before moving on.

## 3. Put it on your phone

### Option A – with a USB cable (recommended)

1. On the phone, open **Settings → About phone** and tap **Build number** 7 times. This unlocks "Developer options". On some phones Build number is under *Software information*.
2. Go to **Settings → System → Developer options** (or search Settings for "Developer options") and turn on **USB debugging**.
3. Plug the phone into the computer. On the phone, tap **Allow** when it asks about USB debugging.
4. In Android Studio, pick your phone in the device list at the top, then press the green **Run ▶** button.

The game installs and opens on your phone. It stays there like any other app, with the Sundown Flip icon.

### Option B – make an APK file and copy it to the phone

1. In Android Studio choose **Build → Build Bundle(s) / APK(s) → Build APK(s)**.
2. When it finishes, click **locate** in the pop-up. The file is `app-debug.apk`, found at `android/app/build/outputs/apk/debug/`.
3. Copy that file to your phone (USB, Google Drive, email to yourself…), then tap it on the phone. If Android asks, allow your Files app or browser to **install unknown apps**.

**Note about 2027:** Google is starting a new rule called *Android developer verification*. On most phones, installing an APK like this from a developer who hasn't registered with Google will need extra steps. If Option B stops working, use Option A: installing with Android Studio over USB still works. Google is also adding a free, limited "student and hobbyist" developer account for sharing apps with a small number of phones.

## 4. Changing the game later

The game itself is the single file `android/app/src/main/assets/public/index.html`. To update the app with a new version of the game:

1. Replace that file with the new `index.html` (the CrazyGames build works too: it just won't find the CrazyGames SDK, and plays without ads). If you have this repository, run `sh build-web.sh` in `android-app` instead: it does the copy for you and removes the CrazyGames SDK.
2. Press **Run ▶** again (Option A) or rebuild the APK (Option B).

## 5. Publishing on Google Play (optional, for later)

- **App ID:** the app's ID is `com.sundownflip.game`. If you want a different one, change it **before** your first upload, because it can never change after that. It's `applicationId` in `android/app/build.gradle` (also update `appId` in `capacitor.config.json`).
- **Account:** you need a **Google Play Console** developer account. It has a one-off registration fee, and Google checks your identity.
- **Upload file:** Play wants an **Android App Bundle (.aab)**, not an APK. In Android Studio, use **Build → Generate Signed Bundle / APK → Android App Bundle** and create a new *key store* when asked. **Back up the key store file and its passwords.** You need them for every future update.
- **Testing rule:** new *personal* developer accounts must run a **closed test with at least 12 testers, opted in for 14 days in a row**, before Google lets you publish to everyone.
- **Store listing:** you'll need an icon, screenshots, a description and a privacy policy link. The covers and the description you wrote for CrazyGames are a good start.
