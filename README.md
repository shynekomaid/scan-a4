# scan-a4

Прості скрипти для сканування сторінок A4 у багатосторінковий PDF на Linux.
Писалися під **Epson Perfection V19** (USB), але мають працювати з будь-яким сканером, який бачить SANE.

- **`scan-tui`** — TUI-меню (на [gum](https://github.com/charmbracelet/gum)): пресети, назва файлу, сканування по сторінці, пересканування, поворот, видалення, збереження.
- **`scan-a4`** — консольний варіант без залежності від gum: Enter — наступна сторінка, `f` — зібрати PDF.

## Встановлення (Arch / Omarchy)

```bash
sudo pacman -S --needed sane img2pdf imagemagick gum
yay -S epsonscan2          # драйвер Epson; для V19 стандартний SANE-бекенд не підходить
```

Після встановлення драйвера перепідключи USB-кабель сканера та перевір:

```bash
scanimage -L
# device `epsonscan2:Perfection V19:esci2:usb:...' is a EPSON Perfection V19 flatbed scanner
```

Скрипти в `~/.local/bin` (симлінки, тож `git pull` оновлює їх одразу):

```bash
./install.sh
```

## Використання

```bash
scan-tui
```

```bash
scan-a4                    # → ~/Documents/Scans/scan_<дата>.pdf
scan-a4 договір.pdf
```

### Змінні середовища

| Змінна | За замовчуванням | Що робить |
|---|---|---|
| `SCAN_DIR` | `~/Documents/Scans` | Куди `scan-tui` зберігає PDF |
| `SCAN_DEVICE` | автопошук | Пристрій зі `scanimage -L` |
| `SCAN_DPI` | `300` | Роздільність (`scan-a4`) |
| `SCAN_MODE` | `Color` | `Color` / `Gray` / `BW` (`scan-a4`) |
| `SCAN_ENHANCE` | `1` | `1` — покращення тексту + прибирання фону, `0` — без обробки (`scan-a4`) |

## Як класти аркуш

Текстом донизу, притиснути до кута зі стрілкою на рамці скла; верх сторінки — у бік стрілки.
Для звороту перевертай **по довгій грані** (як сторінку книжки) — тоді зворот не буде догори ногами.
Якщо все ж перевернув — у `scan-tui` є «Повернути останню на 180°».

## Нотатки про Epson Perfection V19

- Тільки планшет: без автоподачі та дуплексу.
- Оптична роздільність 4800 dpi; для документів вистачає 300, для фото — 600.
- A4 у кольорі на 300 dpi — приблизно 20–60 с на сторінку.
- Корисні опції драйвера `epsonscan2` (`scanimage -d <пристрій> -A`):
  `--text-enhance`, `--remove-background`, `--dropout Red|Green|Blue`, `--rotate`, `--brightness`, `--contrast`.

## Ліцензія

[MIT](LICENSE)
