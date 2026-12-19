#!/bin/bash
# Blog QA：預設只做秒級檢查（發文用）；改程式或版型才用 QA_FULL=1 跑完整建置。
# 建置與 dist 死鏈/缺圖在 CI（deploy.yml）部署前也會擋，所以本地預設不重建。

PASS=0
FAIL=0
log_pass() { echo "  ✓ $1"; PASS=$((PASS+1)); }
log_fail() { echo "  ✗ $1"; FAIL=$((FAIL+1)); }
BLOG=src/content/blog

echo "=== Blog QA ==="

npx astro sync > /tmp/blog-qa-sync.log 2>&1
if [ $? -eq 0 ]; then
  log_pass "front matter 符合 schema（astro sync）"
else
  log_fail "front matter 不符 schema（見 /tmp/blog-qa-sync.log）"
fi

NO_TZ=$(grep -rn "^pubDate:" $BLOG --include="*.md" | grep -v "+08:00")
if [ -z "$NO_TZ" ]; then
  log_pass "pubDate 都含 +08:00"
else
  log_fail "pubDate 缺時區：$NO_TZ"
fi

MISSING=$(cd $BLOG && grep -ohE '(\]\(|cover: )\./assets/[^) "]+' *.md | sed -E 's/^(\]\(|cover: )//' | sort -u | while read p; do [ -f "$p" ] || echo "$p"; done)
if [ -z "$MISSING" ]; then
  log_pass "文章引用的 assets 圖檔都存在"
else
  log_fail "缺圖：$MISSING"
fi

NEW_ASSETS=$(git ls-files -mo --exclude-standard $BLOG/assets; git diff --name-only --diff-filter=AM origin/main -- $BLOG/assets)
DUP=""
while IFS= read -r f; do
  [ -f "$f" ] || continue
  h=$(md5 -q "$f")
  for g in $BLOG/assets/*; do
    [ "$g" != "$f" ] && [ -f "$g" ] && [ "$(md5 -q "$g")" = "$h" ] && DUP="$DUP $f=$g"
  done
done < <(echo "$NEW_ASSETS" | sort -u)
if [ -z "$DUP" ]; then
  log_pass "新圖沒有和既有 assets 內容重複"
else
  log_fail "新圖與既有圖內容相同（Astro 去重會吃掉原檔）：$DUP"
fi

if [ "$QA_FULL" = "1" ]; then
  npm run check --silent > /tmp/blog-qa-check.log 2>&1 && log_pass "TypeScript check" || log_fail "TypeScript check（見 /tmp/blog-qa-check.log）"
  npm run build --silent > /tmp/blog-qa-build.log 2>&1 && log_pass "npm run build" || log_fail "npm run build（見 /tmp/blog-qa-build.log）"
  node scripts/verify-dist.mjs && log_pass "dist 完整性" || log_fail "dist 完整性"
fi

echo "=== PASS $PASS / FAIL $FAIL ==="
if [ "$FAIL" -eq 0 ]; then
  echo "PASS: 全部 $PASS 項通過" | tee .qa_status
else
  echo "FAIL: $FAIL 項未通過" | tee .qa_status
  exit 1
fi
