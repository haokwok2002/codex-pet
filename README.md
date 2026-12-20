# Codex Pets

写代码的时候，我想让喜欢的角色也在桌面上陪着我，于是给 Codex Desktop 做了这几只 Q 版桌宠。

这些桌宠都是我出于个人兴趣制作的，纯属自娱自乐，免费分享，不以营利为目的。喜欢哪一只，就带回自己的桌面吧。

## 角色预览

| [毛利兰 · 水彩版](pets/ran-watercolor/) | [毛利兰 · 清晰 Q 版](pets/ran-mouri-chibi/) | [红猪](pets/porco-rosso-chibi/) | [宫水三叶](pets/mitsuha-miyamizu-chibi/) |
| :---: | :---: | :---: | :---: |
| <img src="pets/ran-watercolor/preview.gif" width="144" alt="小兰 · 水彩版"> | <img src="pets/ran-mouri-chibi/preview.gif" width="144" alt="小兰 · 清晰Q版"> | <img src="pets/porco-rosso-chibi/preview.gif" width="144" alt="红猪 · 飞行员Q版"> | <img src="pets/mitsuha-miyamizu-chibi/preview.gif" width="144" alt="三叶 · 紧凑Q版"> |
| `ran-watercolor` | `ran-mouri-chibi` | `porco-rosso-chibi` | `mitsuha-miyamizu-chibi` |

水彩版小兰会直立眨眼、歪头挥手、侧坐等你回复，工作时还会拿出小本子。两个版本的小兰可以同时安装。

## 安装

### 让 AI 帮你安装

把下面这段话发给能操作本机终端的 AI 助手即可。

```text
请帮我安装这个仓库里的 Codex Desktop 桌宠：https://github.com/haokwok2002/codex-pet
如果我没有指定角色，请先列出仓库里可选的角色，等我选好再安装。
请根据我的操作系统，按 README 运行对应的安装脚本，只安装我选中的角色。
安装后请核对配置文件和精灵图，告诉我安装结果、安装位置和启用方法。
```

### 手动安装

[下载 ZIP](https://github.com/haokwok2002/codex-pet/archive/refs/heads/main.zip) 并解压，在仓库根目录打开终端，按系统选择下方命令。

以下命令以水彩版小兰为例。安装其他角色时，把命令末尾的 `ran-watercolor` 换成对应预览下方的英文标识。重复安装会覆盖该角色的配置和精灵图。

**Windows PowerShell**

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 ran-watercolor
```

**macOS / Linux**

```bash
bash install.sh ran-watercolor
```

安装完成后，完全退出并重新打开 Codex Desktop，在宠物列表中启用你选的角色。

## 创作与使用说明

这些桌宠是我根据喜欢的角色制作的非官方同人作品。原作角色的名称、形象及相关权利归各自的权利人所有。

欢迎把桌宠装到自己的电脑上，也欢迎用这些素材学习、展示或进行非商业二次创作。请保留来源说明，分享时可以直接附上[仓库链接](https://github.com/haokwok2002/codex-pet)。

请勿单独出售桌宠素材或将其用于商业宣传。安装脚本和文档采用 [MIT 许可](LICENSE)。
