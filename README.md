<p align="center">
  <a href="https://tronin.1tron.ai"><img src="images/banner.png" width="760" alt="創音 TronIn — 中英免切換的注音輸入法，支援 macOS 與 Windows"></a>
</p>

<h1 align="center">創音 TronIn</h1>

<p align="center">
  <b>中英免切換</b>的注音輸入法（大千鍵盤）<br>
  打中文直接打注音，打英文直接打英文，不用切換。
</p>

<p align="center">
  <a href="https://github.com/pct/tronin/releases/latest"><img src="https://img.shields.io/github/v/release/pct/tronin?label=%E6%9C%80%E6%96%B0%E7%89%88&color=D33A1F" alt="最新版"></a>
  <img src="https://img.shields.io/badge/macOS-13%2B%20%C2%B7%20Apple%20Silicon-1A2030" alt="macOS 13 以上，Apple 晶片">
  <img src="https://img.shields.io/badge/Windows-10%20%2F%2011%20%E6%B8%AC%E8%A9%A6%E7%89%88-0A6E7A" alt="Windows 10 / 11 測試版">
  <img src="https://img.shields.io/badge/Linux-Ubuntu%20%2F%20Arch%20%E6%B8%AC%E8%A9%A6%E7%89%88-5B4A8B" alt="Linux Ubuntu / Arch 測試版">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-6b7280" alt="MIT 授權"></a>
</p>

<p align="center">
  <a href="https://github.com/pct/tronin/releases/latest/download/TronIn.pkg"><b>下載 Mac 版</b></a>　·　
  <a href="https://github.com/pct/tronin/releases/latest/download/TronIn-Setup.exe"><b>下載 Windows 測試版</b></a>　·　
  <a href="#安裝linux-測試版"><b>Linux 測試版</b></a>　·　
  <a href="https://tronin.1tron.ai">官方網站</a>　·　
  <a href="https://tronin.1tron.ai/manual">使用手冊</a>
</p>

## 中英混著打，不用切

<p align="center">
  <img src="images/demo.gif" width="760" alt="示意動畫：連續打出「我這邊 review 完，就 merge 進 main」，中英文自動判斷，完全沒有切換輸入法">
</p>
<p align="center"><sub>示意動畫：一句話裡中英來回六次，一次都沒有切換輸入法。</sub></p>

- **中英自動判斷**：注音能拼成中文就出中文，拼不成就當英文。
- **愈用愈懂你**：記住你常打的詞和選過的字，只存在你的電腦。
- **打字內容不外傳**：不連雲端、不上傳，也沒有廣告。
- **標準注音手感**：大千鍵位，空白鍵、選字都照你習慣的方式。

## 設定畫面

<p align="center">
  <img src="images/settings.png" width="760" alt="創音設定的「輸入」頁：語音輸入、自動空格、符號預設，下方有試打區">
</p>
<p align="center"><sub>Mac 版的設定視窗；Windows 版也有自己的「創音設定」。</sub></p>

## 安裝：macOS

1. 下載 **[TronIn.pkg](https://github.com/pct/tronin/releases/latest/download/TronIn.pkg)**（已通過 Apple 公證），按兩下安裝，不需要管理者密碼。
2. 到 **系統設定 ▸ 鍵盤 ▸ 輸入方式 ▸ 編輯…**，按 **＋** ▸ 繁體中文 ▸ **創音** ▸ 加入。
3. 按 **Ctrl + 空白鍵** 切到創音，開始打字。

<p align="center">
  <img src="images/mac-add.png" width="460" alt="在輸入方式裡選繁體中文，加入「創音（英/注音）」">
</p>

> 清單裡看不到「創音」時，登出再登入一次就會出現。一步一圖的說明：**[Mac 安裝教學](https://tronin.1tron.ai/guide)**

## 安裝：Windows 測試版

支援 Windows 10 / 11（64 位元），和 Mac 版用同一顆引擎。

1. 下載並執行 **[TronIn-Setup.exe](https://github.com/pct/tronin/releases/latest/download/TronIn-Setup.exe)**。
2. 若跳出「Windows 已保護您的電腦」，點 **「其他資訊」→「仍要執行」**。這是因為安裝程式沒有買數位簽章（每年約 15,000 元）。
3. 按 **Windows 鍵 + 空白鍵** 切到創音。

> 更新後如果新功能沒出現，把正在用的程式關掉重開就好。加入鍵盤、Shift 沒反應、移除等說明：**[Windows 教學](https://tronin.1tron.ai/guide/windows)**

## 安裝：Linux 測試版

支援 Ubuntu 26.04 和 Arch（amd64、arm64）；桌面可以是 GNOME（IBus），或 Sway、Hyprland。打開終端機貼上一行：

```sh
curl -fsSL https://raw.githubusercontent.com/pct/tronin/master/linux/install.sh | bash
```

腳本內容就在 [`linux/install.sh`](linux/install.sh)：從這個 repo 的 Releases 下載最新的 Linux 版、用 sha256 驗證後安裝；GNOME 會自動加入輸入來源，Sway / Hyprland 會先問過你才改設定檔。**要更新就再跑一次同一行。**第一次裝好請登出再登入，之後按 **Super + 空白鍵** 切到創音。

> 不想用一行指令、或要手動安裝：**[Linux 教學](https://tronin.1tron.ai/guide/linux)**

Mac 和 Windows 版每天都會檢查一次新版，有新版會提醒你，可以在設定裡關掉。

## 怎麼用

| 想做什麼 | 怎麼按 |
|---|---|
| 一聲／送出 | **空白鍵**：還沒標聲調時補一聲，已經有聲調時送出 |
| 選字 | **→ ↓ Tab** 打開選字窗，用方向鍵、1–9 或滑鼠選，**Enter** 確定，**Esc** 關閉 |
| 回頭改字 | 打字途中按 **←** 移到要改的字，**↓** 換字，**Backspace** 刪字 |
| 切換英文模式 | **單擊左 Shift**，再按一次切回注音；可在「設定 ▸ 輸入」改成右 Shift 或關閉 |
| 中文標點 | 按符號鍵跳出選單，繼續打字就自動送出預設的那個 |
| 完整符號表 | **~** |
| 半形符號 | Mac 按住 **⌥ Option** 再按符號鍵；也可以在設定改成預設半形 |
| 聯想詞 | 送出一個字後按 **Tab** |
| 語音輸入（Mac） | 到設定打開後，按兩下 **Control** 開始講 |

英文打到一半按 Tab 會交還給程式，終端機的自動補完照常能用。

## 問題回報

請到 **[Issues](../../issues)** 告訴我們：創音版本、系統版本、在哪個程式裡打字、按了什麼、看到什麼。

## 隱私

創音**完全離線**：不連雲端、不上傳任何打字內容。學到的東西（你的常用詞等）只留在你自己這台電腦
（macOS：`~/Library/Application Support/TronIn/`；Windows：`%APPDATA%\TronIn\`）。
唯一的網路連線是每天向 GitHub 檢查一次新版本，只下載、不上傳（macOS、Windows 都一樣，可以在設定裡關掉）。

## 致謝

創音站在許多開放、慷慨的前人成果之上。在此致謝：

- **[小麥注音 McBopomofo](https://github.com/openvanilla/McBopomofo)**（MIT）— 中文詞庫與頻率模型的底座，斷詞演算法也向它學習；其詞彙最早源自 **libtabe**（BSD）。
- **[CC-CEDICT](https://cc-cedict.org/)**（CC BY-SA 4.0）— 補上現代詞與專有名詞。
- **[wordfreq](https://github.com/rspeer/wordfreq)**（資料 CC BY-SA 4.0）— 中英判斷用的英文常用字表。
- **[OpenCC](https://github.com/BYVoid/OpenCC)**（Apache-2.0）—「打繁出簡」的繁→簡對照表，與選字窗標示異體字的對照表。
- **CNS11643 全字庫**（[數位發展部](https://www.cns11643.gov.tw/)，政府資料開放授權 OGDL v1）— 罕用字／異體字的注音讀音擴充。
- **[唯音輸入法 vChewing](https://github.com/vChewing/vChewing-macOS)**（© The vChewing Project）— 輸入法註冊流程（其 MIT-NTL 授權的 app 外殼部分）與幾個互動概念的參考；唯音的組字引擎與詞頻資料為著佐權（copyleft）／非商用授權，創音**未**使用。
- **[mozc](https://github.com/google/mozc)**（BSD-3，Google 日文輸入法）— 引擎子行程隔離等輸入法架構的參考。

字元 bigram 由創音自有的白話語料訓練。完整逐條的授權聲明見 **[NOTICE](./NOTICE)**；創音自寫的程式碼採 **[MIT 授權](./LICENSE)**，且不依賴任何 GPL/LGPL/AGPL 函式庫。

## 授權

- 創音自寫的程式碼：**MIT**（見 [LICENSE](./LICENSE)）。
- 第三方資料的授權與標示：見 [NOTICE](./NOTICE)。

---

© 2026 1Tron System Co., Ltd.
