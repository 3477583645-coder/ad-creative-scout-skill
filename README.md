# Ad Creative Scout Skill v2.2 — 海外广告投放「透明全流程 + 一句话接单」情报与趋势专家

一套专精 **海外效果广告投放（Media Buying）** 的跨平台 AI Skill，原生支持 **Antigravity** 和 **ChatGPT（Custom GPT / Project）**。

**v2.2 核心升级体验：** 以后你**只需要说一句“我刚接了一个 XX 类型的 Offer”**，AI 不会只干巴巴甩答案，也不会写成枯燥教程，而是按 **5 步一体化结构**——每一步先清晰交代**“我在干什么、有什么意义、当前真实能做到什么程度、对你有什么帮助”**，再紧跟着直接把全套实测结果端到你面前：
1. **真实广告库实时调研 + 标杆案例库**：联网抓取/结合已验证的头部在投真广告（HomeBuddy、Modernize、Erie Home、The Zebra、EverQuote、SmarterAuto、TotalAV），附带一键直达 Google / Meta 广告库链接与放量变体信号。
2. **主动挖掘「你没提到的当下爆火趋势」（Hidden-Trend Radar）**：不等你问，主动抓出当前正在起量的蓝海与新形态（如美区西语车险红利、TotalAV 假播客访谈视频、Google 展示广告零文字纯实拍、The Zebra 极简搜索框胶囊静态图、大规模动态地名插入等）。
3. **结合实时调研重分析「当下流行广告形态与新版式」**：按 **Google Ads / Meta / Bing Native / TikTok** 分平台剖析为什么火、图文/视频节奏优缺点，给出零水印高质量重建方向。
4. **反 AI 味北美地道口语 + 严格视觉质检**：内置去 AI 营销腔铁律与 4 项视觉质检关（绝不输出廉价粗糙色块卡，严防建筑屋脊变形和乱码）。
5. **5 维爆款打分 + 周期换血 Diff + 网站更新 JSON**：支持批量打分与新旧两期对比换血（📈新晋放量 / 🔥常青 / 🆕观察 / 💀已停投），并支持 Google Drive 云盘中转。

覆盖三大结算线与九大主力品类：
- **CPA（按付费/试用成交）**：`antivirus`、`adblock`、`drive`、`vpn`
- **CPL（按表单线索）**：`auto insurance`、`home services`（屋顶、换窗、太阳能、家装等）
- **CPI（按应用安装）**：`tools`、`utility`、`games`

---

## 目录结构

```text
ad-creative-scout-skill/
├── README.md                                        # 本说明文档
├── install.sh                                       # Mac/Linux 一键安装到 Antigravity 全局技能目录
└── skills/
    └── ad-creative-scout/
        ├── SKILL.md                                 # Antigravity 主技能指令（v2.0 一句话接单全套输出）
        ├── references/
        │   ├── verticals-and-compliance.md          # CPA/CPL/CPI 9大品类、4大平台痛点矩阵与反AI口语铁律
        │   ├── live-benchmarks-and-trends.md        # 真实在投Google Ads标杆库、当下流行形态、隐藏趋势雷达与视觉质检
        │   ├── scoring-and-diff.md                  # 5维打分细则、换血Diff规则、网站JSON与Creative_ID规范
        │   └── chatgpt-instructions.md              # ChatGPT Custom GPT / Project v2.0 同步配置包
        └── examples/
            └── us-roofing-cpl-example.md            # 美国屋顶维修 CPL 实战样例
```

---

## 快速安装与使用

### 方式一：在 Antigravity 中安装（10 秒搞定）

```bash
git clone https://github.com/3477583645-coder/ad-creative-scout-skill.git
cd ad-creative-scout-skill
chmod +x install.sh && ./install.sh
```

*(已安装老版本的同事：在仓库目录下运行 `git pull && ./install.sh` 即可一键升级到 v2.0！)*

### 方式二：在 ChatGPT 中安装（Custom GPT / ChatGPT Project）

1. 打开 `skills/ad-creative-scout/references/chatgpt-instructions.md`；
2. 在 ChatGPT 中新建一个 **Custom GPT** 或 **Project（项目）**；
3. 将 `chatgpt-instructions.md` 中的系统提示词整段复制粘贴进 **Instructions**；
4. 将 `verticals-and-compliance.md`、`live-benchmarks-and-trends.md` 和 `scoring-and-diff.md` 这 **3 个文件**上传至 **Knowledge / 项目文件**；
5. 开启 **Web Browsing（联网）**、**Image Generation（生图）** 与 **Code Interpreter** 即可开箱使用。

---

## 日常最省事用法（一句话直接触发全套输出）

- **最简用法（只报品类，全套自动吐出来）：**
  > “我刚接了一个美国 `auto insurance` 车险 Offer。”
  > “我刚接了一个欧美 `vpn` / `antivirus` Offer。”
  > “我刚接了一个 `utility` 手机清理 App 的 CPI Offer。”
- **结合云盘做换血和重建：**
  > “去 Google Drive 的 `01_Inbox` 看今天新进来的素材，按 5 维打分并和 `02_Archive` 做换血对比，输出网站 JSON 和去水印重建建议。”
