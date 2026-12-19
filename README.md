# Ovoz

Ovoz orqali kompyuterni boshqarish — OpenCode agenti bilan birga ishlaydigan, terminalga
asoslangan ovozli yordamchi.

**Zanjir:** mikrofon → nutqni matnga aylantirish (STT) → OpenCode agenti → javob (matn yoki ovoz).

## Imkoniyatlar

- Gapingizni matnga aylantirib, OpenCode sessiyasiga buyruq sifatida yuboradi.
- Qaysi sessiyada / loyihada ishlashni strelkalar bilan tanlash menyusi (`ovoz` / `ovoz --menu`).
- Naushnikning play tugmasi Enter o‘rnida ishlaydi (MPRIS orqali).
- Tez tugmalar: `Ctrl+B` — orqaga (menyu), `Ctrl+Q` — chiqish.

## O‘rnatish

Zarur tizim vositalari:

- Python 3.12+
- `pipewire` (`pw-record`, `pw-play`)
- `ffmpeg`
- OpenCode (opencode-cli)

```bash
git clone <repo-url>
cd ovoz
./install.sh
```

## Ishlatish

```bash
ovoz                 # strelkalar bilan sessiya/loyiha tanlash menyusi
ovoz --menu          # xuddi shu menyu
ovoz --auto          # Enter bosmasdan: gapira boshlasangiz, jimlikda to‘xtaydi
ovoz --session ID    # aniq bir sessiyaga yuborish
ovoz --dir ~/loyiha  # aniq bir papka/loyihada ishlash
ovoz --reset         # yangi chat boshlash
ovoz --list          # sessiyalar ro‘yxati
ovoz --tts           # javobni ovoz bilan o‘qish (standart: faqat matn)
```

## Kalitlar

- `Enter` — gapirishni boshlash / to‘xtatish
- Naushnik play tugmasi — Enter o‘rnida
- `Ctrl+B` — orqaga (sessiya menyusiga)
- `Ctrl+Q` — chiqish

## Sozlash (ixtiyoriy)

| Muhit o‘zgaruvchisi | Standart | Ma’nosi |
| --- | --- | --- |
| `OVOZ_STT_MODEL` | `opencode-go/gemini-4-argon` | Nutqni matnga aylantiruvchi model |
| `OVOZ_TTS_VOICE` | `uz-UZ-SardorNeural` | Javob ovozi (edge-tts) |
