# 解け√ルート (mathprocess) — 申請前チェック

状態: 申請直前の準備まで（2026-12-24, Claude）。**このブランチはまだXcodeでビルドしていません。**

## このブランチで直したこと
- 単元一覧で「準備中」の単元（16単元中11）を 1.0 では表示しないように変更（審査で未完成とみなされやすいため。units.json で available にすれば出ます）
- 仮アプリアイコン（1024px）と PrivacyInfo.xcprivacy（UserDefaults 利用の申告つき）を追加
- 表示名「解け√ルート」・カテゴリ教育・暗号化申告 NO を追加

## Xcodeでのビルド手順
1. `git clone https://github.com/Ben-Kei-create/mathprocess.git && cd mathprocess && git checkout claude/submission-prep`（既にあるなら `git fetch && git checkout claude/submission-prep`）
2. Xcodeで直接開けます（XcodeGen不要）
3. `open mathprocess.xcodeproj` → 実機かシミュレータで起動確認
4. 確認点：
- 中1 正負の数・文字式・一次方程式、中2 一次関数、中3 二次方程式の5単元が並ぶか
- ヒント・つまずき分析・解説の流れ
- 進捗が再起動後も残るか
- iPadでの表示（iPad対応ONのため、iPadのスクリーンショットも必要）
5. Product > Archive → Distribute（バージョン 1.0 / ビルド 1、Bundle ID `com.fumiakiMogi777.mathprocess`）

## 本人の作業として残っているもの
- App Store Connect でアプリ登録（Bundle ID 上記）
- サポート・プライバシーURL（GiveTeX に /apps/tokeroot/ のページ案を別ブランチで用意、公開は確認後）
- iPhone 6.9インチと iPad 13インチのスクリーンショット
- アイコンは仮（絵文字ベース）
- Appのプライバシー：データ収集なし
