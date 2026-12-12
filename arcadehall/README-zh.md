# 街机厅（基于 RetroBat）Windows 使用指南

街机厅 = 官方 RetroBat + 我们的定制包。定制包会：

- 把界面改成**中文**
- 开机**直接进入街机游戏列表**（FinalBurn Neo）
- 默认用 **FinalBurn Neo** 运行街机和 Neo Geo 游戏
- 给拳皇94～2003、合金弹头、街霸2、恐龙快打、三国志2 等 49 款经典游戏显示**中文名**（完整列表见 `zh_names.csv`）

> ⚠️ 本平台**不含、也不下载任何游戏 ROM 或 BIOS**。拳皇97 等游戏有版权，RetroBat 的许可证也禁止附带。请使用你自己合法拥有的游戏备份。

---

## 第一步：安装 RetroBat

1. 打开 RetroBat 官网 <https://www.retrobat.org/>，下载最新版安装包（Download）。
2. 运行安装包，安装到 **`C:\RetroBat`**（路径里不要有中文和空格）。
3. 第一次打开如果提示缺少运行库，安装官网说明里的 Visual C++ 运行库和 DirectX 即可。
4. 先打开一次 RetroBat，看到主界面后退出（让它生成配置文件）。

## 第二步：安装街机厅定制包

1. 下载本仓库的 `arcadehall` 文件夹（里面有 `install.bat`、`apply-arcadehall.ps1`、`zh_names.csv`、本说明）。
2. **关闭 RetroBat**。
3. 双击 `install.bat`。它会自动找到 `C:\RetroBat`（找不到会让你输入路径），然后：
   - 修改设置为中文 + 默认进入街机列表
   - 写入游戏中文名
   - 建好 `C:\RetroBat\roms\fbneo` 文件夹
   - 原来的设置文件会备份成 `.bak-日期` 文件，可随时还原
4. 看到 `Done.` 就完成了。

> RetroBat 升级后如果中文名不见了，再运行一次 `install.bat` 即可。

## 第三步：放入游戏（以拳皇97为例）

把下面两个文件放进 **`C:\RetroBat\roms\fbneo\`**，**不要解压**：

| 文件 | 说明 |
|---|---|
| `kof97.zip` | 拳皇97 游戏本体 |
| `neogeo.zip` | Neo Geo BIOS，**所有 Neo Geo 游戏都需要**（拳皇、合金弹头、侍魂…） |

其他游戏同理，文件名就是游戏代号：`kof98.zip`、`mslug3.zip`、`sf2ce.zip`、`dino.zip`、`wof.zip`……（代号见 `zh_names.csv` 第一列）

注意：ROM 版本要和 FinalBurn Neo 匹配。如果启动时提示缺少文件，通常是 ROM 版本太旧或缺 `neogeo.zip`。

## 第四步：刷新列表并开始玩

1. 打开 RetroBat，会直接进入 **FinalBurn Neo** 游戏列表，能看到"拳皇97"。
2. 如果没看到新放的游戏：按 `Start`（键盘 `Enter`）打开主菜单，找到 **更新游戏列表**（UPDATE GAMELISTS），或者直接重启 RetroBat。
3. 选中游戏，按 `A`（键盘 `Enter`）开始。

### 封面和视频（可选）

主菜单 → **刮削器**，把语言设为中文，选择 FinalBurn Neo 系统开始刮削，就会自动下载封面、简介。
（刮削可能把游戏名换成刮削网站的名字；想保留中文名可在刮削器里取消"名称"一项。）

## 手柄和键盘

- **手柄**：插上 Xbox / XInput 手柄就能用，RetroBat 会自动识别。其他手柄第一次会提示你按键配置，跟着提示按一遍即可。也可以在主菜单 → **手柄设置** 里重新配置。
- **键盘**（RetroArch 默认）：方向键移动，`Enter` 开始，`右Shift` 投币，`Z`/`X`/`A`/`S` 为攻击键。

游戏中常用热键（`Hotkey` 默认是手柄的 `Select`/`Back` 键）：

| 操作 | 手柄 | 键盘 |
|---|---|---|
| 投币 | Select | 右 Shift |
| 退出游戏回列表 | Hotkey + Start | Esc（按两次） |
| 快速存档 | Hotkey + Y | F2 |
| 快速读档 | Hotkey + X | F4 |
| 打开模拟器菜单 | Hotkey + B | F1 |

（具体以 RetroBat 主菜单 → 手柄设置/热键说明为准。）

## 常见问题

- **游戏不显示**：确认 zip 放在 `roms\fbneo` 里且没有解压，然后在主菜单里"更新游戏列表"或重启 RetroBat。
- **启动后黑屏或提示缺文件**：缺 `neogeo.zip`，或 ROM 版本与 FinalBurn Neo 不匹配。
- **界面不是中文**：主菜单 → 系统设置 → 语言，选"简体中文"；或关闭 RetroBat 后重新运行 `install.bat`。
- **想恢复原样**：把 `es_settings.cfg.bak-日期` 和 `arcaderoms.xml.bak-日期` 改回原名即可。

## 许可证

RetroBat 代码为 LGPLv3，项目整体为 CC BY-NC-SA 4.0：**仅限非商业使用**，不得出售，不得附带有版权的游戏内容。本定制包遵循同样的条款。
