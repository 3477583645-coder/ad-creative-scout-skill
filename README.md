# Ad Creative Scout Skill — 海外广告投放素材情报与即用素材包 Skill

一套专精 **海外效果广告投放（Media Buying）** 的跨平台 AI Skill，原生支持 **Antigravity** 和 **ChatGPT（Custom GPT / Project）**。

帮助投放与素材团队覆盖三大结算线与九大主力品类：
- **CPA（按付费/试用成交）**：`antivirus`、`adblock`、`drive`、`vpn`
- **CPL（按表单线索）**：`auto insurance`、`home services`（换窗、屋顶、太阳能、家装等）
- **CPI（按应用安装）**：`tools`、`utility`、`games`

---

## 这个 Skill 能直接干什么？

1. **广告库抓取规划（Scout）**：按品类和国家输出 Google Ads Transparency Center、Meta Ad Library、TikTok Creative Center、Bing/EU 透明库及 Native/Spy 的精准搜索词、头部竞品一键直达监控链接与采集字段。
2. **5 维爆款科学打分（Score）**：按「留存时长 35 + 放量复制密度 25 + 跨平台与落地页存活 15 + 二创改编友好度 15 + 合规安全度 10」打分，输出 S/A/B/C 分级，踢掉假爆款和高危违规素材。
3. **周期换血与网站增量更新（Refresh / Diff）**：比对新一期与旧一期素材，自动标记 `📈 新晋放量 (SCALING)`、`🔥 常青爆款 (EVERGREEN)`、`🆕 观察中 (WATCH)`、`💀 已停投 (DROPPED)`，直接输出可写入现有网站的标准 JSON 更新包。
4. **爆款拆解与二创延伸（Deconstruct & Extend）**：输出可直接落地的剪辑二创改法、多尺寸适配与 3 个新 A/B 测试角度，按统一 `Creative_ID` 规范编号。
5. **即用素材包产出（Ready-to-Test Asset Pack）**：接到新 Offer 后，一键产出原创无字静态/原生广告图（1:1 / 16:9）、Google/Bing/Meta/Native 合规文案包、15 秒混剪执行单（1 主体 × 3 开头）与竞品监控表。

---

## 目录结构

```text
ad-creative-scout-skill/
├── README.md                                        # 本说明文档
├── install.sh                                       # Mac/Linux 一键安装到 Antigravity 全局技能目录
└── skills/
    └── ad-creative-scout/
        ├── SKILL.md                                 # Antigravity 主技能指令
        ├── references/
        │   ├── verticals-and-compliance.md          # CPA/CPL/CPI 9大品类投放形态、广告库清单与合规红线
        │   ├── scoring-and-diff.md                  # 5维打分细则、换血Diff规则、网站JSON与Creative_ID规范
        │   └── chatgpt-instructions.md              # ChatGPT Custom GPT / Project 2分钟配置包
        └── examples/
            └── us-roofing-cpl-example.md            # 美国屋顶维修 CPL 完整实战输出样例
```

---

## 快速安装与使用

### 方式一：在 Antigravity 中安装（推荐，10 秒搞定）

在终端克隆本仓库后运行一键安装脚本：

```bash
git clone https://github.com/3477583645-coder/ad-creative-scout-skill.git
cd ad-creative-scout-skill
chmod +x install.sh && ./install.sh
```

安装完成后，打开任意新的 Antigravity 对话即可自动触发，无需每次重复粘贴提示词。

*(手动安装方式：直接将 `skills/ad-creative-scout` 整个文件夹复制到 `~/.gemini/config/skills/` 目录下即可。)*

### 方式二：在 ChatGPT 中安装（Custom GPT / ChatGPT Project）

1. 打开 `skills/ad-creative-scout/references/chatgpt-instructions.md`；
2. 在 ChatGPT 中新建一个 **Custom GPT** 或 **Project（项目）**；
3. 将 `chatgpt-instructions.md` 中的系统提示词复制粘贴进 **Instructions**；
4. 将 `verticals-and-compliance.md` 和 `scoring-and-diff.md` 两个文件上传至 **Knowledge / 项目文件**；
5. 开启 **Web Browsing**、**Image Generation** 与 **Code Interpreter** 即可开箱使用。

---

## 日常高频调用示例

- **接到新 Offer 要即用素材：**
  > “我刚接到一个美国 `home services`（屋顶翻修）的 CPL Offer，帮我出一套即用素材包：2 张静态/原生图、Google/Meta/Native 文案、15 秒混剪分镜，加上头部竞品广告库直达链接。”
- **批量判断素材好不好用：**
  > “这是我今天从 Meta Ad Library 和 Google 抓到的 20 条 `auto insurance` 素材表格，按 5 维标准打分，挑出最值得测试的 S/A 级素材。”
- **每周换血并生成网站更新 JSON：**
  > “对比上周旧表和今天新抓的 `antivirus` 素材表，标出新晋放量、常青爆款和已停投的，输出更新网站的 JSON。”
- **单条爆款拆解与二创延伸：**
  > “拆解这条 S 级 `vpn` 素材，按 `Creative_ID` 给出快速剪辑二创方案、3 个新标题/前3秒测试变体，并做合规检查。”
