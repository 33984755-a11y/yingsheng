import SwiftUI

/// The compact 应声 mark used in the menu bar and status rows.
/// Its deliberately simple geometry remains legible at 16–22 points.
struct YingshengLogoShape: Shape {
    func path(in rect: CGRect) -> Path {
        let w = rect.width
        let h = rect.height
        var path = Path()

        path.move(to: CGPoint(x: 0.30 * w, y: 0.10 * h))
        path.addCurve(
            to: CGPoint(x: 0.80 * w, y: 0.17 * h),
            control1: CGPoint(x: 0.48 * w, y: 0.08 * h),
            control2: CGPoint(x: 0.70 * w, y: 0.10 * h)
        )
        path.addCurve(
            to: CGPoint(x: 0.91 * w, y: 0.43 * h),
            control1: CGPoint(x: 0.88 * w, y: 0.22 * h),
            control2: CGPoint(x: 0.91 * w, y: 0.31 * h)
        )
        path.addLine(to: CGPoint(x: 0.91 * w, y: 0.73 * h))
        path.addCurve(
            to: CGPoint(x: 0.72 * w, y: 0.90 * h),
            control1: CGPoint(x: 0.91 * w, y: 0.86 * h),
            control2: CGPoint(x: 0.82 * w, y: 0.93 * h)
        )
        path.addCurve(
            to: CGPoint(x: 0.55 * w, y: 0.84 * h),
            control1: CGPoint(x: 0.64 * w, y: 0.89 * h),
            control2: CGPoint(x: 0.61 * w, y: 0.82 * h)
        )
        path.addCurve(
            to: CGPoint(x: 0.22 * w, y: 0.91 * h),
            control1: CGPoint(x: 0.44 * w, y: 0.91 * h),
            control2: CGPoint(x: 0.32 * w, y: 0.94 * h)
        )
        path.addCurve(
            to: CGPoint(x: 0.08 * w, y: 0.67 * h),
            control1: CGPoint(x: 0.11 * w, y: 0.87 * h),
            control2: CGPoint(x: 0.05 * w, y: 0.78 * h)
        )
        path.addCurve(
            to: CGPoint(x: 0.20 * w, y: 0.38 * h),
            control1: CGPoint(x: 0.05 * w, y: 0.54 * h),
            control2: CGPoint(x: 0.10 * w, y: 0.45 * h)
        )
        path.addCurve(
            to: CGPoint(x: 0.18 * w, y: 0.20 * h),
            control1: CGPoint(x: 0.12 * w, y: 0.33 * h),
            control2: CGPoint(x: 0.11 * w, y: 0.25 * h)
        )
        path.addCurve(
            to: CGPoint(x: 0.30 * w, y: 0.10 * h),
            control1: CGPoint(x: 0.20 * w, y: 0.14 * h),
            control2: CGPoint(x: 0.24 * w, y: 0.11 * h)
        )
        path.closeSubpath()
        return path
    }
}

struct YingshengMark: View {
    let filled: Bool

    var body: some View {
        GeometryReader { proxy in
            let lineWidth = max(1.2, proxy.size.width * 0.085)
            ZStack {
                if filled {
                    YingshengLogoShape().fill(.primary)
                } else {
                    YingshengLogoShape().stroke(.primary, lineWidth: lineWidth)
                }

                HStack(spacing: proxy.size.width * 0.10) {
                    Capsule()
                    Capsule()
                }
                .frame(width: proxy.size.width * 0.31, height: proxy.size.height * 0.27)
                .offset(x: proxy.size.width * 0.18, y: -proxy.size.height * 0.10)
                .foregroundStyle(filled ? Color(nsColor: .windowBackgroundColor) : .primary)
            }
        }
        .aspectRatio(1, contentMode: .fit)
        .accessibilityHidden(true)
    }
}

/// Standard template images are required for reliable registration with macOS menu
/// bar managers such as Ice. A pure custom SwiftUI label can be allocated a blank
/// status-item image even though its scene is alive.
@MainActor
enum YingshengMenuImages {
    static let outline = render(filled: false)
    static let filled = render(filled: true)

    private static func render(filled: Bool) -> NSImage {
        let renderer = ImageRenderer(
            content: YingshengMark(filled: filled)
                .frame(width: 18, height: 18)
                .foregroundStyle(Color.black)
        )
        renderer.scale = 2
        let image = renderer.nsImage ?? NSImage(size: NSSize(width: 18, height: 18))
        image.size = NSSize(width: 18, height: 18)
        image.isTemplate = true
        return image
    }
}
