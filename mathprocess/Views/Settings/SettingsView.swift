import SwiftUI

struct SettingsView: View {
    @Environment(ProgressStore.self) private var store
    @State private var showResetAlert = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: TKSpacing.lg) {
                    timeCard
                    lifestyleCard
                    aboutCard
                    dangerCard
                }
                .padding(.horizontal, TKSpacing.md)
                .padding(.top, TKSpacing.md)
                .padding(.bottom, TKSpacing.xl)
            }
            .background(TKColor.background.ignoresSafeArea())
            .navigationTitle("設定")
        }
        .alert("最初からやり直しますか？", isPresented: $showResetAlert) {
            Button("やり直す", role: .destructive) { store.resetAll() }
            Button("キャンセル", role: .cancel) {}
        } message: {
            Text("学習記録とふくしゅう箱もリセットされます。")
        }
    }

    private var timeCard: some View {
        SectionCard("1日に使えそうな時間") {
            Picker("", selection: bind(\.dailyTime)) {
                ForEach(DailyTime.allCases) { t in
                    Text(t.label).tag(t)
                }
            }
            .pickerStyle(.segmented)
        }
    }

    private var lifestyleCard: some View {
        SectionCard("生活スタイル") {
            VStack(spacing: TKSpacing.xs) {
                ForEach(Lifestyle.allCases) { l in
                    Button {
                        store.profile.lifestyle = l
                        store.save()
                    } label: {
                        HStack {
                            Text(l.rawValue)
                                .foregroundStyle(TKColor.textPrimary)
                            Spacer()
                            if store.profile.lifestyle == l {
                                Image(systemName: "checkmark")
                                    .foregroundStyle(TKColor.accent)
                            }
                        }
                        .padding(.vertical, 6)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private var aboutCard: some View {
        SectionCard("このアプリについて") {
            VStack(alignment: .leading, spacing: TKSpacing.sm) {
                Text("解け√ルート 1.0")
                    .foregroundStyle(TKColor.textPrimary)
                Text("解けないを、解けるルートに変える。")
                    .font(TKType.caption)
                    .foregroundStyle(TKColor.textSecondary)
                Text("学習記録は端末の中にだけ保存されます。アカウント登録はありません。")
                    .font(TKType.caption)
                    .foregroundStyle(TKColor.textSecondary)

                Link(destination: AppLinks.support) {
                    aboutLinkRow("サポート", systemImage: "questionmark.circle")
                }
                Link(destination: AppLinks.privacy) {
                    aboutLinkRow("プライバシーポリシー", systemImage: "hand.raised")
                }
            }
        }
    }

    private func aboutLinkRow(_ title: String, systemImage: String) -> some View {
        HStack {
            Image(systemName: systemImage)
                .foregroundStyle(TKColor.accent)
            Text(title)
                .foregroundStyle(TKColor.textPrimary)
            Spacer()
            Image(systemName: "arrow.up.right")
                .font(TKType.caption)
                .foregroundStyle(TKColor.textTertiary)
        }
        .padding(.vertical, 4)
    }

    private var dangerCard: some View {
        SectionCard {
            Button {
                showResetAlert = true
            } label: {
                Text("最初からやり直す")
                    .foregroundStyle(TKColor.warm)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .buttonStyle(.plain)
        }
    }

    private func bind<T>(_ keyPath: WritableKeyPath<UserProfile, T>) -> Binding<T> {
        Binding(
            get: { store.profile[keyPath: keyPath] },
            set: { newValue in
                store.profile[keyPath: keyPath] = newValue
                store.save()
            }
        )
    }
}
