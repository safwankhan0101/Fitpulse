


import SwiftUI

extension View {

    func maxWidth() -> some View {

        self.frame(maxWidth: .infinity)

    }

}

extension UIScreen {

    static let width = UIScreen.main.bounds.width

    static let height = UIScreen.main.bounds.height

    static var isSmall: Bool {

        width < 390

    }

    static var isPad: Bool {

        UIDevice.current.userInterfaceIdiom == .pad

    }

}
