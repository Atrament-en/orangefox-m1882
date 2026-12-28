# OrangeFox 12.1 для Meizu 16th (`m1882`) — під Android 15 (LineageOS 22.2)

Ця папка — готовий **device tree + GitHub Actions workflow** для збірки свіжого **OrangeFox `fox_12.1`** з підтримкою **retrofit dynamic partitions**, на основі файлів із твоєї прошивки `lineage-22.2-20261222-nightly-m1882-signed.zip`.

## Що вже витягнуто прямо з твоєї прошивки LineageOS 22.2
- `prebuilt/Image.gz-dtb` — ядро `Linux 4.9.337-perf+` (Clang 19, 22.12.2026)
- `prebuilt/dtbo.img` — `recovery_dtbo` (168 952 байт)
- `recovery/root/system/etc/init/init.qcom.recovery.rc` — оригінальний init-скрипт Lineage Recovery
- Точні параметри заголовка (`header_version=1`, `page_size=4096`, `kernel_offset=0x00008000`, `ramdisk_offset=0x01000000`, `tags_offset=0x00000100`, повний `cmdline`)
- Точна схема **retrofit dynamic partitions** із `unsparse_super_empty.img`:
  - `super` = `system` (3 GiB) + `vendor` (1 GiB) + `custom` (1 GiB) = `5368709120` байт (5 GiB)
  - Група `qti_dynamic_partitions` = `5364514816` байт
  - Логічні розділи: `system`, `system_ext`, `product`, `vendor`, `odm`
- Інструменти: `fastbootd`, `lptools`, `lpunpack`, `lpmake`, `lpdump`, `magiskboot`

## Як зібрати готовий `OrangeFox.img` (без Linux на ПК)
1. Створи новий репозиторій на GitHub (наприклад, `orangefox-m1882`).
2. Завантаж у корінь репозиторію **весь вміст цієї папки** `orangefox-m1882` (обов'язково включно з прихованою папкою `.github/workflows/build_orangefox.yml` і папкою `prebuilt/`).
3. Відкрий вкладку **Actions** → вибери **Build OrangeFox 12.1 (Meizu 16th m1882)** → натисни **Run workflow**.
4. Дочекайся завершення збірки (~40–90 хв) і скачай артефакт `OrangeFox-fox_12.1-m1882` (`recovery.img` та `OrangeFox-*.zip`).

## Як безпечно протестувати (обов'язково!)
Не прошивай одразу в розділ `recovery`! Спочатку перевір завантаження в пам'ять:
```bash
fastboot boot recovery.img
```
Перевір, чи працюють:
1. Екран і тачскрін
2. Монтування `system`, `system_ext`, `product`, `vendor`, `odm`
3. ADB та MTP
4. `fastbootd`

Якщо все ок — тоді можна прошивати:
```bash
fastboot flash recovery recovery.img
```

## Важливі примітки
- **Розшифрування `/data` (`fileencryption=ice`):** у цій базовій конфігурації `TW_INCLUDE_CRYPTO := false`, тому що в `recovery.img` від LineageOS немає vendor-блобів (`qseecomd`, `keymaster`, `gatekeeper`). Тобто OrangeFox працюватиме для прошивки ZIP/IMG, роботи з динамічними розділами, `adb sideload`, `fastbootd`, Wipe і бекапу `boot`/`dtbo`/`persist`, але зашифрований `/data` без додаткових vendor-блобів не відкриє.
- Якщо під час збірки виникне помилка компіляції або на пристрої не спрацює тач/підсвітка — надішли лог із GitHub Actions або `recovery.log`, і я виправлю конфіг.
