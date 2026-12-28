# App Store 提出用メタデータ — ワイン雑学クイズ

最終更新：2026年12月28日  
Bundle ID：`com.fumiaki.wineryQuiz`  
バージョン：1.0.0（ビルド 1）  
対応：iPhone / iOS 17.0 以降  
カテゴリ：Education（教育）  
価格：無料（バナー広告あり）

---

## 日本語（メイン）

### 名前（30文字以内）
ワイン雑学クイズ

### サブタイトル（30文字以内）
品種も産地も、10問で学ぶ

### キーワード（100文字以内・カンマ区切り）
ワイン,クイズ,雑学,ソムリエ,品種,産地,醸造,学習,4択,解説,復習,今日の1問

### プロモーションテキスト（170文字以内）
知るほど、おいしい。125問の4択クイズで、ぶどう品種・世界の産地・醸造の知識を少しずつ。正解のあと解説と出典が読める、落ち着いた学習アプリです。

### 説明文
ワイン雑学クイズは、ワインの知識を4択クイズで学ぶiPhoneアプリです。アカウント登録は不要です。

【遊び方】
・通常モード：125問からランダムに10問。初級25秒・中級20秒・上級18秒。
・今日の1問：端末の日付で毎日1問。同じ日は同じ問題です。
・復習：間違えた問題と時間切れを保存し、1回最大10問。正解するとリストから外れます。
・結果：正答率、解答履歴、解説、出典リンク。結果は共有できます。

【収録内容】
日本語125問（初級45・中級45・上級35）。各問に4択・正解・解説・出典を用意しています。問題文は本アプリ用のオリジナルで、WSETなどの公式試験問題や監修を意味しません。

【デザイン】
バーガンディ、ゴールド、アイボリーを基調にした読みやすい画面。ライト／ダークの両方で文字とボタンのコントラストを確保しています。

【保存とプライバシー】
ハイスコア、累計正答率、復習リスト、今日の挑戦状況、効果音・触覚の設定は端末内に保存します。アプリ独自のサーバーへの送信はありません。クイズ画面のバナー広告に Google Mobile Ads を使用し、パーソナライズ広告と追跡許可（ATT）は使いません。

【ご注意】
本アプリはワインの教育コンテンツです。お酒は20歳になってから。飲酒に関する各地域の法律を守ってご利用ください。

サポート：https://www.givetex.org/apps/winequiz/support/
プライバシーポリシー：https://www.givetex.org/apps/winequiz/privacy/

### サポートURL
https://www.givetex.org/apps/winequiz/support/

### マーケティングURL
https://www.givetex.org/apps/winequiz/

### プライバシーポリシーURL
https://www.givetex.org/apps/winequiz/privacy/

### 著作権
© 2026 GiveTex

---

## English（任意・審査補助）

### Name
Wine Trivia Quiz

### Subtitle
Learn grapes and regions

### Keywords
wine,quiz,trivia,sommelier,grape,region,learn,study,review,daily

### Description
Wine Trivia Quiz is an iPhone app for learning wine knowledge with four-choice questions. No account is required.

- Standard mode: 10 random questions from 125, with timers of 25 / 20 / 18 seconds by difficulty.
- Daily question: one question per calendar day on the device.
- Review: missed and timed-out questions, up to 10 at a time.
- Results: score, history, explanations, and source links.

The app stores scores and settings on device. Banner ads use Google Mobile Ads without personalized ads or App Tracking Transparency. This is educational wine content. Please follow local drinking-age laws.

Support: https://www.givetex.org/apps/winequiz/support/
Privacy: https://www.givetex.org/apps/winequiz/privacy/

---

## App Privacy（栄養ラベル）チェックリスト

アプリ独自のアカウント、解析SDK、課金はありません。成績は端末内のみです。広告SDKの通信があるため、App Store Connect では次を申告してください。最終判断は AdMob の最新開示と実機確認に合わせてください。

| データ種別 | 収集 | 用途の目安 | ユーザーに紐づく | トラッキング |
|---|---|---|---|---|
| 位置情報（おおよその地域） | あり（広告SDKがIPから推定する場合） | 広告 / 分析 | する場合あり | いいえ（ATT未使用・非パーソナライズ） |
| 識別子（デバイスID等） | あり（広告SDK） | 広告 / 不正防止 | する場合あり | いいえ |
| 使用状況データ（広告の表示・操作） | あり（広告SDK） | 広告 / 分析 | する場合あり | いいえ |
| 診断（クラッシュ、パフォーマンス） | あり（広告SDK） | 分析 / アプリの機能 | する場合あり | いいえ |
| 連絡先情報・連絡先・健康・財務・写真 等 | なし | — | — | — |
| アプリ独自の成績・設定 | 端末内のみ。開発者は収集しない | — | — | — |

補足：
- `NSPrivacyTracking` = false
- ATT ダイアログは出さない（`NSUserTrackingUsageDescription` なし）
- Publisher First-Party ID 無効、各広告リクエストで `npa=1`
- UMP 同意フォームあり。必要な地域では設定から選択変更可
- `PrivacyInfo.xcprivacy`：UserDefaults（理由 `CA92.1`）。アプリ本体が使う Required Reason API はこれのみ
- `ITSAppUsesNonExemptEncryption` = NO

---

## 年齢制限（Age Rating）

本アプリは飲酒を推奨せず、品種・産地・醸造・表示ルールなどの**教育目的**でワインに触れます。アプリ内に「お酒は20歳になってから」と表示しています。

App Store Connect の年齢制限アンケートでは、次を推奨します。

- **Alcohol, Tobacco, or Drug Use or References：Infrequent/Mild**
- 想定レーティング：**12+**（地域により 13+ になる場合あり）
- ビール雑学クイズと同様に、ストア説明で「お酒に関する内容を含む」と明記する
- 審査や地域レーティングでより厳しく見られる場合は **17+** も想定し、説明文・スクリーンショット・アプリ内注意書きを一致させる

Mature / Unrestricted Web Access / Gambling などは該当しません。

---

## App Review メモ（審査担当向け）

```
ワイン雑学クイズ 1.0.0 は、ワインの品種・産地・醸造を学ぶ日本語の4択クイズです。ログインは不要です。

確認手順:
1. 起動後、ホームの「クイズをはじめる」で10問クイズが始まります。
2. 選択肢をタップすると正誤と解説・出典が表示され、「次へ」で進みます。
3. 「今日の1問」「間違えた問題を復習」はホームから利用できます。復習対象がないときはボタンが無効です。
4. 右上の設定から効果音・触覚、成績リセット、サポート、プライバシーポリシーを開けます。

広告:
- 起動時に Google UMP の同意確認を行う場合があります。拒否してもクイズは利用できます。
- バナーはクイズ画面下部のみです。ATT は要求しません。非パーソナライズ広告です。
- Debug ビルドは Google 公式テスト広告、Release / App Store ビルドは本番広告ユニットを使います。

年齢:
- 教育目的のワイン参照があります。アプリ内に「お酒は20歳になってから」と表示しています。
- 年齢制限アンケートでは Alcohol: Infrequent/Mild を想定しています。

連絡先: サポートページ https://www.givetex.org/apps/winequiz/support/
プライバシー: https://www.givetex.org/apps/winequiz/privacy/
```

デモアカウント：不要

---

## 広告ID（Mac / 提出前の確認）

本番へ差し替える作業は、Release 構成では不要です。取り違え防止のため一覧します。

| 用途 | ID | 使う構成 |
|---|---|---|
| AdMob アプリID | `ca-app-pub-4859622277330192~6128100000` | Debug / Release 共通（UMP用） |
| 本番バナー | `ca-app-pub-4859622277330192/3016344791` | **Release のみ**（提出ビルド） |
| Google 公式テストバナー | `ca-app-pub-3940256099942544/2934735716` | **Debug のみ**。提出アーカイブでは使わない |

Mac で Archive するときは Scheme の Archive が Release であることを確認してください。Debug のまま実機確認するとテスト広告が出ます。

ATT：未使用。SKAdNetwork ID は Google 公開リスト（cstr6suwn9 ほか計50件）を Info.plist に設定済みです。

---

## スクリーンショット案

- ホーム（成績・通常開始・今日の1問・復習）
- クイズ（進行バー・制限時間・4択）
- 解説カード（正解・解説・出典）
- 結果（正答率・履歴・シェア）
- 設定（サポートとプライバシー）

実機またはシミュレータで撮り直してください。リポジトリ内の既存スクリーンショットは品質向上前の画面です。
