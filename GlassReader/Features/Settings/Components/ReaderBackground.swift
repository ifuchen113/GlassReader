import SwiftUI

enum BackdropStyle: String, CaseIterable {
    case glass, black, white, gray, ivory, red, green, blue

    var title: LKey {
        switch self {
        case .glass: .glass
        case .black: .black
        case .white: .white
        case .gray: .gray
        case .ivory: .ivory
        case .red: .red
        case .green: .green
        case .blue: .blue
        }
    }

    var color: Color? {
        switch self {
        case .glass: nil
        case .black: .black
        case .white: .white
        case .gray: Color(white: 0.5)
        case .ivory: Color(red: 0.97, green: 0.94, blue: 0.85)
        case .red: Color(red: 1, green: 0, blue: 0)
        case .green: Color(red: 0, green: 1, blue: 0)
        case .blue: Color(red: 0, green: 0, blue: 1)
        }
    }
}

struct BackgroundSettings: View {
    @EnvironmentObject private var library: ReaderLibrary
    @AppStorage("backgroundStyle") private var selection = BackdropStyle.glass

    var body: some View {
        ViewSettingRow(title: library.t(.background)) {
            Menu {
                ForEach(BackdropStyle.allCases, id: \.self) { style in
                    Button {
                        selection = style
                    } label: {
                        if style == selection {
                            Label(library.t(style.title), systemImage: "checkmark")
                        } else {
                            Text(library.t(style.title))
                        }
                    }
                }
            } label: {
                Text(library.t(selection.title))
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.horizontal, 20)
                    .overlay(alignment: .leading) {
                        if let color = selection.color {
                            Circle().fill(color).frame(width: 12, height: 12)
                                .overlay(Circle().stroke(.secondary, lineWidth: 0.5))
                        } else {
                            Image(systemName: "circle.lefthalf.filled")
                        }
                    }
                    .overlay(alignment: .trailing) {
                        Image(systemName: "chevron.up.chevron.down")
                    }
                    .padding(.horizontal, 10)
                    .frame(width: sidebarSettingControlWidth, height: 28)
                    .background(.primary.opacity(0.08), in: RoundedRectangle(cornerRadius: 7))
            }
            .buttonStyle(.plain)
        }
    }
}
