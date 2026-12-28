import Combine
import SwiftUI

struct HomeView: View {
    let questionCount: Int
    let reviewCount: Int
    let startQuiz: () -> Void
    let startReview: () -> Void
    let startDaily: () -> Void
    @Environment(GameStore.self) private var store
    @Environment(\.scenePhase) private var scenePhase
    @State private var showSettings = false
    @State private var today = Date.now
    private var dailyCompleted: Bool { store.isDailyCompleted(on: today) }

    var body: some View {
        ZStack(alignment: .top) {
            WineBackdrop()
            WineTheme.red.frame(height: 268)
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    hero
                    VStack(alignment: .leading, spacing: 22) {
                        stats
                        VStack(alignment: .leading, spacing: 8) {
                            Text("次の10問に挑戦")
                                .font(.system(.largeTitle, design: .rounded, weight: .bold))
                            Text("品種も産地も、クイズで楽しく。")
                                .font(.subheadline)
                                .foregroundStyle(WineTheme.muted)
                        }
                        Button {
                            SoundPlayer.playSelect()
                            startQuiz()
                        } label: {
                            HStack {
                                Text("クイズをはじめる")
                                Spacer()
                                Image(systemName: "chevron.right")
                            }
                            .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(WinePrimaryButtonStyle())
                        .accessibilityIdentifier("start_quiz_button")

                        VStack(spacing: 12) {
                            menuRow(
                                title: dailyCompleted ? "今日の1問（挑戦済み）" : "今日の1問",
                                subtitle: dailyCompleted ? "また明日、新しい知識に出会おう。" : "毎日1問、ワインの知識を深めよう。",
                                symbol: dailyCompleted ? "checkmark" : "text.book.closed",
                                enabled: !dailyCompleted,
                                action: startDaily
                            )
                            .accessibilityIdentifier("daily_quiz_button")

                            menuRow(
                                title: reviewCount > 0 ? "間違えた問題を復習（\(reviewCount)問）" : "間違えた問題を復習",
                                subtitle: reviewCount > 0 ? "苦手な問題をもう一度解こう。" : "間違えた問題がここに集まります。",
                                symbol: "arrow.counterclockwise",
                                enabled: reviewCount > 0,
                                action: startReview
                            )
                            .accessibilityIdentifier("review_quiz_button")
                        }

                        VStack(spacing: 6) {
                            Text("全\(questionCount)問 · 初級・中級・上級 · 1回10問")
                            Text("お酒は20歳になってから。")
                        }
                        .font(.caption)
                        .foregroundStyle(WineTheme.muted)
                        .frame(maxWidth: .infinity)
                        .padding(.top, 4)
                    }
                    .padding(24)
                    .background(WineTheme.ivory)
                }
            }
            .scrollIndicators(.hidden)
        }
        .foregroundStyle(WineTheme.plum)
        .toolbar(.hidden, for: .navigationBar)
        .sheet(isPresented: $showSettings) { SettingsView() }
        .onChange(of: scenePhase) { _, phase in if phase == .active { today = .now } }
        .onReceive(Timer.publish(every: 30, on: .main, in: .common).autoconnect()) { today = $0 }
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("知るほど、おいしい。")
                    .font(.subheadline.weight(.semibold))
                    .tracking(2)
                Spacer()
                Button { showSettings = true } label: {
                    Image(systemName: "gearshape")
                        .font(.title3)
                        .foregroundStyle(WineTheme.red)
                        .frame(width: 44, height: 44)
                        .background(WineTheme.heroIvory, in: Circle())
                }
                .accessibilityLabel("設定")
                .accessibilityIdentifier("settings_button")
            }
            Text("ワイン雑学クイズ")
                .font(.system(.largeTitle, design: .rounded, weight: .bold))
                .fixedSize(horizontal: false, vertical: true)
            HStack(alignment: .bottom) {
                Text("ひとくちの知識が、\n次の一杯を豊かに。")
                    .font(.subheadline)
                    .lineSpacing(5)
                Spacer()
                WineGlassMark().frame(width: 94, height: 118)
            }
        }
        .foregroundStyle(WineTheme.heroIvory)
        .padding(24)
        .background(
            LinearGradient(
                colors: [WineTheme.red, Color(red: 0.42, green: 0.13, blue: 0.22)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
    }

    private var stats: some View {
        HStack(spacing: 0) {
            stat("ハイスコア", value: "\(store.highScore)/10", symbol: "trophy.fill")
            Divider().overlay(WineTheme.hairline)
            stat("累計正答率", value: store.accuracyPercent.map { "\($0)%" } ?? "—", symbol: "chart.bar.fill")
            Divider().overlay(WineTheme.hairline)
            stat("挑戦回数", value: "\(store.gamesPlayed)", symbol: "flag.fill")
        }
        .padding(.vertical, 14)
        .padding(.horizontal, 8)
        .background(WineTheme.card, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(WineTheme.hairline, lineWidth: 1)
        }
    }

    private func stat(_ title: String, value: String, symbol: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Label {
                Text(title).foregroundStyle(WineTheme.muted)
            } icon: {
                Image(systemName: symbol).foregroundStyle(WineTheme.gold)
            }
            .font(.caption)
            Text(value)
                .font(.system(.title2, design: .rounded, weight: .bold))
                .monospacedDigit()
                .foregroundStyle(WineTheme.plum)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 10)
        .accessibilityElement(children: .combine)
    }

    private func menuRow(title: String, subtitle: String, symbol: String, enabled: Bool, action: @escaping () -> Void) -> some View {
        Button {
            SoundPlayer.playSelect()
            action()
        } label: {
            HStack(spacing: 12) {
                Image(systemName: symbol)
                    .font(.title3)
                    .foregroundStyle(WineTheme.red)
                    .frame(width: 44, height: 44)
                    .background(WineTheme.rose, in: Circle())
                VStack(alignment: .leading, spacing: 6) {
                    Text(title).font(.headline)
                    Text(subtitle).font(.caption).foregroundStyle(WineTheme.muted)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                Image(systemName: "chevron.right").foregroundStyle(WineTheme.gold)
            }
            .padding(16)
            .background(WineTheme.card, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(WineTheme.hairline, lineWidth: 1)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .disabled(!enabled)
        .opacity(enabled ? 1 : 0.62)
        .accessibilityHint(enabled ? "" : "現在は利用できません")
    }
}
