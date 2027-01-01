---
title: Witch Reader：讓 Xteink X4 好讀中文的開源韌體
description: Witch(hunt) Reader 是一套給 Xteink X4 等小型電子書閱讀器用的開源韌體，支援直排中文、EPUB 圖片、閱讀統計、天氣與網頁傳書。這篇用實機照片走一遍它的主要畫面，也說明繁體中文介面的來由與安裝方式。
pubDate: 2026-12-19 11:32+08:00
tags:
  - 電子書
  - Xteink
  - 開源
  - 繁體中文
  - doc-cleaner
author: jacobmei
category: AI與科技
draft: false
featured: false
cover: ./assets/20261219-witch-cover.jpg
coverAlt: 左邊寫著 Witch Reader、「小電紙書的開源閱讀器韌體」和「多國語系介面、直排、閱讀統計、天氣」，右邊是兩張 X4 實機照片：繁中首頁與直排小說內頁
shortCode: "13djbm"
---

我之前在 Xteink 閱星曈還在小紅書募資的時候，就搶先買了一台 X4 Founders Edition。它是一台手掌大小的電子紙閱讀器，口袋放得下，用實體按鍵翻頁，晶片是 ESP32，所以社群也能替它寫韌體。

Xteink 原廠本身就有不錯的系統架構，不過網路上高手很多，也有不少人開發了其他可用的系統，[crosspoint-reader](https://github.com/crosspoint-reader/crosspoint-reader) 就是其中很多人使用的一套。

不過 crosspoint-reader 對亞洲語系的支援比較一般。它的另一個分支，由 jpirnay 開發的 [Witch(hunt) Reader](https://github.com/jpirnay/witchhunt-reader)，在這部分就做得很好：中日韓文字可以橫排也可以直排，介面也有中文。它現在已經自成一套，MIT 授權，能讀 EPUB、TXT、Markdown 和 XTC，同時支援 X3、X4、X4 Pro、X4 Classic、LilyGo T5S3 Pro、Murphy M3、BOOX Picco、EEGO Reader A4 等機型。

我最近在 X4 上換成 Witch Reader 用了幾天，以下用實機照片介紹主要的畫面。

## 首頁

![Witch Reader 首頁：上方是繼續閱讀的書與進度，中間是書庫、檔案傳輸兩個按鈕，下方是本月月曆與本週閱讀時間](./assets/20261219-witch-01-home.jpg)*首頁：繼續閱讀、書庫、檔案傳輸、月曆與本週閱讀時間*

一打開就看到上次讀的書、讀了多久，還有月曆和本週累計的閱讀時間。月曆上有讀書的日子會加上底色。首頁要放哪些格子可以自己排，網頁介面裡有 Home Screen 頁面可以調整。

## 中文閱讀：直排與橫排

![直排的小說內頁，標題「第1章 空屋」，文字由右至左、由上而下排列](./assets/20261219-witch-02-vertical.jpg)*直排：標點放在正確的位置，頁尾有章名與頁數*

這是我最在意的功能。設定裡的「直排文字」預設是「自動」：書本身宣告直排，或是由右往左翻頁的中日韓書籍，就用直排顯示；也可以設成所有中日韓書籍一律直排。逗號、句號會挪到直排該在的位置，讀起來跟紙本小說很像。

照片裡這本是我用自己寫的開源工具 [doc-cleaner](https://notoriouslab.github.io/doc-cleaner/) 把小說轉成的直排 EPUB。doc-cleaner 轉出的書會在檔案裡標明直排、由右往左翻頁，Witch Reader 讀到就自動照台灣讀者習慣的方式排版和翻頁。以前在小閱讀器上看直排，常見的做法是換一套旋轉過的特殊字型，再把機器橫過來拿；用這種方式轉出的書，一般字型直接就能用，機器也照平常直拿就好。

![橫排的 TXT 小說內頁，文字清楚，頁尾顯示書名與頁數](./assets/20261219-witch-03-horizontal.jpg)*橫排的 TXT 檔*

TXT 檔也能直接讀，頁尾頁數前面的 ~ 表示總頁數還是估計值。

字型可以自己裝。把 TrueType 或 OpenType 字型放進 SD 卡，用字型管理選好就能用，下一張圖用的就是自己裝的 SweiB2Sugar。

## 閱讀中的選單與目錄

![閱讀中叫出的排版選單：字型、字級、行距、邊距、濃度、段間距、對齊、斷字等選項](./assets/20261219-witch-06-reader-menu.jpg)*閱讀中叫出的排版選單，改了立刻看到效果*

讀到一半可以叫出排版選單，字型、字級、行距、邊距、文字濃度都能即時調整，也可以設定「僅限本書」，只套用在這一本。

![選擇章節畫面，列出第一卷與第 1 到 12 章，目前選在第 3 章](./assets/20261219-witch-07-toc.jpg)*目錄：卷與章分層顯示*

## EPUB 的封面和插圖

![EPUB 封面圖在電子紙上以黑白網點呈現，標題「白沙社區土地 項目」](./assets/20261219-witch-04-epub-cover.jpg)*EPUB 的封面頁*

![EPUB 內頁的一張插圖，下方有圖說](./assets/20261219-witch-05-epub-picture.jpg)*EPUB 內頁插圖與圖說*

這本也是用 doc-cleaner 把橫排 EPUB 轉成的直排版本，封面和插圖都原樣保留。EPUB 裡的圖片會轉成電子紙適合的黑白網點。照片當然比不上彩色螢幕，但圖說、示意圖這類內容看得清楚。

## 閱讀統計

![閱讀統計畫面：閱讀次數、連續閱讀天數、總時長、翻頁數、每分鐘頁數、最近 30 天長條圖與讀最多的三本書](./assets/20261219-witch-08-stats.jpg)*閱讀統計：總時長、翻頁速度、最近 30 天與讀最多的書*

它會記錄每本書讀了多久、翻了幾頁、連續讀了幾天，也算出每分鐘翻幾頁。首頁的月曆和本週時間也是從這裡來的。

## 設定與時鐘

![設定畫面的閱讀分頁：閱讀方向、閱讀字型、字型管理、出版社字型、段落對齊、直排文字、斷字、字典等](./assets/20261219-witch-09-settings.jpg)*設定分成顯示、閱讀、操作、系統四個分頁*

![時鐘設定：啟用時鐘、24 小時制、每週第一天、時區、NTP 伺服器，上方提示更耗電且時間可能有偏差](./assets/20261219-witch-10-clock.jpg)*X4 沒有時鐘晶片，時間是推算出來的*

X4 本身沒有時鐘晶片，所以時間是軟體推算的，畫面左上角的時間前面會加個 ~ 提醒你。連上 Wi-Fi 時會自動對時。

## 天氣

![橫向的天氣畫面：台北 21 度、體感溫度、日出日落、風速、濕度、紫外線、降水量，以及三天預報與 24 小時溫度和降雨機率圖](./assets/20261219-witch-11-weather.jpg)*天氣畫面是橫向的，資料來自 Open-Meteo*

天氣畫面的資料來自 Open-Meteo，有目前天氣、三天預報和 24 小時圖表。每次更新後，這個畫面也會存成一張睡眠畫面，闔上時就能看到。

## 傳書

![檔案傳輸選單：加入網路、Calibre 無線傳書、建立熱點、USB 傳輸](./assets/20261219-witch-12-transfer.jpg)*四種傳書方式*

傳書可以用 Wi-Fi、Calibre 無線傳書、自己開熱點，或接 USB 線。連上網路後，用電腦或手機瀏覽器打開閱讀器顯示的網址，就會看到網頁介面：

![網頁介面的設定頁，上方有 File Manager、Settings、Home Screen、Font Manager、Dictionaries 等分頁](./assets/20261219-witch-13-web-settings.jpg)*網頁介面的設定頁，改了存檔就同步到閱讀器*

![網頁介面的檔案管理，列出 SD 卡上的資料夾與檔案，可上傳、建資料夾、搬移與刪除](./assets/20261219-witch-14-web-files.jpg)*網頁版檔案管理，直接管 SD 卡上的書*

在電腦上改設定、上傳書、整理資料夾，比在小螢幕上按按鈕方便很多。網頁介面還有 Plugins 頁面，可以裝社群寫的外掛，例如從 Wallabag、Dropbox 抓書，或是每次睡眠自動換一張月曆桌布。

## 繁體中文介面

我在專案的討論區提出想加繁中，jpirnay 很快就把字型和程式接好，我負責把翻譯逐條校過、換掉機器轉換的初稿，再到 X4 上把每個畫面直向、橫向都看一遍。

2.60 正式版已經有繁體中文，在 Settings → System → Language 就能切換，語言包會從網路下載。網頁介面的選項名稱已經是中文，但說明文字目前還是英文。

## 怎麼安裝

刷機在瀏覽器裡就能完成，不用裝任何工具。下面是簡短版，附圖的完整步驟、換字型和直排設定，請看[安裝教學](/blog/2027/0101-1b32j9/)。

1. 用 Chrome、Edge 或新版 Firefox 打開 [Witch Reader flasher](https://jpirnay.github.io/witchhunt-reader/)。
2. 選擇機型，用 USB 線接上，按 Connect。
3. 第一次從原廠或其他韌體換過來時，先按 **Back up the whole flash** 備份整個快閃記憶體，再選 **Full install**。

之後更新就簡單了：可以在閱讀器的設定裡直接線上更新，或把新的 `firmware.bin` 放進 SD 卡，從設定的 System Update 選 SD Card Firmware Update。書、進度和設定都會保留。

刷第三方韌體有一定風險，備份那一步請不要跳過。刷錯機型的檔案時，韌體會拒絕安裝。

## 小結

如果你有一台類似 Xteink 的小電紙書閱讀器，Witch Reader 絕對是值得一試的好東西：直排、自訂字型、閱讀統計和網頁管理都很完整，而且還在持續更新。有問題可以到 [GitHub](https://github.com/jpirnay/witchhunt-reader) 開 issue，維護者回覆很快。
