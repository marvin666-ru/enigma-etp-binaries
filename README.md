# Enigma ETP — установочные сборки

В текущей ветке находятся актуальные сборки. Исходники хранятся в приватном репозитории.

| Компонент | Актуальная публикация |
|---|---|
| Сервер, stable | 1.1.14 — `release.json` |
| Сервер, beta | 1.1.15 — `release-beta.json` ([изменения](SERVER_1.1.15_BETA.md)) |
| Keenetic, stable | 1.1.32 — [инструкция](KEENETIC.md) |
| Keenetic, beta | 1.1.36 — [инструкция](KEENETIC.md) |
| Android, stable | 2.1.4 — `android-release.json` |
| macOS, Apple Silicon | 0.31.16 — [инструкция](MACOS.md) |

## Keenetic: установка и обновление

Актуальная стабильная версия — **1.1.32**. На роутере должен быть установлен Entware.

Подключитесь к SSH роутера, выполните `exec sh`, затем вставьте команду целиком:

```sh
mkdir -p /opt/tmp && cd /opt/tmp && wget -O etp-install.sh https://raw.githubusercontent.com/marvin666-ru/enigma-etp-binaries/main/install-keenetic.sh && /opt/bin/sh etp-install.sh
```

Нужен `wget` с поддержкой HTTPS. Вариант с `curl` и дальнейшая настройка описаны в [инструкции Keenetic](KEENETIC.md).
Скрипт скачивает сборку, проверяет SHA-256 и запускает установку. При обновлении сохраняются профили, токен Web API и пользовательские маршруты. При чистой установке ETP-ссылка добавляется через веб-интерфейс роутера.

## Сервер: ручная установка стабильной версии

Скачайте четыре части `etp-turnkey-1.1.14.part-aa`, `part-ab`, `part-ac`, `part-ad` в одну папку. На VPS выполните:

```sh
cat etp-turnkey-1.1.14.part-aa etp-turnkey-1.1.14.part-ab etp-turnkey-1.1.14.part-ac etp-turnkey-1.1.14.part-ad > etp-turnkey-1.1.14.tar.gz
echo "c89db396d6e0586473a1a1c0a7007d12e5afd3acdac47c31911609341df55821  etp-turnkey-1.1.14.tar.gz" | sha256sum -c -
tar -xzf etp-turnkey-1.1.14.tar.gz
cd turnkey
sha256sum -c MANIFEST.sha256
```

Новая установка: `sudo bash ./install.sh`.
Обновление существующего сервера: `sudo bash ./upgrade.sh` — с сохранением ключей, сертификатов и профилей.

## Сервер: beta

Установленные клиенты получают список частей из `release-beta.json`.
Для ручной сборки используйте четыре файла `etp-turnkey-1.1.13.part-aa`, `part-ab`, `part-ac`, `part-ad` в этом порядке.
SHA-256 объединённого архива: `01d85f5ac07168f2ccdb385fd47d9228224d372ff2ae7a9a37a156f7adb3a030`.
Выпуск остаётся в beta.

Манифест `udp-diagnostics-release.json` и связанный с ним отдельный диагностический пакет сохранены.

## UDP-буферы в 1.1.14 stable

Чистая установка и обновление применяют все шесть параметров: `net.core.rmem_default=1048576`, `net.core.rmem_max=7340032`, `net.core.wmem_default=212992`, `net.core.wmem_max=7340032`, `net.ipv4.udp_rmem_min=4096`, `net.ipv4.udp_wmem_min=4096`. Более высокие текущие и сохранённые значения сохраняются. Настройки записываются в `/etc/sysctl.d/99-enigma-etp.conf` и проверяются после применения; ошибки не игнорируются. Основа выпуска — stable 1.1.12, без изменений обработки UDP из beta 1.1.13.
