#!/bin/bash
# compile.sh - 编译 elegantbook 文档

echo "开始编译 LaTeX 文档..."
echo "======================================="

# 清理之前的编译文件
echo "1. 清理中间文件..."
find . -name "*.aux" -type f -delete
find . -name "*.bbl" -type f -delete
find . -name "*.blg" -type f -delete
find . -name "*.log" -type f -delete
find . -name "*.out" -type f -delete
find . -name "*.toc" -type f -delete
find . -name "*.lof" -type f -delete
find . -name "*.lot" -type f -delete
find . -name "*.lol" -type f -delete
find . -name "*.fdb_latexmk" -type f -delete
find . -name "*.fls" -type f -delete
find . -name "*.synctex.gz" -type f -delete
find . -name "*.bcf" -type f -delete
find . -name "*.run.xml" -type f -delete

# 编译主文档
echo "2. 首次编译 (xelatex)..."
xelatex -interaction=nonstopmode -shell-escape main.tex
if [ $? -ne 0 ]; then
    echo "首次编译失败，请检查错误"
    exit 1
fi

# 编译参考文献
echo "3. 编译参考文献 (biber)..."
biber main
if [ $? -ne 0 ]; then
    echo "biber 编译失败，尝试使用 bibtex..."
    bibtex main
fi

# 再次编译
echo "4. 第二次编译 (xelatex)..."
xelatex -interaction=nonstopmode -shell-escape main.tex

# 最终编译
echo "5. 第三次编译 (xelatex)..."
xelatex -interaction=nonstopmode -shell-escape main.tex

echo "======================================="
echo "编译完成！PDF 文件: main.pdf"

# 可选：自动打开 PDF
# if [[ "$OSTYPE" == "darwin"* ]]; then
#     open main.pdf
# elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
#     xdg-open main.pdf
# fi