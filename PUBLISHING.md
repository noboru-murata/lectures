# 公開の約束 (PUBLISHING.md)

このリポジトリ (lectures) は講義資料を GitHub Pages で公開するためのもの．
**ここには，各講義の `make publish` が `static/<公開 ID>/` に写したものと，Hugo の設定・手で書く頁 (`content/`) だけを置く．
`static/` と `docs/` は手で直さない．**
講義の原本 (org・R・データ) は各講義のフォルダ (`~/Desktop/claude/lecture_notes/<講義>/`) にある．

この文書は，公開側 (lectures)・講義側 (各講義のフォルダ)・ox-quarto の三者の取り決めである．講演の talks/PUBLISHING.md にならう．
決定: 2026-12-06 (ユーザー)．講義側の `make publish` と検査は 2026-12-07 から使える (6)．

## 0. 場所

| | |
|---|---|
| 手元 | `~/Desktop/claude/lectures/` (ox-quarto・talks と同じ階層．講義のフォルダは `~/Desktop/claude/lecture_notes/<講義>/`) |
| GitHub | https://github.com/noboru-murata/lectures (public．main の /docs を Pages で公開) |
| 公開の URL | https://noboru-murata.github.io/lectures/ (講義の一覧) |
| 頁の型 | ox-quarto の `hugo/themes/oxq-pages` (talks と共通のテーマ．`hugo.toml` の `themesDir` で指す) |
| 共通の部品 | ox-quarto の `_quarto/mk/publish.mk` と `_quarto/bin/oxq-publish.py` |

## 1. 講義と回

```
lectures/
├── PUBLISHING.md  README.md  LICENSE  LICENSE-CODE  hugo.toml
├── content/
│   ├── _content.gotmpl          static/ の meta.yml から講義と回の頁を作る (talks と同じファイル)
│   └── <公開 ID>/<名前>.md      手で書く頁 (R の導入などの記事．ox-hugo で書き出す．あれば)
├── static/                       各講義の make publish が書く (手で直さない)
│   ├── .nojekyll
│   └── <公開 ID>/                講義 1 つ (いつも最新．年度の版は作らない)
│       ├── meta.yml              講義の情報と回の並び (講義側の原本から作られる)
│       ├── slides/lectureNN.html 配付版のスライド (1 本の html．教室版は出さない)
│       ├── pdfs/lectureNN.pdf    ハンドアウト
│       ├── code/                 lectureNN.R，practiceNN.qmd，practiceNN.html (講義による)
│       ├── zips/                 データ (data.zip など)
│       └── org/                  原本 (org．出すときだけ)
└── docs/                         hugo が組んだもの (GitHub Pages)．手で直さない
```

- 講義は `static/<公開 ID>/` に 1 つ．**いつも最新**で，上書きはいつでもよい．講演の「版」「固定」「PUB_FIX」「tag」は無い．
- 過去の年度は講義側にだけ残す (`archive/<年度>/` と git の tag．_meta/handoff-lectures.org)．
- 資料の置き場所の名前 (slides/，pdfs/，code/，zips/，org/) は今の講義の hugo のサイトにそろえた．

## 2. URL の約束

| 頁 | URL |
|---|---|
| 講義の一覧 | `https://noboru-murata.github.io/lectures/` |
| 講義の頁 | `…/lectures/<公開 ID>/` (概要，講義全体の資料，回の一覧，記事の一覧) |
| 回の頁 | `…/lectures/<公開 ID>/lectureNN/` (スライドの埋め込み，回の資料，前後の回) |
| 記事の頁 | `…/lectures/<公開 ID>/<名前>/` (手で書いた頁) |
| 資料 | `…/lectures/<公開 ID>/slides/lectureNN.html` など (static/ の並びのまま) |

- 講義の頁・回の頁・記事の頁は同じ形: 上に講義の題 (下に講義の色の帯)，左に「概要・第N講 (題)・記事」の並び，右に中身
  (今の講義のサイトのテーマ docter の形．2026-12-06 ユーザー)．狭い画面では左の並びが上に回の札として並ぶ．一覧の頁は講義を色の印つきで並べる．
- 講義の色 (meta.yml の color) は今の講義のサイトの色を引き継ぐ: 確率・統計 #4d4398，信号処理 #f8b862 (文字は color_text #8a5200)，統計データ解析I #8c0324．
- どの講義の左の並びにも出す**共通の記事** (スライドの使い方など) は lectures の `content/guide/<名前>.md` に 1 つだけ置く (`hugo.toml` の `guide`)．
  頁は `…/lectures/guide/<名前>/`．講義ごとの記事は講義側から写す (6)．
- 公開 ID は英小文字・数字・ハイフンで，一度決めたら変えない．今の講義: `probability-statistics`，`signal-processing`，
  `statistical-data-analysis1` (今の公開のリポジトリ名にそろえた．2026-12-06)．
- 旧サイト (noboru-murata/<公開 ID>，hugo) から lectures への転送の頁は講義側で用意する (旧の `page/lectureNN/` → `…/<公開 ID>/lectureNN/`)．

## 3. 役割

| どこ | 受け持つもの |
|---|---|
| lectures (ここ) | この約束，`hugo.toml`，`content/`，`docs/` を組むこと，公開そのもの (push はユーザー) |
| ox-quarto | テーマ oxq-pages，`publish.mk` と `oxq-publish.py` (集める・写す)，検査 |
| 各講義 | 原本の `publish/meta.yml`，Makefile の変数 |

## 4. meta.yml (講義側の原本 `publish/meta.yml`)

```yaml
title: 統計データ解析I
subtitle: R による統計データの解析
kind: course                  # course (講義) / book (講義の書籍)．一覧の見出しを分ける
color: "#8c0324"              # 講義の色 (頁の上の帯，左の並びの選んだ回の印，一覧の印)．講義ごとに違う色にする
# color_text: "#8a5200"       # 明るい color のとき，文字 (リンク・資料の札) 用の濃い色 (白地とのコントラスト 4.5 以上)．無ければ color を暗くした色
term: 2026 年度 春学期         # 任意．一覧に出す
lang: ja
authors:
  - name: 村田 昇
abstract: >
  講義の頁と一覧に出す 2〜3 行の紹介．
license: CC-BY-NC-4.0
publish:
  notes: false                # 発表者ノートは公開しない
  figures_cleared: true       # 他人の図・データの扱いを確かめてから true
session_label: "第%d講"        # 回の呼び名 (printf の形．既定 "第%d回")
items:                        # 講義全体の資料．path は static/<公開 ID>/ から見た相対パス
  - {kind: data, path: zips/data.zip, label: データ (zip)}
sessions:                     # 回の並び
  - n: 1
    title: R の基本的な操作
    # name: lecture01         # 頁の名前 (既定 lectureNN．n を 2 桁で)
    # subtitle: …
    # status: draft           # 書くと頁を作らない (資料を写すかは make publish の側で決める)
    items:
      - {kind: slides,   path: slides/lecture01.html, label: スライド}
      - {kind: handout,  path: pdfs/lecture01.pdf,    label: ハンドアウト (PDF)}
      - {kind: code,     path: code/lecture01.R,      label: 資料の例題 (R)}
      - {kind: practice, path: code/practice01.qmd,   label: 実習用 (Quarto)}
      - {kind: answer,   path: code/practice01.html,  label: 解答例 (HTML)}
      - {kind: org,      path: org/lecture01.org,     label: 原本 (org)}
```

- 回の頁には，items の最初の `kind: slides` の html を埋め込む．
- **講義全体の資料**で講義の作業 (course/，code/) が作らないもの (講義ノートの PDF，スクリプトの zip など) は，講義側の `publish/files/` に
  公開側と同じ並び (`publish/files/pdfs/note1.pdf` → `pdfs/note1.pdf`) で置く (2026-12-06)．
- `kind` は talks の種類 (`slides` `handout` `report` `report-pdf` `demo` `video` `code`) に `data` `org` `practice` `answer` を足したもの (頁の既定の名前に使う)．
- 公開側の `meta.yml` は `id`・`updated` を足したもの (手で書かない)．
- 手で書いた頁 (`content/<公開 ID>/_index.md`，`content/<公開 ID>/lectureNN.md`) があれば，その題と本文を使い，ほかは meta.yml から引く．

## 5. 公開してよいもの

- talks と同じ種類 (html，PDF，画像，js，css，json，svg など) に加えて，**R のコード (.R)，Quarto (.qmd)，org の原本 (.org)，データ (.zip，.csv)**．
- org の原本は頁からはリンクせず (items に書かない)，`org/lectureNN.org` に置くだけにする (リポジトリを見に行った人が読めるように．2026-12-06 ユーザー)．
- **`publish.figures_cleared: true` でない講義は公開しない** (make publish が止まる．talks と同じ)．他人の図・音，出典のあるデータ (e-Stat・気象庁など) の
  扱いを確かめてから講義側で true にする．出典は資料の中に書く．
- スライドは**配付版** (`_dist/lectureNN.html`，1 本の html) を出す．教室版 (chalkboard・演習の解答つき．`<meta name="oxq-deck" content="live">`) は出さない．
- 学生の氏名・成績・提出物，商標のロゴ (校章など)，実在の顔写真は出さない．
- 発表者ノートは既定で出さない (`publish.notes: false`)．

## 6. 公開の手順

講義側の `course/Makefile` に次を足す (`include _quarto/mk/export.mk` の後．2026-12-07)．公開する資料の並びは meta.yml から作る．

```make
PUB_ID    := statistical-data-analysis1
PUB_ROOT  := $(OXQ)/../lectures
# 公開側のパスの元: publish/files/<パス> → slides は _dist/ (配付版)，pdfs は course/，code は course/ と ../code/．--org で各回の org と preamble.R を org/ に
PUB_FILES := $(shell $(PYTHON) $(OXQ_BIN)/oxq-lecture-files.py ../publish/meta.yml --map slides=_dist --map pdfs=. --map code=.:../code --org .)
include _quarto/mk/publish.mk
```

1. 講義側の `course/` で `make publish`．
   - 足りないもの (配付版のスライド，PDF，R) は make が作る．meta.yml に書いた資料の元が無ければ止まる．
   - 仮置き場 (`_publish/`) に集めて検査し (`check.yml` の種類を足した talks の check.py．`figures_cleared: true` でなければ止まる)，
     `static/<公開 ID>/` に写す (`rsync --delete`)．
   - 講義ごとの記事: `publish/content/*.md` があれば `content/<公開 ID>/` に写す．講義側の `publish/content.org` (ox-hugo) に
     `#+HUGO_BASE_DIR: .` と `#+HUGO_SECTION: ./` を書けば `publish/content/` に書き出される．`_index.md` は講義の頁の題と紹介 (概要) を上書きする．
   - 最後に lectures で `hugo` (docs/ を組み直す)．`HUGO=…` で実行ファイルを指せる．
2. lectures で `git diff` を見て commit．push はユーザー．
3. 確かめるだけなら `make publish-check` (仮置き場に集めて検査)，`make publish-diff` (変わる所を表示)．`make publish-edition` は無い (止まる)．

- 今のサイトの「講義資料」の頁は，講義の頁の「資料」(meta.yml の items) で代える．共通の記事 (`content/guide/`) だけは lectures で直接書く．

## 7. ライセンス

- 資料: CC BY-NC 4.0 (`LICENSE`)．コード (R のスクリプト，qmd のコード，html の中のスクリプト): MIT (`LICENSE-CODE`)．
- 講義ごとに変えるときは meta.yml の `license` に書く．
