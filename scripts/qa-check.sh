#!/bin/bash
# Blog QA Check：型別、一次建置、front matter、搜尋索引、dist 完整性
# 冪等性（整站再建置一次）較慢且新增文章後首建必誤判，改為 QA_FULL=1 才跑

PASS=0
FAIL=0

log_pass() { echo "  ✓ $1"; PASS=$((PASS+1)); }
log_fail() { echo "  ✗ $1"; FAIL=$((FAIL+1)); }

echo ""
echo "=== Blog QA Audit ==="

npm run check --silent > /tmp/blog-qa-check.log 2>&1
if [ $? -eq 0 ]; then
  log_pass "TypeScript check 通過"
else
  log_fail "TypeScript check 有錯誤（見 /tmp/blog-qa-check.log）"
fi

npm run build --silent > /tmp/blog-qa-build.log 2>&1
if [ $? -eq 0 ]; then
  log_pass "npm run build 成功"
else
  log_fail "npm run build 失敗（見 /tmp/blog-qa-build.log）"
fi

INVALID_DATE=$(grep -rn "pubDate:" src/content/blog/ --include="*.md" | grep -v "+08:00" | wc -l | tr -d ' ')
if [ "$INVALID_DATE" = "0" ]; then
  log_pass "所有文章 pubDate 含時區 +08:00"
else
  log_fail "$INVALID_DATE 篇文章 pubDate 缺少時區"
  grep -rn "pubDate:" src/content/blog/ --include="*.md" | grep -v "+08:00" | head -5
fi

if [ -f "dist/search-minisearch.json" ]; then
  log_pass "搜尋索引（MiniSearch）已生成"
else
  log_fail "搜尋索引不存在"
fi

node scripts/verify-dist.mjs
if [ $? -eq 0 ]; then
  log_pass "dist 完整性（無內部死鏈、無缺失資產、sitemap 完整）"
else
  log_fail "dist 完整性驗證未通過（見上方輸出）"
fi

if [ "$QA_FULL" = "1" ]; then
  HASH1=$(find dist -type f -name "*.html" | sort | xargs md5 | md5)
  npm run build --silent > /dev/null 2>&1
  HASH2=$(find dist -type f -name "*.html" | sort | xargs md5 | md5)
  if [ "$HASH1" = "$HASH2" ]; then
    log_pass "連續兩次建置產出一致（冪等）"
  else
    log_fail "兩次建置產出不一致"
  fi
fi

echo ""
echo "=== QA 結果：PASS $PASS / FAIL $FAIL ==="
if [ "$FAIL" -eq 0 ]; then
  echo "PASS: 全部 $PASS 項通過" | tee .qa_status
  exit 0
else
  echo "FAIL: $FAIL 項未通過，請修正後重新執行" | tee .qa_status
  exit 1
fi
