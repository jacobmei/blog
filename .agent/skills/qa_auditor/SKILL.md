---
name: qa_auditor
description: Blog 專案 QA 審計技能：發文跑秒級檢查，改程式或版型才跑完整建置。
---

# QA Auditor (Blog Edition)

## 兩種模式

| 情境 | 指令 | 時間 | 檢查 |
|------|------|------|------|
| 新增／修改文章 | `bash scripts/qa-check.sh` | 約 2 秒 | front matter schema（astro sync）、pubDate 含 `+08:00`、引用的 assets 圖檔存在、新圖未與既有圖 MD5 重複 |
| 改程式、版型、設定 | `QA_FULL=1 bash scripts/qa-check.sh` | 約 4–5 分鐘 | 上述 + `astro check` + `npm run build` + `verify-dist`（死鏈、缺圖、sitemap） |

建置與 `verify-dist` 也在 CI（`.github/workflows/deploy.yml`）部署前執行，失敗就不會部署，所以發文不必在本地重建。

結果寫入 `.qa_status`，顯示 PASS 才算完成。

## 守則

1. 文章新增／修改後跑預設模式；動到 `src/` 程式、版型、設定時跑 `QA_FULL=1`
2. 多處小改先合併，最後跑一次
3. 改 markdown plugin 後用 `npx astro build --force`，避免內容快取讓輸出停在舊版
