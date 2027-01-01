---
title: 天音閣 KTV Stage 隱私權政策
---

# 天音閣 KTV Stage 隱私權政策

最後更新：2027 年 1 月 1 日　適用：Chrome 版 0.6.0 以上、網頁版　[English summary](#english-summary)

**自己唱歌時，天音閣不會把任何資料傳給開發者。** 不用註冊帳號，也沒有分析、廣告或追蹤程式。

只有你按下「開啟手機點歌」之後，資料才會經過我們的轉送伺服器。內容先加密才送出，我們看不到歌單、暱稱和彈幕，詳見[手機點歌](#手機點歌選用)。

天音閣有 Chrome 版（擴充功能）和網頁版（`ktv.jacobmei.com/sing/`）。以下先說明 Chrome 版，網頁版不同的地方寫在[網頁版](#網頁版)。

## 存在你電腦上的資料

以下資料存在這台電腦的 Chrome 裡，不會同步：

- 聲音設定、搜尋選項和介面語言。
- 你調整過的歌曲的設定，以 YouTube 影片代碼記錄，最多 1,000 首。
- 待播清單，以及最近 100 首的播畢清單：影片代碼、歌名、頻道名稱和點歌的暱稱。待播的歌還會記下點歌手機的隨機代碼，用來認出是誰點的和計算公平輪流；歌進入播畢清單時就去掉。
- 手機點歌開啟時的房間密鑰，保留到關閉 Chrome 或關閉手機點歌；以及看過的公告編號。
- 使用觀眾評分時，最近一首歌的評分和每個暱稱的平均星數。這些只保留到關閉 Chrome，清空播畢清單時也會清掉排行。

**AI 去人聲**（預設關閉）在你的電腦上計算。影片的聲音和畫面只在記憶體裡停留幾秒，不會儲存，也不會傳給任何人；模型包含在擴充功能裡。

你可以隨時刪除待播歌曲或清空播畢清單。移除擴充功能，就會刪除全部資料。

## 傳給 YouTube 的資料

- **搜尋歌名時**，你輸入的文字會傳給 YouTube 的搜尋頁。
- **顯示歌名和縮圖時**，會向 YouTube（`www.youtube.com`、`i.ytimg.com`）查詢該影片。

搜尋和查詢歌名時不帶你的 YouTube 登入資料，但和開啟一般網頁一樣，YouTube 會看到你的 IP 位址。你在 YouTube 頁面上觀看影片，以及上述資料的處理方式，適用 [Google 隱私權政策](https://policies.google.com/privacy)。天音閣不會儲存你搜尋的內容。

## 手機點歌（選用）

手機點歌平常是關閉的。沒有開啟時，擴充功能不會連到我們的伺服器。

按下「開啟手機點歌」後，你的電腦和加入房間的手機會連到 `ktv.jacobmei.com`，由它在兩邊之間轉送訊息。這台伺服器使用 Cloudflare 的服務。

**經過加密、我們看不到的內容：**

- 傳給手機的：正在播放的影片名稱（包括你自己開啟、不是從清單播放的影片）、待播清單、播畢清單、點歌的暱稱、評分排行、聲音設定、播放音量、影片上是否正在播廣告和能不能略過，以及該手機的搜尋結果。
- 手機送出的：點歌和遙控的指令、暱稱、搜尋的歌名、氣氛、彈幕、評分的星數，以及該手機的隨機代碼。氣氛和彈幕只顯示在影片上，不會儲存。

解密的鑰匙在 QR Code 和房間連結裡，瀏覽器不會把它送到伺服器。**拿到連結的人不管在哪裡，都能看到上述內容並操作**，所以請只給參加的人。更換或關閉房間後，舊連結就會失效。

**伺服器會處理的資料：**

- 連線的 IP 位址、連線時間、訊息的大小和次數。IP 位址用來建立連線和限制過於頻繁的連線，我們不會記錄下來。Cloudflare 提供服務時也會處理這些資料，適用 [Cloudflare 隱私權政策](https://www.cloudflare.com/privacypolicy/)。
- 每個房間只儲存一段用來確認主控身分的雜湊值和刪除時間。關閉或更換房間時立刻刪除；沒有關閉時，在電腦離線 12 小時後刪除。訊息轉送後不保留。

開啟手機點歌時，擴充功能也會從 `ktv.jacobmei.com` 讀取一則公告（例如服務暫停的消息），不會附上任何關於你的資料。

點歌頁會在手機的瀏覽器裡記住暱稱、房間、搜尋選項、介面語言和一組隨機代碼（用來認出自己點的歌和評過的歌，以及計算公平輪流的次數）。清除瀏覽器的網站資料就會刪除。手機也會直接向 YouTube 取得縮圖，貼上連結時還會查詢歌名。

## 網頁版

網頁版不用安裝，也不用註冊。打開網頁時，會連到我們放在 Cloudflare 的網站和 YouTube。

- **播放**：影片用 YouTube 的嵌入播放器播放，適用 [YouTube 服務條款](https://www.youtube.com/t/terms)和 [Google 隱私權政策](https://policies.google.com/privacy)。YouTube 會看到你的 IP 位址，也可能在瀏覽器裡存放 Cookie 等資料。
- **找歌**：歌庫隨網頁一起下載，在你的裝置上搜尋，你輸入的文字不會傳給我們，也不會傳給 YouTube。貼上連結時會向 YouTube 查詢歌名。
- **存在瀏覽器裡的資料**：待播清單、播畢清單、點歌的暱稱、評分排行和房間密鑰，只存在那個分頁，關掉分頁就會刪除。
- **手機點歌**：按下「開放手機點歌」才會連到轉送伺服器。內容一樣先加密，我們看不到。
- **房間**：伺服器只儲存確認主控身分的雜湊值和結束時間。按「結束房間」立刻刪除，沒有按的話，開房 6 小時後自動結束並刪除。我們另外記錄當天總共開了幾間房，只有數字，用來控制用量。

我們不記錄你唱什麼、搜尋什麼，網頁上也沒有我們的分析或廣告程式。

## 天音閣不做的事

- 擴充功能不讀取 YouTube 以外的網頁。
- 不使用麥克風，不錄音，也不下載影片或聲音。
- 不販售資料，也不把資料用於廣告、信用評估或和唱歌無關的用途。

天音閣使用透過 Chrome API 取得的資訊時，遵守 [Chrome Web Store 使用者資料政策](https://developer.chrome.com/docs/webstore/program-policies/user-data-faq)，包括「有限使用」（Limited Use）的規定。

## 介紹網站

天音閣的介紹、支援和隱私權頁面放在 `jacobmei.com`，這個網站用 Cloudflare Web Analytics 統計瀏覽量，不使用 Cookie。擴充功能、網頁版和手機點歌頁沒有這類程式。

## 變更和聯絡方式

政策如有變更，會更新這一頁和上面的日期。

聯絡方式：sitedirector@gmail.com

天音閣是獨立開發的工具，與 YouTube 及 Google 沒有關係。

---

## English summary

Last updated: January 1, 2027. Applies to the Chrome extension from version 0.6.0 and to the web version.

**When you sing by yourself, KTV Stage (天音閣 KTV Stage) sends nothing to its developer.** There is no account, analytics, advertising or tracking. Only after you press Turn On Phone Requests does data pass through our relay server, and it is encrypted first, so we cannot see songs, nicknames or messages.

- **Stored in Chrome on your computer only, never synced:** sound settings, search option and interface language; per-song settings (by YouTube video ID, up to 1,000); and the waiting list and the last 100 requested songs, with video ID, title, channel and nickname. Waiting songs also keep the random code of the phone that requested them, to tell whose they are and for Fair Rotation. With audience scoring, also the ratings of the latest song and each nickname's average, kept only until Chrome is closed; clearing the history clears the leaderboard too. You can remove waiting songs or clear the history at any time. Removing the extension deletes all of it.
- **AI Vocal Remover (off by default):** computed on your own computer, with a model that is part of the extension. Sound and picture stay in memory for a few seconds; nothing is stored or sent to anyone.
- **Sent to YouTube:** the words you search for, and lookups of song titles and thumbnails (`www.youtube.com`, `i.ytimg.com`). Searches and title lookups are sent without your YouTube sign-in, but YouTube sees your IP address, as with any web page. [Google's privacy policy](https://policies.google.com/privacy) applies to this and to watching videos on YouTube. KTV Stage does not store what you search for.
- **Phone requests (off until you turn them on):** the computer and the phones that join connect to `ktv.jacobmei.com`, which runs on Cloudflare and passes messages between them. **Encrypted, so that we cannot read it:** the title of the video being played (including videos you opened yourself), the waiting list, the history, the leaderboard, nicknames, sound settings, the playback volume, whether an ad is showing and can be skipped, and search results; and from phones, their requests and remote commands, nickname, searches, reactions, danmaku messages, ratings and random code. Reactions and danmaku messages are shown on the video and not stored. The key is in the QR code and the room link, and browsers do not send it to the server. **Anyone who has the link can see all of this and control playback, from anywhere**, so give it only to your guests. Choosing New Room or turning phone requests off makes the old link stop working.
- **What the relay server does process:** IP addresses, connection times, and the size and number of messages. IP addresses are used to connect and to limit excessive connections; we do not record them. Cloudflare also processes this data to provide its service, see [Cloudflare's privacy policy](https://www.cloudflare.com/privacypolicy/). For each room only a hash that identifies the host and a deletion time are stored. They are deleted at once when the room is closed or replaced, otherwise 12 hours after the computer goes offline. Messages are not kept. When you turn phone requests on, the extension also reads a short notice (such as news of an outage) from `ktv.jacobmei.com`, without sending anything about you.
- **Room key:** kept in Chrome until you turn phone requests off or close Chrome.
- **Stored in the phone's browser:** nickname, room, search option, interface language and a random code that recognises your own requests and ratings and is used for Fair Rotation. Clearing the browser's site data deletes it. Phones also load thumbnails directly from YouTube, and look up the title when you paste a link.
- **Web version (`ktv.jacobmei.com/sing/`):** nothing to install and no account. Videos play in YouTube's embedded player, under the [YouTube Terms of Service](https://www.youtube.com/t/terms) and [Google's privacy policy](https://policies.google.com/privacy); YouTube sees your IP address and may keep cookies or similar data in the browser. The song list comes with the page and is searched on your device, so what you type is sent to nobody; pasting a link looks up its title on YouTube. The waiting list, history, nicknames, leaderboard and room key stay in that browser tab and are gone when it is closed. The relay is used only after you open a room, with the same encryption. It stores a hash that identifies the host and an end time, deleted when you end the room or after 6 hours, and counts how many rooms are opened each day, as a number only. We do not record what you sing or search for.
- **Our website:** the pages about KTV Stage on `jacobmei.com` use Cloudflare Web Analytics to count visits, without cookies. The extension, the web version and the phone page have no such script.
- **Never:** reading websites other than YouTube, using the microphone, recording, downloading video or audio, selling data, or using it for advertising, credit checks or anything unrelated to singing.

Use of information received from Chrome APIs adheres to the [Chrome Web Store User Data Policy](https://developer.chrome.com/docs/webstore/program-policies/user-data-faq), including the Limited Use requirements.

If this policy changes, this page and the date above will be updated.

Contact: sitedirector@gmail.com. This is an independent project, not affiliated with YouTube or Google.
