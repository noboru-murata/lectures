#' 統計データ解析I 講義資料の共通の準備 (ox-quarto 版．各回の org の Preamble で読む)
#' 講義の中で読み込むパッケージ (library(tidyverse) など) は各回の org にそのまま書いてある
library(conflicted)
conflicts_prefer(
    dplyr::filter(),
    dplyr::select(),
    dplyr::lag(),
    )
library(tidyverse)

#' 出力形式に応じた作図デバイス
if (knitr::is_latex_output()) knitr::opts_chunk$set(dev = "cairo_pdf")

#' 日本語表示の設定
if (Sys.info()["sysname"] == "Darwin") {
    jp_font <- if (knitr::is_latex_output()) {
                   "Hiragino Maru Gothic ProN"   # cairo は fontconfig 経由なのでファミリ名
               } else {
                   "HiraMaruProN-W4"             # quartz/AGG は PostScript 名
               }
    theme_update(text = element_text(family = jp_font))
    update_geom_defaults("text", list(family = theme_get()$text$family))
    update_geom_defaults("label", list(family = theme_get()$text$family))
} else {
    jp_font <- NULL
}
