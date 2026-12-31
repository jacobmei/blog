// 「程式作品」頁和首頁卡片共用。版本、Star 數、更新重點寫在開源總覽文章，這裡只寫用途。
export interface Work {
  name: string;
  what: string;
  url: string;
  action: string;
}

const github = (name: string) => `https://github.com/notoriouslab/${name}`;

export const featuredWork = {
  name: "天音閣",
  what: "把 YouTube 變成家庭 KTV。打開網頁就能唱，大家用手機掃碼點歌、送彈幕、打分數。",
  url: "ktv-stage/",
  icon: "images/ktv-stage-icon.png",
};

export const workGroups: { title: string; works: Work[] }[] = [
  {
    title: "打開或安裝就能用",
    works: [
      {
        name: "路小繪 trailpaint",
        what: "把一般地圖變成漂亮的手繪風生態地圖，適合步道解說和園區導覽。",
        url: "https://trailpaint.org/",
        action: "官方網站",
      },
      {
        name: "doc-cleaner",
        what: "把 PDF、Office、電子書等 16 種格式轉成 Markdown 或直排電子書。",
        url: "https://notoriouslab.github.io/doc-cleaner/",
        action: "官方網站",
      },
      {
        name: "health-workbench",
        what: "把健保健康存摺、Apple 健康的資料，整理成留在自己電腦裡的家庭健康紀錄。",
        url: "https://notoriouslab.github.io/health-workbench/",
        action: "官方網站",
      },
      {
        name: "vault-curate",
        what: "Obsidian 插件，用意思找筆記，中文特別好找。",
        url: "https://notoriouslab.github.io/vault-curate/index.zh-TW.html",
        action: "官方網站",
      },
    ],
  },
  {
    title: "和 AI 一起工作",
    works: [
      {
        name: "Script2Film",
        what: "給 AI 一段想法或稿子，做出有旁白、字幕和圖表的影片。",
        url: "https://notoriouslab.github.io/script2film/",
        action: "官方網站",
      },
      {
        name: "不客套 bu-ketao",
        what: "讓 AI 少說客套話，回答更精簡的繁體中文規則。",
        url: github("bu-ketao"),
        action: "GitHub",
      },
      {
        name: "browser-mcp-lite",
        what: "讓 AI 操作你自己的瀏覽器，約 500 行程式。",
        url: github("browser-mcp-lite"),
        action: "GitHub",
      },
      {
        name: "issueops-digest",
        what: "在 GitHub Issue 填關鍵字，自動搜尋並整理成摘要。",
        url: github("issueops-digest"),
        action: "GitHub",
      },
    ],
  },
  {
    title: "中文搜尋與個人財務",
    works: [
      {
        name: "文集 wenji",
        what: "給 Markdown 文件用的中文搜尋與問答引擎。",
        url: github("wenji"),
        action: "GitHub",
      },
      {
        name: "trad-zh-search",
        what: "讓常見的搜尋引擎看得懂繁體中文。",
        url: github("trad-zh-search"),
        action: "GitHub",
      },
      {
        name: "gmail-statement-fetcher",
        what: "自動從 Gmail 下載銀行對帳單。",
        url: github("gmail-statement-fetcher"),
        action: "GitHub",
      },
      {
        name: "personal-cfo",
        what: "用銀行對帳單追蹤退休準備進度，資料留在自己電腦。",
        url: github("personal-cfo"),
        action: "GitHub",
      },
    ],
  },
];
