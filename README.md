# 反應大賽 Reaction Duel — 網站

iOS App《反應大賽 Reaction Duel》的公開網頁（GitHub Pages）：

- `support.html` — 客服頁（App Store 支援網址）
- `privacy.html` — 隱私權政策（App Store 隱私權政策網址）

`.github/workflows/supabase-keepalive.yml` 每天呼叫一次後端的 `keepalive`，避免免費方案因閒置被暫停。
只使用公開的 anon key（本來就內建在 App 裡），不含任何私密金鑰。
