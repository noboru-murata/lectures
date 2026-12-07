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
├── data/courses.yaml            講義の一覧 (top 頁) の並び (order) と，lectures にまだ無い講義 (external．今の講義の頁へリンク)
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
│   └── books/<本の ID>/          講義ノートの本 (quarto book の web 版と PDF．本の make publish が書く．8)
└── docs/                         hugo が組んだもの (GitHub Pages)．手で直さない
```

- 講義は `static/<公開 ID>/` に 1 つ．**いつも最新**で，上書きはいつでもよい．講演の「版」「固定」「PUB_FIX」「tag」は無い．
- 過去の年度は講義側にだけ残す (`archive/<年度>/` と git の tag．_meta/handoff-lectures.org)．
- top 頁 (2026-12-07，ユーザーの決定): 講義と講義ノートを横長のパネルに 1 つずつ．題が講義の頁 (本は web 版) へのリンクで，右の欄にボタン
  (講義は meta.yml の books の講義ノート，本は PDF)．並びは data/courses.yaml の order．
  進行中で lectures にまだ無い講義 (統計データ解析II #165e83，多変量解析 #68be8d / #2a6f4a) は external に書き，今の講義の頁へリンクする．資料の頁がまだ無い講義 (情報学習論 #00a3af / #00727a) は url を書かない (題はリンクにせず「準備中」)．
  lectures に移したら (static/<公開 ID>/ ができたら) external の項は使われない (消してよい)．
- 資料の置き場所の名前 (slides/，pdfs/，code/，zips/，org/) は今の講義の hugo のサイトにそろえた．

## 2. URL の約束

| 頁 | URL |
|---|---|
| 講義の一覧 | `https://noboru-murata.github.io/lectures/` |
| 講義の頁 | `…/lectures/<公開 ID>/` (概要，講義全体の資料，回の一覧，記事の一覧) |
| 回の頁 | `…/lectures/<公開 ID>/lectureNN/` (スライドの埋め込み，回の資料，前後の回) |
| 記事の頁 | `…/lectures/<公開 ID>/<名前>/` (手で書いた頁) |
| 資料 | `…/lectures/<公開 ID>/slides/lectureNN.html` など (static/ の並びのまま) |
| 講義ノートの本 | `…/lectures/books/<本の ID>/` (web 版)，`…/books/<本の ID>/<本>.pdf` (本の頁は作らない．8) |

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
kind: course                  # course (講義)．講義ノートの本は static/books/ (8)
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
books: [probability, statistics]  # 講義ノートの本 (8) の ID．講義の頁の「資料」に web 版と PDF へのリンクが出る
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

講義側の `course/Makefile` (export.mk の後) に次を書く (2026-12-07)．oxq-lecture-files.py は PyYAML を使うので uv で動かす
(PEP 723 の依存に書いてある．Mac の python3 には PyYAML が無い)．`UV` は export.mk が決める．

```make
PUB_ID    := statistical-data-analysis1
PUB_ROOT  := $(OXQ)/../lectures
PUB_FILES := $(shell $(UV) run --quiet --script $(OXQ_BIN)/oxq-lecture-files.py ../publish/meta.yml --map slides=_dist --map pdfs=. --map code=.:../code --org .)
include _quarto/mk/publish.mk
```

1. 講義側で `make publish` (publish.mk が `static/<公開 ID>/` と `content/<公開 ID>/` に写し，検査して，`hugo` で docs/ を組み直す)．
2. lectures で `git status` と `git diff` を見て commit．push はユーザー．

## 7. ライセンス

- 資料: CC BY-NC 4.0 (`LICENSE`)．コード (R のスクリプト，qmd のコード，html の中のスクリプト): MIT (`LICENSE-CODE`)．
- 講義ごとに変えるときは meta.yml の `license` に書く．

## 8. 講義ノートの本 (2026-12-07)

講義ノートの本 (lecture_notes/textbooks/<本>/ の quarto book) は `static/books/<本の ID>/` に置く．本の頁は作らない．

- **ユーザーの決定**: 講義の一覧の下に見出し「講義ノート」で本を並べ，それぞれの web 版と PDF にリンクする．
  講義の頁の「資料」からも，その講義の meta.yml の `books: [<本の ID> ...]` の本へリンクする．
  4 冊とも図は自作 (figures_cleared: true でよい)．今は講義していない本も出す．
- 本の ID: `probability`，`statistics`，`multivariate-analysis`，`signal-processing` (フォルダ名の _ を - に．講義の公開 ID と同じ名前でも books/ の下なのでぶつからない)．
- 本の側: 本の Makefile (または textbooks/_common/book.mk) で `include $(OXQ)/_quarto/mk/book-publish.mk`．本のフォルダに `publish.yml`:
  ```yaml
  figures_cleared: true   # 要る (無いと検査で止まる)
  order: 1                # 一覧の並び (小さい順．無ければ ID の順)
  # license: CC-BY-NC-4.0 (既定) / abstract: 一覧の紹介 / color / color_text
  ```
  題・副題・著者は `book-meta.yaml` から．`_publish/` (検査の場所) は git の対象外にする．
- 手順: 本のフォルダで `make` (web 版と PDF を一度に) → `make publish` (`_build/_book/` を写し，`meta.yml` を作って検査し，
  `static/books/<本の ID>/` に写して hugo) → lectures で `git status` と `git diff` を見て commit．push はユーザー．
- 公開側の `static/books/<本の ID>/meta.yml` は `oxq-book-meta.py` が作る (手で書かない．items は web 版 `index.html` と PDF)．
