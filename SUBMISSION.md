# 解け√ルート (mathprocess) — App Store 提出手順

対象ブランチ: この提出準備ブランチ。ベースは `claude/submission-prep`。  
この Linux 環境では Xcode ビルドができないため、**最終確認と Archive は Mac で行ってください。**

## この準備で入れたもの
- 本番アプリアイコン（1024×1024、透過なし RGB）
- デプロイターゲットを iOS 17.0 に変更
- 表示言語を日本語に変更
- 仮の広告枠と、購入なしで広告を消すボタンを削除（1.0 は広告なし・課金なし）
- 設定画面にサポート / プライバシーポリシーへのリンクを追加
- `AppStore_Metadata.md` にストア掲載文と審査メモを用意

## Mac / Xcode で残っている作業

1. リポジトリを取得する  
   `git fetch && git checkout cursor/app-store-release-e63e`  
   （PR マージ後なら、マージ先ブランチを checkout）
2. `open mathprocess.xcodeproj`
3. Signing & Capabilities で Team `7R927F3U4V` と Bundle ID `com.fumiakiMogi777.mathprocess` を確認する
4. 実機またはシミュレータ（iOS 17 以降）で起動する
5. 確認すること
   - 初回: オンボーディング → ルート診断 5問 → ホーム
   - 単元一覧に 正負の数 / 文字式 / 一次方程式 / 一次関数 / 二次方程式 が出る
   - 問題の選択肢、ヒント、解説、特訓、ふくしゅう箱
   - 設定のサポート / プライバシーポリシーが Safari で開く
   - アプリを終了して開き直し、進捗が残る
   - iPhone と iPad の両方で表示が崩れない
   - ホーム画面アイコンが本番アイコンになっている
6. Product > Archive → Distribute App → App Store Connect
7. App Store Connect でアプリを登録し、`AppStore_Metadata.md` の文言・URL・プライバシー申告を入れる
8. iPhone 6.9 インチと iPad 13 インチのスクリーンショットを撮って登録する
9. 審査に出す（このリポジトリ側でマージはしない）

## 広告について
1.0 に AdMob は入っていません。差し替えるテスト広告 ID はありません。

## 識別情報
- 表示名: 解け√ルート
- Bundle ID: `com.fumiakiMogi777.mathprocess`
- バージョン: 1.0 / ビルド 1
- サポート: https://www.givetex.org/apps/tokeroot/support/
- プライバシー: https://www.givetex.org/apps/tokeroot/privacy/
