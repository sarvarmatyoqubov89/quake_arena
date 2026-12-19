# Temir Arena — Android TV (Mi TV Box) ilovasi

O'yin internetsiz ishlaydi: `index.html` va `three.min.js` ilova ichida (`app/src/main/assets`).

## APK yig'ish (GitHub Actions, kompyuterga hech narsa o'rnatmasdan)
1. GitHub'da yangi repo oching (masalan `temir-arena-android`) va shu papkadagi hamma faylni yuklang
   (`.github` papkasi ham bo'lishi shart).
2. Repo'dagi **Actions** bo'limiga kiring — "APK yig'ish" o'zi ishga tushadi (3–5 daqiqa).
3. Tugagach, ishga tushgan jarayonni oching → pastdagi **Artifacts** → `TemirArena-apk` ni yuklab oling
   (ichida `TemirArena.apk`).

## Android Studio bilan (ixtiyoriy)
Papkani Android Studio'da oching → Build → Build APK(s).

## O'yinni yangilash
Yangi `index.html` ni `app/src/main/assets/` ga qo'ying (ichida `three.min.js` mahalliy yo'li qolsin)
va `app/build.gradle` dagi `versionCode` ni 1 ga oshiring.
