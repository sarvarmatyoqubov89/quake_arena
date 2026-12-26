# Iron Arena

Quake uslubidagi 3D arena o'yini: brauzer, Android TV (Mi TV Box) va Android telefon uchun.

**Brauzerda o'ynash:** https://sarvarmatyoqubov89.github.io/quake_arena/

| Fayl | Vazifasi |
|---|---|
| `index.html` | O'yinning o'zi |
| `ch/` | Personajlar, qurollar, buyumlar va arenalar. O'yin shu papkasiz sodda ko'rinishda ochiladi |
| `app/`, `*.gradle` | Android ilova (`uz.ironarena.game`) |
| `sync-web.sh` | `index.html` va `ch/` ni ilova ichiga ko'chiradi. Actions buni o'zi bajaradi |

## APK yig'ish
Har push'dan keyin **Actions → "Iron Arena build" → Artifacts → `IronArena`** da fayl tayyor bo'ladi.
- Imzo kaliti qo'shilmagan bo'lsa: `IronArena-sinov-N.apk`, faqat sinash uchun. Har yig'ishda imzosi boshqa, yangisini o'rnatishdan oldin eskisini o'chiring.
- Kalit qo'shilgan bo'lsa: `.aab` (Play Console uchun) va `.apk`.

## Imzo kaliti (Play uchun, faqat bir marta)
Ubuntu'da `./make-key.sh`. `~/iron-arena-key` papkasi paydo bo'ladi. Repo → Settings → Secrets and variables → Actions → New repository secret:
- `KEYSTORE_BASE64` — `KEYSTORE_BASE64.txt` ichidagi matn
- `KEYSTORE_PASSWORD` — `KEYSTORE_PASSWORD.txt` ichidagi matn

Papkani zaxiralab qo'ying. **Repoga yuklamang.** Paket nomini Play'ga birinchi yuklashdan keyin o'zgartirib bo'lmaydi.

## O'yinni yangilash
Ildizdagi `index.html` va `ch/` ni almashtirib push qiling. Sayt ham, ilova ham yangilanadi, versiya raqami o'zi oshadi.
Android Studio'da yig'sangiz, avval `bash sync-web.sh` ni ishga tushiring.

## 3D modellar
Odam tanasining asosi — MakeHuman bazaviy modeli (CC0). Kiyim, zirh, qurol va teksturalar shu o'yin uchun yasalgan.
