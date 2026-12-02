这是因为你的 Windows PowerShell 没有安装 `ripgrep`（`rg` 命令）。

不用安装任何东西，直接使用 PowerShell 自带的 `Select-String` 即可。

### **方法一：PowerShell 搜索（推荐）**

在 OpenIDEA 项目根目录执行：

```
Get-ChildItem -Path . -Recurse -File -Include *.ts,*.tsx,*.js,*.jsx |
    Select-String -Pattern 'editor\.tabSize|tabSize'
```

如果还想搜索 Rust 文件：

```
Get-ChildItem -Path . -Recurse -File -Include *.ts,*.tsx,*.js,*.jsx,*.rs |
    Select-String -Pattern 'editor\.tabSize|tabSize'
```

### **方法二：安装 ripgrep**

如果你以后经常阅读 GitHub 项目，推荐安装：

```
winget install BurntSushi.ripgrep.MSVC
```

重新打开终端后就可以使用：

```
rg -n "editor.tabSize|tabSize" .
```

### **下一步**

把搜索结果发给我，尤其是包含以下内容的代码：

- `editor.tabSize`
- `tabSize`
- `EditorState.tabSize`
- 全局编辑器设置读取逻辑

我就可以帮你确定 `CellEditor.tsx` 中应该使用哪个 API，做到 Notebook 自动继承全局 Tab Size，而不是写死为 8。
