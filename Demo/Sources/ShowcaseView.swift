import SwiftUI
import FlowMotion

/// Showcase used for the README GIF.
///
/// Everything animates on a timer rather than on tap, so a screen recording captures the motion
/// without needing simulated gestures — and so the spring presets can be compared side by side
/// travelling the same distance at the same moment.
struct ShowcaseView: View {
    @State private var out = false

    private let presets: [(String, Animation)] = [
        ("flowSnappy", .flowSnappy),
        ("flowSmooth", .flowSmooth),
        ("flowBouncy", .flowBouncy),
        ("flowGentle", .flowGentle),
        ("flowHero",   .flowHero),
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 22) {

            header("Spring presets", "Same distance, same instant — different physics")

            VStack(spacing: 14) {
                ForEach(presets, id: \.0) { name, animation in
                    presetRow(name: name, animation: animation)
                }
            }

            header("flowShimmer", "Skeleton loading state")
            VStack(alignment: .leading, spacing: 8) {
                shimmerBar(width: 260)
                shimmerBar(width: 190)
                shimmerBar(width: 225)
            }

            header("flowPulse", "Attention without a timer of your own")
            HStack(spacing: 14) {
                Text("LIVE")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 7)
                    .background(Color.red, in: Capsule())
                    .flowPulse(scale: 1.14, duration: 0.85)

                Text("3 new")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 7)
                    .background(Color.accentColor, in: Capsule())
                    .flowPulse(scale: 1.09, duration: 1.2)
            }

            Spacer(minLength: 0)
        }
        .padding(22)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(Color(.systemGroupedBackground))
        .task {
            // Drive the presets back and forth forever.
            while !Task.isCancelled {
                try? await Task.sleep(for: .seconds(1.4))
                out.toggle()
            }
        }
    }

    private func presetRow(name: String, animation: Animation) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(name)
                .font(.system(size: 11, weight: .medium, design: .monospaced))
                .foregroundStyle(.secondary)
            GeometryReader { geo in
                Circle()
                    .fill(
                        LinearGradient(colors: [Color(red: 0.37, green: 0.36, blue: 0.90),
                                                Color(red: 0.18, green: 0.61, blue: 0.89)],
                                       startPoint: .top, endPoint: .bottom)
                    )
                    .frame(width: 26, height: 26)
                    .offset(x: out ? geo.size.width - 26 : 0)
                    .animation(animation, value: out)
            }
            .frame(height: 26)
        }
    }

    private func shimmerBar(width: CGFloat) -> some View {
        RoundedRectangle(cornerRadius: 5)
            .fill(Color(.tertiarySystemFill))
            .frame(width: width, height: 13)
            .flowShimmer(active: true)
    }

    private func header(_ title: String, _ subtitle: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.system(.subheadline, design: .monospaced).weight(.semibold))
            Text(subtitle)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}
