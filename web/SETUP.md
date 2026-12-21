# Sundown Flip: putting it on CrazyGames

The game is ready to upload as it is. There's no server or account to set up.

## What's in the zip

`sundown-flip-crazygames.zip` holds a single file, `index.html`, with the fonts, music and everything else built in. Upload the zip exactly as it is. You can also open `index.html` on its own to play it in any browser.

## 1. Make your 3 cover images

CrazyGames asks for three covers that look alike:

- **Landscape:** 1920 × 1080
- **Portrait:** 800 × 1200
- **Square:** 800 × 800

The only text allowed is the game's title. Don't add borders, words like "New" or "Play", icons, or store logos.

## 2. Upload to CrazyGames

At https://developer.crazygames.com, create a new HTML5 game and upload the zip. In the submission form:

- **Orientation:** portrait (this is what phones use). The game adapts by itself: on laptops and desktops it fills CrazyGames' wide game window in landscape, and on phones it plays in portrait.
- **Progress save:** switch this on. Players then keep their gems, skins, upgrades and level progress in their CrazyGames account. Without it, progress is only kept in that browser.
- **Multiplayer:** no.

## 3. Test it in the preview

Use the Developer Portal's preview / QA tool, which runs the game as it will be on CrazyGames:

- **Levels:** play level 1, crash and check it restarts, then finish it and check level 2 unlocks.
- **Endless:** play a run, then check **Play again** and **Shop** work.
- **Race:** pick a difficulty and race the bot.
- **Sound:** check the music starts after your first tap, and that the mute and **Music: On/Off** buttons work.

## How the game uses CrazyGames

- **Saves:** progress goes into the player's CrazyGames account (needs Progress save, step 2).
- **Ads:** an ad break can play before **Play again**, before a new race and before the next level, and CrazyGames limits how often. Players can choose to watch an ad to double the gems from a run, race or level. During a Basic Launch CrazyGames turns ads off. The game just carries on, and the double-gems button says no ad is available.
- **Gameplay events:** the game reports loading, gameplay start/stop, and "happy time" (a new best score, a race win or a level cleared).
- **Sound:** sound and music mute during ads, when the tab is hidden, and whenever CrazyGames' own mute setting is on.
- **Phones:** in the CrazyGames app's fullscreen mode the game keeps clear of the notch and home bar.
- **Screen shape:** CrazyGames tells the game whether the player is on a phone, tablet or computer. Computers get the landscape layout (the climbing column in the middle with the scenery stretching to both sides and a side-by-side menu), phones get portrait.
