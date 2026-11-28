# Web Skills 2048

Web Skills 2048 是一組用於網頁敘事的 Codex 技能。每個技能都有 `SKILL.md`，提供何時使用、實作步驟與檢查重點，並附上可重用的範例程式、素材或圖資。三個技能可依專案需求個別使用。

## 安裝到 Codex 專案

需要 Git 和 Codex。從**要使用技能的專案根目錄**執行下列指令。

```sh
(
  set -eu
  webskills_source="$(mktemp -d)"
  trap 'rm -rf "$webskills_source"' EXIT
  git clone --depth 1 https://github.com/p4css/p4css.github.io.git "$webskills_source"
  mkdir -p .agents/skills
  cp -R "$webskills_source/webskill2048" .agents/skills/
)
```

安裝後，三份 `SKILL.md` 位於 `.agents/skills/webskill2048/skills/` 的各單元目錄中。保留整個 `webskill2048/` 目錄，讓範例能透過相對路徑讀取共用的 `assets/` 和各自的素材。若要在同一台電腦的所有專案使用，將安裝指令中的兩處 `.agents/skills` 改成 `"$HOME/.agents/skills"`。 [Codex 技能安裝文件](https://learn.chatgpt.com/docs/build-skills#where-codex-loads-local-skills)

## 套件內容與使用方式

在專案中開啟 Codex，由技能選單選取要使用的技能，或在支援 `$` 提及的介面貼上表中的指令範例。若技能未出現在選單，重新啟動 Codex。

| 技能 | 用途與隨附資源 | 指令範例 |
| --- | --- | --- |
| [大圖多方向捲動](skills/large-image-scroll/SKILL.md) | 把垂直捲動進度轉成 SVG 鏡頭路徑，沿大圖或 DOM 場景橫移、直移與斜移。附相機控制程式與河岸街區示意圖。 | `用 $large-image-scroll 沿我提供的大圖依序巡覽三個地點。` |
| [臺灣行政區面域地圖](skills/taiwan-area-map/SKILL.md) | 用行政區代碼串接報導資料，實作地圖下鑽，或讓段落提及的區域從完整平面底圖浮起。附全國縣市、鄉鎮市區及村里三層 TopoJSON。 | `用 $taiwan-area-map 畫出臺灣縣市底圖，依捲動段落浮起指定縣市。` |
| [100 點比例敘事](skills/dot-storytelling/SKILL.md) | 用同一組 100 個 SVG 節點呈現各段比例，每點代表一個百分點。附點陣分組、章節切換與圖例更新的範例程式。 | `用 $dot-storytelling 將這三組百分比分成三個捲動段落，每段保留 100 個點。` |

地圖資料包含 22 筆縣市、368 筆鄉鎮市區與 7,856 筆村里層級面域。村里圖資以 gzip 提供，解壓後即可取得 TopoJSON。來源日期、授權與處理方式見 [圖資說明](skills/taiwan-area-map/data/SOURCES.txt)。

## 延伸教學與範例

教學網站提供逐步解說與可操作的範例。 [Web Skills 2048 互動教學](https://p4css.github.io/webskill2048/)

也可從安裝技能的專案根目錄啟動本機預覽。需要 Python 3，村里範例另需支援 `DecompressionStream` 的瀏覽器。

```sh
python3 -m http.server 8000 --bind 127.0.0.1 --directory .agents/skills/webskill2048
```

啟動後可開啟 [本機教學首頁](http://127.0.0.1:8000/)。「獨立 Demo」連結通往各技能的 `demo.html`。
