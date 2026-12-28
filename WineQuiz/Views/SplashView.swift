import SwiftUI

struct SplashView: View {
    let onFinish: () -> Void
    @State private var appeared = false

    var body: some View {
        ZStack {
            WineTheme.red.ignoresSafeArea()
            VStack(spacing: 20) {
                WineGlassMark()
                    .frame(width: 120, height: 150)
                    .scaleEffect(appeared ? 1 : 0.92)
                    .opacity(appeared ? 1 : 0)
                VStack(spacing: 8) {
                    Text("ワイン雑学クイズ")
                        .font(.system(.title, design: .rounded, weight: .bold))
                        .foregroundStyle(WineTheme.heroIvory)
                    Rectangle()
                        .fill(WineTheme.gold)
                        .frame(width: 48, height: 2)
                    Text("知るほど、おいしい。")
                        .font(.subheadline.weight(.semibold))
                        .tracking(1.6)
                        .foregroundStyle(WineTheme.heroIvory.opacity(0.88))
                }
                .opacity(appeared ? 1 : 0)
            }
        }
        .task {
            withAnimation(.easeOut(duration: 0.45)) { appeared = true }
            try? await Task.sleep(for: .milliseconds(720))
            guard !Task.isCancelled else { return }
            onFinish()
        }
    }
}
