---
title: AI 開始替你整理筆記後，你的資料還帶得走嗎？Notion 與 Obsidian 的資料架構之戰
description: 2026 年 12 月 7 日，Notion 聯合 OpenAI、微軟、Nvidia 發表公開信〈Interoperable Context〉，幾個小時後 Obsidian 執行長 kepano 發了一封同名的信回應。兩邊都在談 AI 時代的資料自主權，對「互通」的定義卻不一樣。這篇用兩封信的原文、Notion 的官方說明，把記憶、免費額度、信任三件事攤開來看。
pubDate: 2026-12-10 17:05+08:00
tags:
  - AI
  - Notion
  - Obsidian
  - 知識管理
author: jacobmei
category: AI與科技
draft: false
featured: false
cover: ./assets/20261210-ctx-cover.jpg
coverAlt: Notion 創辦人 Ivan Zhao 與 Obsidian 執行長 kepano 的 X 貼文並列，中間寫著 VS，下方標題「Notion 與 Obsidian 的資料架構之戰」
shortCode: "ctx1210"
---

> 這篇也有影片版：[AI 開始替你整理筆記後，你的資料還帶得走嗎？｜Notion 與 Obsidian 的資料架構之戰](https://youtu.be/igs6upXgctE)

美國時間 12 月 7 日，Notion 和 OpenAI、微軟、Nvidia 一起發了一封公開信，名字叫 **Interoperable Context**，翻成中文大概是「可以互通的上下文」。

![Interoperable Context 公開信頁首，下方列出 OpenAI、Notion、Microsoft、NVIDIA 四家合作夥伴](./assets/20261210-ctx-01-notion-letter.jpg)*interoperable-context.org 公開信頁首（2026-12-07 版）*

同一天幾個小時後，Obsidian 的執行長 kepano（Steph Ango）也發了一封信，名字一模一樣，排版也很像。

![kepano 發表的同名公開信 Interoperable Context](./assets/20261210-ctx-02-kepano-letter.jpg)*kepano 12 月 7 日貼在 X 上的信*

他的第一句是：

![The idea of interoperability is in danger.](./assets/20261210-ctx-03-kepano-danger.jpg)*「互通這個概念，正處在危險之中。」danger 這個字的連結，點下去就是 Notion 那封信*

兩邊都在談 AI 時代的資料自主權，但對於「什麼才算真正的互通」，答案並不一樣。

如果你的筆記已經交給 AI 在讀、在寫，這件事其實跟你有關：哪天想換工具，你的東西帶得走嗎？

---

## 一、Notion 那封信說了什麼

先看 Notion 這邊。信裡的「上下文」，指的是 AI 幫你做事時需要知道的東西：你的習慣、你信任的資料來源、你的工作方式、你寫好的指令。

信的主張是：AI 工具會一直換，人應該可以換工具，又不必把這些東西從頭教一次。他們舉了三種例子：

- 好幾個 AI 共用的知識庫
- 可以重複使用的技能、外掛和指令
- AI 做出來的文件與成品

實作上，他們打算沿用現成的標準，像 MCP 和 AGENTS.md。MCP 可以想成 AI 接到各種工具上的插座。

Notion 創辦人 Ivan Zhao 同一天在 X 上寫：客戶的上下文屬於客戶，應該在每一個模型、每一個 AI 上都能用。

![Ivan Zhao 的 X 貼文：Customers' context belongs to customers](./assets/20261210-ctx-04-ivan-tweet.jpg)*Ivan Zhao 在 X 上宣布成立工作小組，標記了 OpenAI、Microsoft、Nvidia*

不過，信裡也寫了一段例外：對話紀錄、記憶、個人化設定這類內部狀態，使用者和平台「可以合理期待」它們保持私密，留在原本的 AI 或平台裡。

![Notion 公開信段落，標示 conversation histories, memories, personalization 與 kept private within an agent or host platform](./assets/20261210-ctx-05-notion-private.jpg)*Notion 公開信中關於例外的段落*

## 二、kepano 那封信說了什麼

kepano 的信很短。他說，資料存在別人那裡，再用 API 把兩個軟體接起來，這不算互通，只能算「被許可的存取」。

![When your data is stored by a third party, connecting two apps through an API is not interoperability. It's permissioned access.](./assets/20261210-ctx-06-kepano-permission.jpg)*kepano 信中最核心的一句*

API 是讓兩個程式互相傳話的窗口，窗口開不開、開多大，由平台決定。他接著寫：

![If moving your work requires an active account or a vendor's permission, you do not own your context.](./assets/20261210-ctx-07-kepano-account.jpg)*如果搬走你的東西，需要一個還有效的帳號，或是廠商點頭，那你就不算真的擁有它*

他要的互通，是開放的檔案格式：純文字、Markdown、JSON、CSV、SQLite。任何軟體或 AI，不用連網、不用登入、不用 API 金鑰，都能直接讀一個資料夾。

他也在 GitHub 開了一份連署，隔天就有其他筆記軟體陸續簽名。我在 12 月 10 日查看時，名單上有 59 個項目，每一項都寫著自己支援哪些開放格式。

![kepano/interoperable 的 signers.md，列出簽署的軟體與支援格式](./assets/20261210-ctx-12-signers.jpg)*github.com/kepano/interoperable 的連署名單（2026-12-10）*

## 三、兩封信放在一起看，三件事值得注意

### 1. 記憶

照 Notion 這封信，文件和技能要能帶走；AI 跟你相處久了記下來的東西，基於隱私，可以留在平台。

但根據彭博社的報導，Ivan Zhao 受訪時提到他們在乎 AI 讀寫的東西，特別點名了 skills、memories 和 plugins。記憶既被視為重要的上下文，又被列在可以不必互通的例外裡，這兩件事放在一起看，值得想一想。

### 2. 免費版的額度

Notion 免費工作區的區塊（block）有上限，依工作區人數和建立時間而不同。區塊就是頁面裡的每一段文字、每一個項目。

- 兩個人以上的免費工作區：1,000 個區塊
- 2026 年 11 月 23 日以後新開的單人免費工作區：5,000 個區塊

Notion 的說明頁寫得很清楚：透過 API 和 MCP 等連接工具寫進來的內容，也算在上限裡，就算你沒有打開 Notion。到了上限之後，刪掉舊內容或清空垃圾桶，也不會把額度退回來。

![Notion 說明頁 Understanding block usage，標示 API 與 MCP 寫入的內容也計入區塊上限](./assets/20261210-ctx-08-notion-block.jpg)*Notion Help Center：Understanding block usage*

所以 AI 幫你寫得越勤，額度就用得越快。

Notion 這邊也說明了調整的理由。共同創辦人 Akshay Kothari 寫到，今年 AI agents 寫入的頁面數量已經比年初增加 50 倍，有些工作區存了好幾 TB 的資料，平台的儲存成本也跟著大幅增加。

![Akshay Kothari 的說明：Pages written by agents are up 50x from the beginning of the year](./assets/20261210-ctx-09-kothari-50x.jpg)*Notion 關於區塊上限調整的說明頁*

這兩件事可以同時成立：平台有實際的成本壓力，而「AI 寫進來的東西也算額度」，對重度使用 AI 的免費用戶影響最直接。

### 3. 信任

Nvidia 副總 Kari Briski 對彭博社說，AI 之間的信任不會是一家公司的事，必須是共享、開放的。

目前合作名單上就是這四家。我在 12 月 10 日重新查看公開信頁面，寫出 MCP 的 Anthropic，還有 Google，都還不在名單上。

![公開信頁面的 Collaborators 區塊：OpenAI、Notion、Microsoft、NVIDIA](./assets/20261210-ctx-10-collaborators.jpg)*公開信的合作名單（2026-12-10 查看）*

## 四、kepano 說的那種資料夾，長什麼樣子

在 Obsidian 裡，整個筆記庫就是硬碟裡一個普通的資料夾，每篇筆記都是一個 `.md` 純文字檔。

![Finder 中的示範筆記庫資料夾，裡面是六個 .md 檔](./assets/20261210-ctx-14-finder.jpg)*示範用的筆記庫（內容為示範筆記，不是我的真實筆記）*

用系統內建的文字編輯器就能直接打開：

![用文字編輯器打開其中一篇 .md 筆記](./assets/20261210-ctx-13-textedit.jpg)*不需要 Obsidian，也能讀寫這些筆記*

就算刪掉 Obsidian，筆記檔案還是在硬碟裡。換一台電腦，可以把整個資料夾搬過去；換一套 AI 工具，也不必重新向原平台申請讀取權限。

很多人以為，想用 AI 整理筆記，就得把筆記交給雲端。現在透過適當的本機工具，筆電已經可以不連網、不使用 API 金鑰，在自己的電腦裡搜尋筆記的「語意」，找出不同內容之間的關聯。

![在 Obsidian 中用語意搜尋「早上總是提不起精神」，結果第一名是「睡眠與專注」](./assets/20261210-ctx-15-semantic.jpg)*搜尋「早上總是提不起精神」，排在最前面的是〈睡眠與專注〉、〈讀書筆記：原子習慣〉、〈晨間例行公事〉，三篇都沒有出現這句話裡的字*

> 揭露：影片和這張截圖裡示範的語意搜尋工具，是我自己開發的開源 Obsidian 外掛 [Vault Curate](https://github.com/notoriouslab/vault-curate)，用內建的本機模型建索引，不需要 API 金鑰。

## 五、雲端平台也有它的理由

不過，單靠一個資料夾，並不容易做到雲端協作平台提供的功能。二十個人同時修改一份文件、細分誰能看哪一頁、公司需要留下完整的稽核紀錄，這些透過雲端協作平台通常比較容易實現。

Ivan Zhao 的貼文底下，資料安全公司 Skyflow 的執行長 Anshu Sharma 也留言，想一起研究怎麼把安全和隱私的控管放進這套標準裡。

![Anshu Sharma 回覆 Ivan Zhao：Would love to partner on how to build security and privacy data controls into this Interoperable Context.](./assets/20261210-ctx-11-skyflow.jpg)*Skyflow 執行長在 Ivan Zhao 貼文下的回覆*

Notion 強調的是跨平台互通，以及平台在協作、權限和管理上的能力；kepano 強調的，則是資料本身可以獨立存在、直接讀取和搬移。兩邊關注的，是互通這件事的不同層面。

對需要多人協作、權限管理的公司來說，平台型工具可能比較方便；對重視資料自主權、希望長期保存個人知識的人來說，選擇可能就不一樣。

## 結語：一個簡單的測試

要測自己的東西帶不帶得走，或許可以這樣問自己：

**如果這個工具明天關閉了，我還能不能很容易地取用我的檔案，繼續我的工作？**

工具可以一直換，AI 也會一直進步。但無論你選擇哪一種方式，至少要知道：自己的知識，究竟掌握在誰手上？

我不是軟體業的分析師，這篇的資訊主要整理自兩封公開信、官方說明與媒體報導。你現在用哪個筆記軟體？歡迎留言聊聊。

---

### 參考資料

- Notion 等：[Interoperable Context 公開信](https://interoperable-context.org/letter)
- Ivan Zhao 在 X 的貼文：[x.com/ivanhzhao](https://x.com/ivanhzhao/status/2129992661776175355)
- kepano 在 X 的貼文與信：[x.com/kepano](https://x.com/kepano/status/2130033730664452365)、[interoperable.md](https://interoperable.md)
- kepano 的連署：[github.com/kepano/interoperable](https://github.com/kepano/interoperable)
- Notion Help Center：[Understanding block usage](https://www.notion.com/help/understanding-block-usage)
- Notion 開發者文件：[Workspace block limits](https://developers.notion.com/reference/workspace-block-limits)
- Akshay Kothari：[Block limits 說明](https://notion.notion.site/block-limits)
- 彭博社報導的轉述：[The Next Web](https://thenextweb.com/news/ai-agent-data-consortium-nvidia-openai-microsoft-notion-bloomberg)
- Anshu Sharma 的回覆：[x.com/anshublog](https://x.com/anshublog/status/2130016460080914912)
