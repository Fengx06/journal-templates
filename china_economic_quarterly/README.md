# 经济学（季刊）LaTeX 模板

这个目录是根据 `reference/` 中两篇《经济学（季刊）》PDF 的视觉格式整理的非官方模板。

## 文件

- `ceq.cls`：经济学（季刊）视觉风格类文件。
- `main.tex`：示例主文件，可直接用 XeLaTeX 编译。
- `references.bib`：参考文献占位文件。

## 编译

```powershell
xelatex main.tex
```

默认不显示刊物页眉；需要页眉时使用：

```latex
\documentclass[showhead]{ceq}
```

页眉日期默认使用编译当天所在月份，也可以传一个 `YYYY-MM` 参数同时生成中英文：

```latex
\ceqsetissuedate{2025-09}
```

卷期默认随日期生成：卷号为年份减 2000，期号为月份除以 2 后向上取整。需要手动指定时：

```latex
\ceqsetissue{25}{5}
```

题名、作者、摘要、关键词、DOI、作者简介默认都为空；不写或注释掉对应的 `\renewcommand` 就不会显示。

如需参考文献，运行：

```powershell
xelatex main.tex
biber main
xelatex main.tex
xelatex main.tex
```

正文引用使用兼容 `natbib` 的作者年份命令：

```latex
\citet{key}      % Black（1948）
\citep{key}      % （Black, 1948）
\citep[66]{key}  % （Black, 1948, p. 66）
\cite{key}
```

## 版式依据

- 页面尺寸约为 `527.216pt x 739.814pt`。
- 正文字号约 `9.7pt`，脚注约 `7.3pt`，标题约 `17.4pt`。
- 中文主体接近仿宋，作者和一级标题接近楷体，摘要、关键词、DOI 标签用黑体。

这是复刻排版风格的投稿稿模板，不是期刊官方模板。
