# NanoPi NEO Core — Buildroot firmware

Buildroot подключается как submodule, весь пользовательский код хранится в этом репозитории.

---

## Структура

```
nanopi-neo/
├── buildroot/        # BR2_EXTERNAL (наш код)
│   ├── board/
│   ├── configs/
│   ├── linux/
│   ├── overlay/
│   ├── users.txt
│   ├── Config.in
│   ├── external.mk
│   └── external.desc
│
└── buildroot-src/    # upstream Buildroot (submodule)
```

---

## Сборка

```bash
git clone <repo_url> nanopi-neo
cd nanopi-neo
git submodule update --init --recursive

cd buildroot-src
make BR2_EXTERNAL=../buildroot nanopi_neo_core_defconfig
make
```

---

## Результат

Готовые образы:

buildroot-src/output/images/

Основной файл:

* `sdcard.img`

---

## Запись на SD-карту

 **Внимание:** выбери правильное устройство (`/dev/sdX`)


sudo dd if=output/images/sdcard.img of=/dev/sdX bs=4M status=progress conv=fsync


После записи:

sync
---

## Кастомизация

* **Overlay:** `buildroot/overlay/` → файлы rootfs
* **Пользователи:** `buildroot/users.txt`
* **post-build:** `buildroot/board/.../post-build.sh`
* **Ядро:** `buildroot/linux/defconfig`
* **Образ:** `buildroot/board/.../genimage.cfg`

---

## Обновление Buildroot


cd buildroot-src
git pull

=======
# nanopi_neo

