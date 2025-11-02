# Markdown to DOCX Conversion Guide
## 将Markdown文件转换为带目录的Word文档指南

---

## 方法一：使用Pandoc（推荐 - 最专业）

### 1. 安装Pandoc

**Windows:**
```powershell
# 使用 winget
winget install --id JohnMacFarlane.Pandoc

# 或者下载安装包
# 访问 https://pandoc.org/installing.html
```

### 2. 转换命令

在项目文件夹中运行以下命令：

```powershell
# 中文版文档
pandoc Executive_Summary.md -o Executive_Summary.docx --toc --toc-depth=3
pandoc Investment_Proposal.md -o Investment_Proposal.docx --toc --toc-depth=3
pandoc Internal_Project_Brief.md -o Internal_Project_Brief.docx --toc --toc-depth=3
pandoc Government_Proposal.md -o Government_Proposal.docx --toc --toc-depth=3

# 英文版文档
pandoc Executive_Summary_EN.md -o Executive_Summary_EN.docx --toc --toc-depth=3
pandoc Investment_Proposal_EN.md -o Investment_Proposal_EN.docx --toc --toc-depth=3
pandoc Internal_Project_Brief_EN.md -o Internal_Project_Brief_EN.docx --toc --toc-depth=3
pandoc Government_Proposal_EN.md -o Government_Proposal_EN.docx --toc --toc-depth=3
```

**参数说明：**
- `--toc`: 自动生成目录（Table of Contents）
- `--toc-depth=3`: 目录深度为3级（# ## ###）
- `-o`: 输出文件名

### 3. 高级选项（更专业的格式）

```powershell
pandoc Executive_Summary.md -o Executive_Summary.docx \
  --toc \
  --toc-depth=3 \
  --number-sections \
  --highlight-style=tango \
  --reference-doc=template.docx
```

**高级参数：**
- `--number-sections`: 章节自动编号
- `--highlight-style=tango`: 代码高亮样式
- `--reference-doc=template.docx`: 使用自定义模板

---

## 方法二：使用PowerShell批量转换脚本

我已经为您准备好了批量转换脚本，请看下一个文件。

---

## 方法三：使用VS Code插件

### 1. 安装插件

在VS Code中搜索并安装：
- **Markdown PDF** (by yzane)
- 或 **Markdown to Word** 插件

### 2. 转换步骤

1. 打开任意 `.md` 文件
2. 按 `Ctrl+Shift+P` 打开命令面板
3. 输入 "Markdown PDF: Export (docx)"
4. 选择保存位置

---

## 方法四：使用Microsoft Word直接打开

### 1. 打开Word

1. 打开 Microsoft Word
2. 点击 文件 → 打开
3. 选择文件类型为 "所有文件 (*.*)"
4. 选择 `.md` 文件并打开

### 2. 插入目录

1. Word会自动识别Markdown标题
2. 点击 引用 → 目录
3. 选择自动目录样式

### 3. 调整格式

- 标题格式：选中标题 → 开始 → 样式 → 选择对应级别
- 字体：建议中文用"微软雅黑"，英文用"Calibri"
- 行距：1.5倍或固定值20磅

---

## 方法五：在线转换工具

### 推荐工具：

1. **CloudConvert** (https://cloudconvert.com/md-to-docx)
   - 免费，支持批量
   - 上传文件 → 选择转换为docx → 下载

2. **Pandoc Online** (https://pandoc.org/try/)
   - 在线版Pandoc
   - 粘贴内容 → 选择docx → 转换

---

## 转换后的优化建议

### 1. 封面设计

为每份文档添加专业封面：
- 项目名称
- 文档类型
- 日期
- 公司Logo（如有）
- 密级标识

### 2. 页眉页脚

- 页眉：文档标题
- 页脚：页码、日期、密级

### 3. 格式调整

| 元素 | 中文建议 | 英文建议 |
|------|---------|---------|
| 正文字体 | 宋体 或 微软雅黑 12号 | Calibri 或 Arial 11pt |
| 标题字体 | 黑体 或 微软雅黑 加粗 | Calibri Bold |
| 行距 | 1.5倍 | 1.15倍 |
| 段前段后 | 0.5行 | 6pt |
| 表格 | 使用"表格样式-中等深浅" | Table Grid Light |

### 4. 目录更新

在Word中：
1. 点击目录区域
2. 点击"更新目录"
3. 选择"更新整个目录"

---

## 质量检查清单

转换完成后，请检查：

- [ ] 目录是否正确生成
- [ ] 所有标题层级是否正确
- [ ] 表格格式是否完整
- [ ] 数字和百分比是否正确显示
- [ ] 中英文标点符号是否混乱
- [ ] 页码是否正确
- [ ] 图表（如有）是否清晰
- [ ] 特殊符号（如✓、→）是否显示正常

---

## 常见问题解决

### Q1: 中文乱码怎么办？

**解决方法：**
```powershell
# 使用UTF-8编码
pandoc input.md -o output.docx --from markdown+east_asian_line_breaks
```

### Q2: 表格格式不对？

**解决方法：**
在Word中手动调整：
1. 选中表格
2. 表格工具 → 设计 → 选择样式
3. 表格工具 → 布局 → 自动调整 → 根据内容自动调整

### Q3: 目录链接无法跳转？

**解决方法：**
- Pandoc生成的目录自动包含链接
- 如果失效，在Word中重新生成目录

### Q4: 想使用公司模板？

**解决方法：**
```powershell
# 先创建模板文档 template.docx（设置好字体、页面等）
pandoc input.md -o output.docx --reference-doc=template.docx --toc
```

---

## 推荐工作流程

**最佳实践：**

1. **第一步：批量转换**
   - 使用提供的PowerShell脚本一键转换所有文件

2. **第二步：格式优化**
   - 在Word中批量应用样式
   - 统一字体、行距、边距

3. **第三步：添加封面**
   - 为每份文档添加专业封面
   - 包含项目信息和密级

4. **第四步：质量检查**
   - 逐页检查格式
   - 确认数据准确性
   - 检查排版美观度

5. **第五步：导出PDF（可选）**
   - 文件 → 另存为 → PDF
   - 用于打印和电子分发

---

## 文件命名建议

转换后的文件命名：

**中文版：**
- `01-投资执行摘要-中俄欧亚复合材料项目.docx`
- `02-投资人项目介绍书-中俄欧亚复合材料项目.docx`
- `03-内部详细说明-中俄欧亚复合材料项目.docx`
- `04-政府项目建议书-中俄欧亚复合材料项目.docx`

**英文版：**
- `01-Executive-Summary-China-Russia-Composite-Materials-Project.docx`
- `02-Investment-Proposal-China-Russia-Composite-Materials-Project.docx`
- `03-Internal-Project-Brief-China-Russia-Composite-Materials-Project.docx`
- `04-Government-Proposal-China-Russia-Composite-Materials-Project.docx`

---

## 需要帮助？

如果转换过程中遇到问题：
1. 确保Markdown文件编码为UTF-8
2. 检查Pandoc是否正确安装（运行 `pandoc --version`）
3. 确认文件路径没有中文空格
4. 使用PowerShell管理员权限运行脚本

祝转换顺利！

