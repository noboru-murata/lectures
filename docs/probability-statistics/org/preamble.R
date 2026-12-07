#' 講義資料の図を描く R の共通の準備 (ox-quarto 版．R のブロックのある回の org の Preamble で読む)
#' 出力形式に応じた作図デバイス
if (knitr::is_latex_output()) knitr::opts_chunk$set(dev = "cairo_pdf")

#' 日本語表示の設定 (図の中では par(family = jp_font) で使う)
jp_font <- if (Sys.info()["sysname"] == "Darwin") {
               if (knitr::is_latex_output()) {
                   "Hiragino Maru Gothic ProN"   # cairo は fontconfig 経由なのでファミリ名
               } else {
                   "HiraMaruProN-W4"             # quartz/AGG は PostScript 名
               }
           } else {
               NULL
           }
