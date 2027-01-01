import SwiftUI

/// A few faces on top of each other, and how many more there are.
public struct WPFaceStack: View {
    private let faces: [WPFace]
    private let more: Int

    public init(_ faces: [WPFace], more: Int = 0) {
        self.faces = faces
        self.more = more
    }

    public var body: some View {
        HStack(spacing: WPSpace.small) {
            HStack(spacing: -WPSpace.small) {
                ForEach(faces.indices, id: \.self) { place in
                    faces[place]
                }
            }
            if more > 0 {
                Text(verbatim: "+\(more)")
                    .wpText(.secondaryStrong)
                    .foregroundStyle(WPColor.ink.color)
                    .accessibilityLabel(Text("\(more) more", bundle: .module))
            }
        }
    }
}
