# 优化理论讲义

这是一个使用 LaTeX 编写的优化理论课程讲义项目，适用于南开大学的运筹与优化（统院）及最优化方法（数院）课程，采用 `elegantbook`文档类进行排版，具有清晰的结构和优雅的排版效果。

## 项目结构

```
opt-lecture-notes/
├── elegantbook.cls              # 优雅书籍文档类
├── main.tex                     # 主文档入口文件
├── chapters/                    # 章节内容
│   ├── chapter1.tex            # 第1章
│   ├── chapter2.tex            # 第2章
│   ├── chapter3.tex            # 第3章
│   └── appendix.tex            # 附录
├── preamble/                    # 导言区配置
│   ├── packages.tex            # 宏包加载
│   ├── commands.tex            # 自定义命令
│   └── settings.tex            # 文档设置
├── figures/                    # 图片资源
│   ├── logo.pdf               # 项目Logo
│   └── diagram1.pdf           # 图表示例
├── references/                 # 参考文献
│   ├── refs.bib               # BibTeX 参考文献数据库
│   └── refstyle.bst           # 参考文献样式文件
├── .gitignore                 # Git忽略规则
├── README.md                  # 项目说明文档
└── compile.sh                 # 一键编译脚本
```

## 编译方法

### 使用编译脚本（推荐）

```
# 给予执行权限
chmod +x compile.sh

# 运行编译脚本
./compile.sh
```

### 手动编译

如果需要手动编译，可以按照以下步骤：

```
# 1. 编译 LaTeX
pdflatex main.tex

# 2. 编译参考文献
bibtex main

# 3. 再次编译 LaTeX（2次）
pdflatex main.tex
pdflatex main.tex
```

或者使用 `latexmk`工具（如果已安装）：

```
latexmk -pdf main.tex
```

## 系统要求

- **必需**：
    
    - LaTeX 发行版（推荐：TeX Live 2022+ 或 MiKTeX）
        
    - `elegantbook`文档类（已包含在项目中）
        
    
- **推荐**：
    
    - 支持编译脚本的 Shell 环境
        
    - Git（用于版本管理）
        
    

## 依赖说明

本项目使用 `elegantbook`文档类，该文档类依赖于以下 LaTeX 宏包：

- `ctex`（中文支持）
    
- `amsmath`, `amssymb`（数学公式）
    
- `graphicx`（图片插入）
    
- `geometry`（页面设置）
    
- 以及其他相关宏包
    

## 使用说明

1. **编写新章节**：
    
    在 `chapters/`目录下创建新的 `.tex`文件，然后在 `main.tex`中添加相应的 `\include`命令。
    
2. **添加图片**：
    
    将图片文件（推荐 PDF 或 PNG 格式）放置在 `figures/`目录中，在文档中使用 `\includegraphics`命令插入。
    
3. **管理参考文献**：
    
    - 在 `references/refs.bib`中添加新的参考文献条目
        
    - 在文档中使用 `\cite{}`引用
        
    - 运行编译脚本会自动处理参考文献
        
    
4. **自定义命令**：
    
    在 `preamble/commands.tex`中添加自定义的 LaTeX 命令。
    

## 注意事项

1. 确保使用 UTF-8 编码编辑所有 `.tex`文件
    
2. 图片文件建议使用矢量格式（如 PDF）以保证打印质量
    
3. 定期提交 Git 以保存版本历史
    
4. 如需修改文档样式，请参考 `elegantbook.cls`的文档说明
    

## 许可证



## 贡献

目前只有作者本人

## 致谢

- 感谢 `elegantbook`文档类的作者
    
- 感谢所有为此优化理论讲义做出贡献的人