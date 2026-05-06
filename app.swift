import SwiftUI

@main
struct CounterApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .frame(minWidth: 300, minHeight: 160)
        }
    }
}

struct ContentView: View {
    @State private var count: Int = 0

    var body: some View {
        VStack(spacing: 16) {
            Text("Simple Counter")
                .font(.title)

            Text("\(count)")
                .font(.system(size: 64, weight: .bold, design: .rounded))
                .frame(minWidth: 120, minHeight: 80)

            HStack(spacing: 12) {
                Button("-") { count -= 1 }
                    .frame(width: 60, height: 36)

                Button("Reset") { count = 0 }
                    .frame(width: 70, height: 36)

                Button("+") { count += 1 }
                    .frame(width: 60, height: 36)
            }
        }
        .padding(20)
    }
}