# Enigma ETP — установочные сборки

В текущей ветке находятся актуальные сборки. Исходники хранятся в приватном репозитории.

| Компонент | Актуальная публикация |
|---|---|
| Сервер, stable | 1.1.12 — `release.json` |
| Сервер, beta | 1.1.13 — `release-beta.json` |
| Keenetic, stable/beta | 1.1.30 — [инструкция](KEENETIC.md) |
| Keenetic, проверка чистой установки | [1.1.31, ZIP для Mac](Enigma-ETP-Keenetic-1.1.31-manual-mac.zip), отдельная ручная сборка |
| Android, stable | 2.1.4 — `android-release.json` |
| macOS, Apple Silicon | 0.31.16 — [инструкция](MACOS.md) |

## Сервер: ручная установка стабильной версии

Скачайте `etp-turnkey-1.1.12.part-aa` и `etp-turnkey-1.1.12.part-ab` в одну папку. На VPS выполните:

```sh
cat etp-turnkey-1.1.12.part-aa etp-turnkey-1.1.12.part-ab > etp-turnkey-1.1.12.tar.gz
echo "6703d3f8fea91fd70928c5ae429d49c1151c0090401148637b8e9a36cf9124eb  etp-turnkey-1.1.12.tar.gz" | sha256sum -c -
tar -xzf etp-turnkey-1.1.12.tar.gz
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
