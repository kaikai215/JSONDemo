# JSONDemo

以 SwiftUI 串接文化部開放資料的展覽查詢 App，依縣市瀏覽展覽列表並可查看詳情。

---

## 截圖

<div align="center">

| | |
| :---: | :---: |
| **縣市選擇** | **展覽列表** |
| <img src="JSONDemo01.png" width="280"> | <img src="JSONDemo02.png" width="280"> |
| **展覽詳情** | **其他畫面** |
| <img src="JSONDemo03.png" width="280"> | <img src="JSONDemo04.png" width="280"> |

</div>

---

## 功能

- **縣市選擇**：以網格顯示全台縣市，並顯示各縣市展覽數量
- **展覽列表**：點選縣市後列出該縣市展覽
- **展覽詳情**：點選單一展覽可查看名稱、票價、地點、簡介、地址、開始／結束時間
- **即時資料**：從文化部 API 取得展覽資料
- **載入與錯誤**：覆蓋層 Loading、載入失敗時以 Alert 提示

---

## 技術與架構

- **SwiftUI** + **Combine**（`ObservableObject`、`@Published`）
- **MVVM**：`RootViewModel` 基類，`EventsViewModel` 負責展覽列表狀態與載入
- **API**：`Service` 使用 `async/throws` 打文化部開放資料，僅負責請求與解碼
- **UI 風格**：Body 拆成 extension + `@ViewBuilder`、Loading 覆蓋層、按鈕樣式統一

---

## 專案結構

```
JSONDemo/
├── JSONDemoApp.swift      # App 進入點
├── RootViewModel.swift    # 基底 ViewModel（Loading、Alert）
├── ViewModel.swift        # EventsViewModel（展覽列表邏輯）
├── Service.swift          # API 請求（文化部展覽資料）
├── Model.swift            # CulturalEvent、ShowInfo
├── City.swift             # 縣市枚舉與對應顏色
├── CityListView.swift     # 縣市選擇頁
├── EventListView.swift    # 縣市展覽列表
├── EventDetailView.swift  # 展覽詳情
└── LoadingView.swift      # 載入覆蓋層元件
```

---

## 資料來源

- [文化部開放資料](https://cloud.culture.tw/) — 展覽活動（category=6）
- API：`SearchShowAction.do?method=doFindTypeJ&category=6`

---

## 環境與執行

- **Xcode** 16.x 以上（建議）
- **iOS** 18.2+（依專案 Deployment Target）
- 開啟 `JSONDemo.xcodeproj`，選擇模擬器或實機後 Run（⌘R）
- 需網路連線以取得展覽資料

---

## Preview

主要畫面皆有 SwiftUI Preview，可切換「即時資料」與「假資料」預覽：

- `CityListView`：即時資料預覽會呼叫 API 載入
- `EventListView`：可預覽指定縣市列表
- `EventDetailView`：使用假資料預覽詳情版型

---

## License

此專案為個人 Side Project，僅供學習和展示用途。

---

## 👤 作者

Created by **kai**
