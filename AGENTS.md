# AGENTS.md - Rules for this repository

Read and follow these rules for every change in this repository.

## Identity and credentials

- Only the GitHub account `mr-nicky-dev` is allowed.
- Use this git identity for every commit:
  - Name: `mr-nicky-dev`
  - Email: `210649914+mr-nicky-dev@users.noreply.github.com`
- Do not use, add, or store credentials of any other account, user, bot, or tool.
- Do not commit tokens, passwords, private keys, cookies, or personal credentials.
- Do not add trailers or co-authors that are not `mr-nicky-dev`.
- Never write `Co-Authored-By`, `Generated with`, `Codebuff`, `codebuff-team`, or
  any other AI/tool identity in commits, messages, files, or documentation.
- Commit messages must not contain attribution to any tool or account other than
  `mr-nicky-dev`.

## Push workflow

- After each update, commit and push to `origin main` as `mr-nicky-dev`.
- Use the existing `gh` login (`gh auth git-credential`). Do not create other
  credential files.
- Before pushing, check the staged diff for secrets and for any identity text
  other than `mr-nicky-dev`.

## Android keystore

- Keystore release Android disimpan di repo privat
  https://github.com/mr-nicky-dev/keystore (file `moviecine-release.jks` dan
  `keystore.properties`).
- Saat build Android, ambil keystore dan `keystore.properties` dari repo tersebut
  lebih dulu.
- Jika pengambilan dari repo tersebut berhasil, wajib pakai keystore itu agar APK
  baru bisa memperbarui APK yang sudah terpasang.
- Jika saat build keystore tidak bisa diambil dari repo tersebut, agen AI boleh
  membuat keystore release baru (alias dan sandi acak), lalu menyimpannya ke repo
  privat https://github.com/mr-nicky-dev/keystore. Catat bahwa APK dengan keystore
  baru tidak bisa memperbarui APK lama tanpa pasang ulang.
- Jangan pernah menaruh keystore, sandi, atau isinya di repo publik, commit, atau chat.

## Scope

- Never run the Android APK through an emulator or full emulation on Linux.
- Document what was tested and what was not tested.
