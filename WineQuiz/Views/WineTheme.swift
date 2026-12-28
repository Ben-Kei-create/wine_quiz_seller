import SwiftUI
import UIKit

enum WineTheme {
    static let red = Color(red: 0.529, green: 0.176, blue: 0.275)
    static let gold = Color(red: 0.776, green: 0.631, blue: 0.420)
    static let success = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.49, green: 0.78, blue: 0.64, alpha: 1)
            : UIColor(red: 0.21, green: 0.40, blue: 0.34, alpha: 1)
    })

    static let ivory = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.102, green: 0.063, blue: 0.078, alpha: 1)
            : UIColor(red: 1.0, green: 0.976, blue: 0.933, alpha: 1)
    })

    static let plum = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.98, green: 0.95, blue: 0.91, alpha: 1)
            : UIColor(red: 0.239, green: 0.137, blue: 0.188, alpha: 1)
    })

    static let rose = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.227, green: 0.141, blue: 0.173, alpha: 1)
            : UIColor(red: 0.953, green: 0.898, blue: 0.910, alpha: 1)
    })

    static let card = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.165, green: 0.102, blue: 0.125, alpha: 1)
            : UIColor(red: 1.0, green: 0.992, blue: 0.976, alpha: 1)
    })

    static let hairline = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.776, green: 0.631, blue: 0.420, alpha: 0.28)
            : UIColor(red: 0.902, green: 0.843, blue: 0.851, alpha: 1)
    })

    static let muted = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.86, green: 0.78, blue: 0.74, alpha: 1)
            : UIColor(red: 0.239, green: 0.137, blue: 0.188, alpha: 0.72)
    })

    static let heroIvory = Color(red: 1.0, green: 0.976, blue: 0.933)
}

enum AppLinks {
    static let privacy = URL(string: "https://www.givetex.org/apps/winequiz/privacy/")!
    static let support = URL(string: "https://www.givetex.org/apps/winequiz/support/")!
    static let marketing = URL(string: "https://www.givetex.org/apps/winequiz/")!
    static let googlePrivacy = URL(string: "https://policies.google.com/privacy")!
}

struct WineBackdrop: View {
    var body: some View {
        LinearGradient(
            colors: [WineTheme.ivory, WineTheme.rose.opacity(0.55), WineTheme.ivory],
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()
    }
}

struct WinePanel<Content: View>: View {
    var cornerRadius: CGFloat = 20
    @ViewBuilder let content: () -> Content

    var body: some View {
        content()
            .padding(18)
            .background(WineTheme.card, in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(WineTheme.hairline, lineWidth: 1)
            }
            .shadow(color: WineTheme.red.opacity(0.06), radius: 12, y: 4)
    }
}

struct WineChip: View {
    let title: String
    let color: Color

    var body: some View {
        Text(title)
            .font(.caption.weight(.bold))
            .foregroundStyle(WineTheme.plum)
            .padding(.horizontal, 13)
            .padding(.vertical, 8)
            .background(color.opacity(0.22), in: Capsule())
            .overlay { Capsule().stroke(color.opacity(0.45), lineWidth: 1) }
    }
}

struct WinePrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline.bold())
            .foregroundStyle(.white)
            .padding(.horizontal, 20)
            .padding(.vertical, 18)
            .frame(minHeight: 56)
            .background(WineTheme.red, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(WineTheme.gold.opacity(0.35), lineWidth: 1)
            }
            .opacity(configuration.isPressed ? 0.82 : 1)
            .scaleEffect(configuration.isPressed ? 0.985 : 1)
            .animation(.easeOut(duration: 0.16), value: configuration.isPressed)
    }
}

struct WineSecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(WineTheme.red)
            .padding(.horizontal, 18)
            .padding(.vertical, 16)
            .frame(minHeight: 52)
            .background(WineTheme.rose, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(WineTheme.gold.opacity(0.28), lineWidth: 1)
            }
            .opacity(configuration.isPressed ? 0.75 : 1)
            .animation(.easeOut(duration: 0.16), value: configuration.isPressed)
    }
}

struct WineGlassMark: View {
    var body: some View {
        Canvas { context, size in
            let transform = CGAffineTransform(scaleX: size.width / 120, y: size.height / 150)
            var bowl = Path()
            bowl.move(to: CGPoint(x: 22, y: 6))
            bowl.addQuadCurve(to: CGPoint(x: 98, y: 6), control: CGPoint(x: 60, y: 4))
            bowl.addCurve(to: CGPoint(x: 60, y: 108), control1: CGPoint(x: 130, y: 67), control2: CGPoint(x: 112, y: 103))
            bowl.addCurve(to: CGPoint(x: 22, y: 6), control1: CGPoint(x: 8, y: 103), control2: CGPoint(x: -10, y: 67))
            context.fill(bowl.applying(transform), with: .color(WineTheme.heroIvory))
            var wine = Path()
            wine.move(to: CGPoint(x: 12, y: 49))
            wine.addCurve(to: CGPoint(x: 108, y: 43), control1: CGPoint(x: 51, y: 68), control2: CGPoint(x: 70, y: 27))
            wine.addCurve(to: CGPoint(x: 60, y: 106), control1: CGPoint(x: 119, y: 87), control2: CGPoint(x: 91, y: 106))
            wine.addCurve(to: CGPoint(x: 12, y: 49), control1: CGPoint(x: 24, y: 106), control2: CGPoint(x: 4, y: 83))
            context.fill(wine.applying(transform), with: .color(WineTheme.red))
            var facet = Path()
            facet.move(to: CGPoint(x: 89, y: 40))
            facet.addQuadCurve(to: CGPoint(x: 108, y: 43), control: CGPoint(x: 100, y: 40))
            facet.addCurve(to: CGPoint(x: 60, y: 106), control1: CGPoint(x: 119, y: 87), control2: CGPoint(x: 91, y: 106))
            facet.addQuadCurve(to: CGPoint(x: 89, y: 40), control: CGPoint(x: 73, y: 100))
            context.fill(facet.applying(transform), with: .color(Color(red: 0.239, green: 0.137, blue: 0.188).opacity(0.65)))
            var stem = Path(roundedRect: CGRect(x: 54, y: 103, width: 12, height: 32), cornerRadius: 5)
            stem.addEllipse(in: CGRect(x: 27, y: 131, width: 66, height: 12))
            context.fill(stem.applying(transform), with: .color(WineTheme.heroIvory))
        }
        .accessibilityHidden(true)
    }
}
