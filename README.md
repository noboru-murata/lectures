# 講義資料

村田 昇の講義資料 (スライド・ハンドアウト・R のコード・実習の資料・データ) を公開する場所．
頁は https://noboru-murata.github.io/lectures/ (GitHub Pages．main の /docs)．

## ライセンス

- **資料** (スライド，ハンドアウト，実習の資料，図，データ): [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/deed.ja) (`LICENSE`)．
  出典を示せば，営利目的でない限り共有・改変してよい．
- **コード** (R のスクリプト，実習の qmd のコード，html に含まれるスクリプト): MIT (`LICENSE-CODE`)．
- **第三者の部品**: スライドに埋め込まれた reveal.js (MIT)，MathJax (Apache-2.0)，フォントなどは，それぞれ元のライセンスに従う．
- **引用した図・出典のあるデータ**: その出典の権利者に属し，上のライセンスの対象外．
- 講義ごとに異なる場合は，その講義の `meta.yml` の `license` に従う．

## このリポジトリについて

講義の原本は別の場所 (各講義のフォルダ) にあり，ここには各講義の `make publish` が `static/<公開 ID>/` に写したものと，
Hugo の設定・手で書く頁 (`content/`) だけを置く．頁は Hugo (テーマ oxq-pages．ox-quarto/hugo/themes) で `docs/` に組む．
取り決めは `PUBLISHING.md`．
