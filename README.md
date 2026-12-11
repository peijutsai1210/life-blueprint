# Life Blueprint｜人生藍圖與目標管理系統

**Design Your Life, Define Your Future.**

一套結合精品電子手帳與現代化儀表板的個人化人生戰略管理系統，採用 **Huninn（粉圓體）** 與莫蘭迪柔和配色，支援電腦、平板與手機 RWD，並整合 **Supabase PostgreSQL + Realtime** 即時跨裝置雲端同步。

## 線上存取

👉 **GitHub Pages**：https://peijutsai1210.github.io/life-blueprint/

## 核心功能

- **八大人生維度（Life Dimensions）**：職涯、財富、健康、人際關係、自我成長、旅遊體驗、理想生活、內在富足，支援自訂、排序與封存。
- **首頁人生儀表板（Overview）**：獨立計算「目標達成率」與「個人生活滿意度」的互動雷達圖、年度完成趨勢圖、本月三大重點與近期到期里程碑。
- **人生時間軸（Life Timeline）**：Past / Present / Future 三視角，支援 1 / 3 / 5 / 10 年規劃與無期限夢想。
- **重大人生專案（Life Projects）**：維度 → 目標 → 專案 → 階段性里程碑（權重加權防重複計算）→ 子任務 → 量化指標（KPI），內建甘特圖（Gantt）與看板（Kanban）。
- **量化目標追蹤**：支援增加型與減少型指標，歷史資料不足時絕不提供虛假完成日預測。
- **願望清單（Bucket List）**：Vision Board 圖片牆，一鍵轉正式目標、升級專案或標記實現。
- **年度藍圖（Annual Blueprint）**：年度五大事、Q1–Q4 行動、1–12 月回顧與未完成目標延續快照。
- **人生成就博物館（Life Archive）**：永久獨立快照典藏完成前後數值變化、照片與心得。
- **跨裝置即時儲存（Supabase + IndexedDB）**：
  - 本機即時儲存於 IndexedDB（離線亦可操作）。
  - 點選側邊欄或手機頂部「雲端同步」以個人 Supabase 帳號登入，所有變更即時同步至電腦、平板與手機；資料表啟用嚴格 PostgreSQL RLS (`auth.uid() = user_id`) 與 Realtime 推送，確保個人隱私安全。
