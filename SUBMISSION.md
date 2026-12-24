# 解け√ルート（mathprocess / TokeRoot） — 申請前チェック

状態: 申請直前の準備まで（2026-12-24, Claude）。**このブランチはまだXcodeでビルドしていません。**

## このブランチで直したこと
- main ブランチ（TokeRoot、16単元中13単元に問題あり）を元に準備。既定ブランチ（claude/japanese-math-learning-app-v6QCk）は5月2日で止まった古い版なので使っていません
- 単元一覧で「準備中」の3単元（図形の証明・相似・三平方の定理）を 1.0 では表示しないように
- アプリアイコン（仮）と PrivacyInfo.xcprivacy（UserDefaults 利用の申告つき）を追加
- project.yml にチームID・暗号化申告 NO・カテゴリ教育・アイコン設定を追加、バージョンを 0.1 → 1.0.0

## Xcodeでのビルド手順
1. `git clone https://github.com/Ben-Kei-create/mathprocess.git && cd mathprocess && git checkout main`（既にあるなら `git fetch && git checkout main && git pull`）
2. brew install xcodegen（未導入なら）→ xcodegen generate
3. `open TokeRoot.xcodeproj` → 実機かシミュレータで起動確認
4. 確認点：
- 13単元が並び、各単元の問題が解けるか
- 手書きメモを写真に保存（初回に許可ダイアログ）
- 進捗が再起動後も残るか
- iPadでの表示（iPad対応ONのため、iPadのスクリーンショットも必要）
5. Product > Archive → Distribute（バージョン 1.0.0 / ビルド 1、Bundle ID `app.tokeroot.TokeRoot`）

## 本人の作業として残っているもの
- Bundle ID は main で設定されていた app.tokeroot.TokeRoot のまま。他のアプリに揃えるなら com.fumiakiMogi777.mathprocess に変更してから登録
- App Store Connect 登録・スクリーンショット（iPhone/iPad）
- サポート・プライバシーURL：GiveTeX の /apps/tokeroot/
- アイコンは仮
