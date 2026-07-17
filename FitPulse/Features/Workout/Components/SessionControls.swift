import SwiftUI

struct SessionControls: View {
    let isPaused: Bool
    let stopAction: () -> Void
    let restartAction: () -> Void
    let nextAction: () -> Void

    var body: some View {

        HStack(spacing: 40) {
            
            
            Button(action: stopAction) {

                VStack(spacing: 10) {

                    Circle()
                        .fill(Color.red)
                        .frame(width: 70, height: 70)
                        .overlay(
                            Image(systemName: isPaused ? "pause.fill" : "play.fill")
                                .font(.title)
                                .foregroundStyle(.white)
                        )

                    Text(isPaused ? "PAUSE" : "RESUME")
                        .foregroundStyle(.red)
                        .font(.headline)

                }

            }
            Button(action: restartAction) {

                VStack(spacing: 10) {

                    Circle()
                        .stroke(Color.yellow, lineWidth: 3)
                        .frame(width: 70, height: 70)
                        .overlay(
                            Image(systemName: "arrow.clockwise")
                                .font(.title)
                                .foregroundStyle(.yellow)
                        )

                    Text("RESTART")
                        .foregroundStyle(.yellow)
                        .font(.headline)

                }

            }

            Button(action: nextAction) {

                VStack(spacing: 10) {

                    Circle()
                        .stroke(Color.green, lineWidth: 3)
                        .frame(width: 70, height: 70)
                        .overlay(
                            Image(systemName: "forward.end.fill")
                                .font(.title)
                                .foregroundStyle(.green)
                        )

                    Text("NEXT")
                        .foregroundStyle(.green)
                        .font(.headline)

                }

            }

        }

    }

}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        SessionControls(
            isPaused: true, stopAction: {},
            restartAction: {},
            nextAction: {}
        )
    }
}
