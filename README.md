# MyDoll Linux (Buildroot External Tree)

Минимальная кастомная ОС на базе **Buildroot 2025.02 LTS** (`x86_64`, `glibc` Bootlin toolchain).
Собирается автоматически в облаке через GitHub Actions без загрузки исходников на локальный ПК.

## Состав первой сборки
- Ядро Linux LTS с поддержкой `virtio`, `e1000`, `9P`, `loop`, `ext4`, `btrfs`, `nvme`, `ahci`, `xhci`/`usb-hid`, `simpledrm`
- `glibc` (Bootlin prebuilt toolchain — сборка в облаке за ~5–10 минут)
- `bash`, `busybox`, `nano`, `dropbear` (SSH), `htop`, DHCP на `eth0`
- Rootfs-образ `rootfs.ext4` (256 МБ), логин `root` / пароль `root`

## Как собрать в облаке
1. Создай репозиторий на GitHub и запушь туда эту папку.
2. Открой вкладку **Actions** → дождись завершения **Build MyDoll Linux**.
3. Скачай артефакт `mydoll-images` и распакуй `bzImage` и `rootfs.ext4` в папку `images/`.

## Запуск в QEMU
```bash
chmod +x run-qemu.sh
./run-qemu.sh       # консольный режим (ttyS0)
./run-qemu.sh gui   # графическое окно (tty0)
```
SSH в виртуалку: `ssh -p 22022 root@127.0.0.1` (пароль `root`).
