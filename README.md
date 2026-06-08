# 中文八字命理与紫微斗数 Skill

面向 Claude Code、Codex、opencode、Hermes、OpenClaw 等 Agent 的中文命理 Skill。

它把八字十五步分析、四家方法对照、紫微斗数交叉验证、命理伦理边界和 HTML 深度报告整理成一个可安装的 `SKILL.md` 指令包。默认仓库保持轻量，不捆绑大体积古籍全文和私有知识库；如果你另外放入 `books/`、`cases/` 或知识图谱资料包，Skill 会按深度报告模式强制检索使用。

## 能做什么

- 排四柱八字，分析日主、月令、格局、调候、用神
- 分析大运、流年、流月
- 用徐乐吾、梁湘润、袁树珊、韦千里四家方法做交叉判断
- 做紫微斗数基础分析，并与八字结论互相验证
- 辅助查阅随包方法论笔记和可选古籍资料
- 生成 15 章付费级深度报告
- 生成单文件 HTML 命理报告，适合浏览器查看和打印

## 安装

### macOS / Linux

```bash
git clone https://github.com/pengyunzhaoisme1207-bit/bazi-ziwei-mingli-cn.git
cd bazi-ziwei-mingli-cn
bash setup.sh
```

### Windows

```cmd
git clone https://github.com/pengyunzhaoisme1207-bit/bazi-ziwei-mingli-cn.git
cd bazi-ziwei-mingli-cn
setup.bat
```

脚本会自动检测常见 Agent 目录并安装：

| Agent | 默认路径 |
| --- | --- |
| Claude Code | `~/.claude/skills/` |
| Codex / OpenAI Agents | `~/.agents/skills/` |
| opencode | `~/.config/opencode/skills/` |
| Hermes | `~/.hermes/skills/08-external-skills/` |
| OpenClaw | `~/.openclaw/skills/` |

也可以手动把本目录复制或链接到对应 Agent 的 skills 目录。

## 使用示例

```text
/bazi-ziwei-mingli-cn 帮我排八字：公历 1990 年 5 月 15 日上午 10 点，男，北京。
```

```text
$bazi-ziwei-mingli-cn 戊土日主生在申月，调候用神怎么取？请对照徐乐吾和梁湘润。
```

```text
/bazi-ziwei-mingli-cn 帮我看 2026 年流年和每个月的节奏，标出不确定点。
```

```text
/bazi-ziwei-mingli-cn 为这个命盘生成一份美化版 HTML 报告，保存为 bazi-report.html。
```

不同 Agent 的显式调用格式略有差异：Claude Code 通常使用 `/bazi-ziwei-mingli-cn`，Codex/OpenAI Agents 风格通常可使用 `$bazi-ziwei-mingli-cn`。不确定时直接写“使用 bazi-ziwei-mingli-cn 这个 Skill”也可以。

## 目录结构

```text
.
├── SKILL.md
├── README.md
├── ETHICS.md
├── LICENSE
├── setup.sh
├── setup.bat
├── assets/
│   └── html-report-template.html
├── agents/
│   └── openai.yaml
├── references/
│   ├── deep-report.md
│   ├── knowledge-pack.md
│   └── html-report.md
└── core/
    ├── methodology.md
    ├── epistemology.md
    ├── 工具书索引.md
    ├── 徐乐吾四书通读笔记.md
    ├── 梁湘润子平基础概要通读笔记.md
    ├── 梁湘润子平教材讲义通读笔记.md
    ├── 梁湘润神煞探原通读笔记.md
    └── 紫微斗数概要.md
```

## 可选资料包

为了便于公开发布，本仓库默认不包含：

- 大体积古籍全文
- PDF / EPUB / AZW3 文件
- LightRAG 或 Obsidian 私有知识图谱
- 任何 API key、私有配置或用户命盘数据

如果你拥有合法可分发的公共领域资料，或只在本地自用，可以在本目录下自行增加或用 symlink 挂载：

```text
books/
├── 八字/
├── 紫微/
└── cases/
```

`SKILL.md` 会在存在 `books/` 时提示 Agent 优先检索原典；不存在时会使用 `core/` 方法论笔记并说明未查原典全文。

更完整的知识包结构见 `references/knowledge-pack.md`。

## 免责声明

本 Skill 仅用于传统文化研究、自我认知和命理方法学习。它不能替代医生、律师、心理咨询师、金融顾问或任何专业人士。不要用命理做歧视、操纵、恐吓或重大决策的唯一依据。

详见 `ETHICS.md`。
