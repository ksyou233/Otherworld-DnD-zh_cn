# Otherworld [Dungeons & Dragons] 全量汉化补丁

> Minecraft **1.20.1 Forge** 整合包《Otherworld [Dungeons & Dragons]》简体中文汉化补丁
> 当前版本：**v1.0**（2026-12-12）

这是一个覆盖式汉化补丁，目标是把整合包中可汉化的内容全部中文化：**模组词条、FTB 任务书、Patchouli 手册、主菜单文案**。

## 内容规模

| 内容 | 规模 |
|---|---|
| 模组词条 `assets/<modid>/lang/zh_cn.json` | **255 个模组 / 59,858 条** |
| FTB 任务书（章节组/章节/任务/奖励） | **18 个 SNBT 文件** |
| Patchouli 手册（神化·屠宰·钢铁法术·MineCells·Better End） | **259 页 / 888 个字段** |
| FancyMenu 主菜单与界面文案 | 4 个布局文件 |
| 实机验证 | Java 21 启动通过，主菜单/起源选择/世界内 HUD 均显示中文 |

## 安装

### 方式一：下载 Release（推荐）
1. 到 [Releases](../../releases) 下载最新的 `Otherworld-汉化补丁.zip`；
2. 解压后双击 `安装汉化.bat`（自动备份 + 复制资源包 + 覆盖任务书/菜单 + 设置语言）；
3. 启动游戏。

### 方式二：克隆仓库
```bash
git clone https://github.com/ksyou233/Otherworld-DnD-zh_cn.git
```
然后双击仓库根目录的 `安装汉化.bat`。

### 手动安装
1. 把 `resourcepacks/Otherworld-汉化补丁` 放入实例的 `resourcepacks`，并在「选项 → 资源包」中移到**最右侧**；
2. 把 `config-patch/config` 覆盖到实例 `config`（先备份）；
3. 「选项 → 语言」选择「简体中文（中国大陆）」。

## 仓库结构

```
resourcepacks/Otherworld-汉化补丁/   # 资源包本体（pack.mcmeta + assets/<modid>/lang/zh_cn.json + patchouli_books/.../zh_cn/）
config-patch/config/ftbquests/     # FTB 任务书汉化（仅文本字段，结构/ID 未变）
config-patch/config/fancymenu/     # 主菜单按钮文案汉化
安装汉化.bat / 安装汉化.ps1          # 一键安装脚本（带备份）
质量报告.md                         # 翻译流程、自动校验数据、审校修复记录
验收截图/                           # 实机验证截图
```

## 译文来源与署名

- **CFPA 汉化资源包**（<https://cfpa.site/>，CC BY-NC-SA 4.0）：基础译名来源，约 13,978 条；
- **模组自带 zh_cn**：保留原作者译文并统一术语，约 36,529 条；
- **本项目补译与审校**：8,742 条，并对 9,129 条缺失、2,875 条冲突/格式符/疑似未翻译条目逐条处理；由独立审校代理抽检 100 条问题并全部修复。

## 质量自检

- `zh_cn.json` 合法 255/255；键集缺失 **0**；占位符/颜色码不一致 **0**；英文句子残留 **0**；
- Patchouli 页面合法 259/259；FTB 任务书结构漂移 **0**；
- 64 条纯英文条目均为坐标格式、按键组合、音乐作者名等应保留内容。

## 已知局限

- Otherworld Origins 的 `Race / Subrace / Class / Subclass` 界面标题是模组代码内硬编码，资源包无法覆盖；
- 少数模组把进度名直接写在数据文件里（如 `Behold the Creator`），同样无法通过语言文件汉化。

## 许可

本项目基于 CFPA 汉化资源包（**CC BY-NC-SA 4.0**）创作，整体同样以 [CC BY-NC-SA 4.0](LICENSE) 发布：署名、非商业性使用、相同方式共享。转载/二次修改请保留上述署名与许可。

## 致谢

- [CFPA 模组翻译团队](https://cfpa.site/) 及其贡献者；
- 各模组原作者与自带中文译文的译者；
- 《Otherworld [Dungeons & Dragons]》整合包作者。
