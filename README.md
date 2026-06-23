# 人工智能算法导论笔记

南开大学数学科学学院**人工智能算法导论**课程复习笔记，使用 LaTeX 排版。

基于自己和同学上课拍摄的 PPT 转文字，采用 `elegantbook` 文档类重新排版，经本人复习时校对整理而成。

本人整理并公开此资料，希望之后修读本课程的同学可以参考进行复习，免受本人以及很多同学一样经历过的茫然与无措（修过的都懂）。

个人认为自己整理得挺详细的（除了第十章没复习所以没校对，见谅），不过难免仍有遗漏，欢迎以 Pull Request 的形式补充。

> **时效性说明**：考虑到课程性质，大部分核心内容应该不会有太大变化，但后续可能有增改，请读者留意。如有志之士可拉 PR 更新本项目。

---

## 项目结构

```
├── main.tex                  # 主文档入口
├── elegantbook.cls           # elegantbook 文档类（需自行下载）
├── compile.sh                # 一键编译脚本
├── README.md                 # 本文件
├── 考点2026.md               # 2026年期末考试考点整理
│
├── chapters/                 # 各章节源文件
│   ├── preface.tex           # 前言
│   ├── chapter1.tex          # 第1章
│   ├── chapter2.tex          # 第2章
│   ├── chapter3.tex          # 第3章
│   ├── chapter4.tex          # 第4章
│   ├── chapter5.tex          # 第5章
│   ├── chapter6.tex          # 第6章
│   ├── chapter7.tex          # 第7章
│   ├── chapter8.tex          # 第8章
│   ├── chapter9.tex          # 第9章
│   └── chapter10.tex         # 第10章（未完整）
│
├── preamble/                 # 导言区配置
│   ├── packages.tex          # 宏包导入
│   ├── commands.tex          # 自定义命令
│   └── settings.tex          # 排版设置
│
├── figures/                  # 图片资源目录
│
└── references/               # 参考文献
    ├── refs.bib              # BibTeX 文献数据库
    └── refstyle.bst          # 参考文献样式
```

### 目录说明

| 目录/文件 | 说明 |
|-----------|------|
| `main.tex` | 文档主入口，引入文档类、各导言区配置，并通过 `\include{}` 组织各章节 |
| `chapters/` | 每个 `.tex` 文件对应一章内容，方便独立编辑和维护 |
| `preamble/` | 将导言区拆分为三个文件：宏包 (`packages.tex`)、自定义命令 (`commands.tex`)、排版样式 (`settings.tex`) |
| `figures/` | 存放所有图片素材，已在 `main.tex` 中通过 `\graphicspath` 设定搜索路径 |
| `references/` | 参考文献 BibTeX 数据库及样式文件 |

---

## 编译说明

### 前置依赖

确保已安装完整的 LaTeX 发行版（推荐 **TeX Live**），本模板编译需要以下工具链：

- `xelatex` — 主编译器（支持中文）
- `biber` — 参考文献编译（推荐）或 `bibtex`
- `elegantbook` 文档类（如未安装，可从 [ElegantBook](https://github.com/ElegantLaTeX/ElegantBook) 获取）

### 使用编译脚本（推荐）

项目提供了 `compile.sh` 一键编译脚本，自动完成完整的编译流程：

```bash
# 在项目根目录下执行
bash compile.sh
```

脚本会依次执行：

1. **清理** — 删除上次编译产生的中间文件（`.aux`、`.log`、`.toc` 等）
2. **第 1 次 xelatex** — 生成 `.aux` 辅助文件
3. **biber** — 编译参考文献（如失败则自动降级为 `bibtex`）
4. **第 2 次 xelatex** — 解析引用和目录
5. **第 3 次 xelatex** — 最终定稿，确保所有交叉引用正确

编译成功后，生成的 PDF 文件为 `main.pdf`。

> 如需编译后自动打开 PDF，可取消脚本末尾的注释。

### 手动编译

如果希望手动分步编译（便于定位错误），可依次运行：

```bash
xelatex -interaction=nonstopmode -shell-escape main.tex
biber main                     # 或 bibtex main
xelatex -interaction=nonstopmode -shell-escape main.tex
xelatex -interaction=nonstopmode -shell-escape main.tex
```

### 调试技巧

- **选择性编译**：在 `main.tex` 中取消 `\includeonly` 行的注释，可只编译指定章节以加快调试速度。
- **查看中间文件**：如果编译失败，检查 `.log` 文件定位错误信息。
- **纯文本输出**：`-interaction=nonstopmode` 让编译过程不因错误而暂停，便于批量排查。

---

## 相关资源

- [考点整理](./考点2026.md) — 2026 年期末考试重点梳理
- [ElegantBook 文档类](https://github.com/ElegantLaTeX/ElegantBook) — 本项目使用的 LaTeX 模板

---

## 致谢

- 感谢分享拍摄的 PPT 的所有同学
- 感谢 DeepSeek
- 感谢自己