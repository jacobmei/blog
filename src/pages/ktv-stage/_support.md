---
title: 天音閣 KTV Stage 支援
---

遇到問題或有建議，請寄信到 [sitedirector@gmail.com](mailto:sitedirector@gmail.com)。[English](#english)

來信請附上：電腦系統（Mac 或 Windows）、Chrome 版本、天音閣版本、發生問題的影片連結，以及畫面上的訊息。

## 常見問題

### 安裝時顯示「安全瀏覽強化防護功能不信任這個擴充功能」

開啟 Chrome「強化防護」的人會看到這個提醒。天音閣剛上架，Google 通常要幾個月才會把新的開發人員列入信任名單。確認是從 [Chrome 線上應用程式商店](https://chromewebstore.google.com/detail/cnlgelimdpfefhnnbipjijeleblicjjj)安裝後，按「繼續安裝」即可。

### 可以裝在 Android、iPhone 或平板上嗎？

不行，天音閣要裝在電腦版 Chrome（Mac 或 Windows）。手機和平板不用裝任何東西，掃 QR Code 就能點歌和遙控。

- **Android**：手機和平板上的 Chrome 不能安裝擴充功能。
- **iPad**：我們實際測過，Safari 不讓其他程式調整 YouTube 的聲音，所以目前沒辦法做播放版。

### 可以裝在 Android TV 或智慧電視上嗎？

不行，電視上的 YouTube App 不能加裝擴充功能。請用電腦播放，把電視當成大螢幕：

- **HDMI 線**：畫面和聲音最穩定，建議用這個方式。
- **AirPlay**：Mac 可以把整個螢幕投放到支援 AirPlay 的電視。我們試過，感覺不出明顯延遲，實際情況會因電視和 Wi-Fi 而不同。

請不要用 YouTube 播放器裡的投放按鈕。那樣會變成電視自己播放影片，升降 Key、彈幕和 QR Code 都不會出現。

### 手機可以當麥克風嗎？

不行。聲音經過網路會慢一點，唱起來對不上。請把麥克風接到喇叭或混音器。

### 裝好後沒有反應

重新整理已經開著的 YouTube 分頁，再按工具列的「天音閣」圖示。

### 沒有聲音，或第一首歌沒有開始

在影片畫面上按一下。Chrome 要先有人在電腦上按過，才准網頁播放聲音。

### 顯示「無法接上音訊」

可能和其他音效擴充功能衝突。請停用它們，再重新整理頁面。

### 只是看 YouTube，影片上也出現天音閣

這是 0.6.0 的問題，從 0.6.1 起修正：沒有待播的歌、也沒開手機點歌時，影片上不會再顯示。0.6.1 通過 Chrome 商店審查後會自動更新，可以在 `chrome://extensions` 查看目前的版本。

0.6.1 以上也可以在側邊面板靠近最下面的地方，關掉「在影片上顯示天音閣」。還沒更新到 0.6.1 時，想先完全關掉，請到 `chrome://extensions` 停用天音閣，再重新整理 YouTube 頁面。

### 聲音聽起來悶悶的

「情歌」和「懷舊」模式的高音比較少，而且每首歌會記住上次的設定。請切回「原音」，或按「聽原音」比較。

### 導唱音量調到最小，還是聽得到原唱

導唱音量是減弱左右聲道中央的聲音，不是 AI 人聲分離，和聲與殘響會留下一些。想要乾淨的伴奏，請選 KTV 伴奏版影片。

### 搜尋暫時不能用

YouTube 改版，或要求先同意 Cookie 時，可能會搜尋不到。請先貼上 YouTube 連結點歌。

### 手機連不上

1. 確認手機可以上網，也打得開其他網頁。
2. 確認電腦上的側邊面板顯示「已連線，掃碼點歌」。
3. 掃現在畫面上的 QR Code。更換房間或重新開啟 Chrome 後，舊的就不能用了。
4. 電腦或手機開著 VPN 或廣告阻擋程式時，先關掉再試。

### 顯示「今天使用的人太多」

手機點歌的伺服器每天有用量上限，用完後會在畫面顯示的時間恢復。搜尋和唱歌不受影響。

### 不想讓某個人繼續遙控

在面板的「更多」裡按「更換房間」，舊的連結和 QR Code 會立刻失效，再請其他人重新掃碼。

## 相關連結

- [天音閣介紹](/ktv-stage/)
- [隱私權政策](/ktv-stage/privacy/)

---

## English

Questions or suggestions: [sitedirector@gmail.com](mailto:sitedirector@gmail.com). Please include your system (Mac or Windows), your Chrome and KTV Stage versions, a link to the video, and any message you see.

- **"This extension is not trusted by Enhanced Safe Browsing":** Chrome shows this to people who turned on Enhanced protection. KTV Stage is new, and Google generally takes a few months to trust a new developer. Check that you are installing from the [Chrome Web Store](https://chromewebstore.google.com/detail/cnlgelimdpfefhnnbipjijeleblicjjj), then choose Continue to install.
- **Android, iPhone and tablets:** KTV Stage installs in Chrome on a computer (Mac or Windows). Phones and tablets need nothing installed: scan the QR code to request songs and use the remote. Chrome on Android phones and tablets cannot install extensions. We also tested on an iPad: Safari does not let other programs change the sound of YouTube, so there is no version that plays there.
- **Android TV and smart TVs:** the YouTube app on a TV cannot run extensions. Play from a computer and use the TV as the screen. HDMI is the most reliable. Mirroring a Mac's screen with AirPlay also worked in our test with no noticeable delay, though this depends on the TV and Wi-Fi. Do not use the cast button in the YouTube player: the TV then plays the video by itself, without key changes, messages or the QR code.
- **Using a phone as a microphone:** not possible; the sound would arrive late. Connect microphones to a speaker or mixer.
- **KTV Stage appears on the video although you only watch YouTube:** fixed from version 0.6.1. Chrome updates by itself once the Chrome Web Store has approved that version. From that version on you can also switch off Show KTV Stage on the Video near the bottom of the side panel. Until then, turn KTV Stage off at `chrome://extensions` and reload YouTube.
- **Nothing happens after installing:** reload any YouTube tabs that were already open, then click the KTV Stage icon.
- **No sound, or the first song does not start:** click once on the video. Chrome only lets a page play sound after someone has clicked there.
- **It could not connect to the audio:** turn off other sound extensions and reload the page.
- **The sound is muffled:** Love Song and Nostalgic have less treble, and each song remembers its settings. Choose Original, or press Hear Original.
- **The singer is still audible:** Guide Vocal is not AI vocal separation. For a clean backing track, pick a karaoke version.
- **Search does not work:** paste a YouTube link instead.
- **Phones cannot connect:** check that the phone is online, that the side panel says "Connected. Scan to request songs", and that you scan the QR code now on the screen. Try without a VPN or ad blocker.
- **"Too many parties today":** the phone request server has a daily limit and is back at the time shown. Search and singing still work.
- **To remove someone from the room:** press New Room under More. The old link stops working at once.

[About KTV Stage](/ktv-stage/#english) · [Privacy policy](/ktv-stage/privacy/#english-summary)
