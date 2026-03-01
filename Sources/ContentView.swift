import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = LocationViewModel()

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 16) {
                Group {
                    Text("Authorization")
                        .font(.headline)
                    Text(viewModel.authorizationText)
                        .font(.body)
                }

                Group {
                    Text("Latest Coordinate")
                        .font(.headline)
                    Text(viewModel.locationText)
                        .font(.body.monospaced())
                        .textSelection(.enabled)
                }

                if let errorText = viewModel.errorText {
                    Text("Error: \(errorText)")
                        .foregroundStyle(.red)
                }

                HStack(spacing: 12) {
                    Button("Request Permission") {
                        viewModel.requestAuthorization()
                    }
                    .buttonStyle(.borderedProminent)

                    Button("Fetch Location") {
                        viewModel.requestCurrentLocation()
                    }
                    .buttonStyle(.bordered)
                }

                Spacer()
            }
            .padding()
            .navigationTitle("Core Location Demo")
        }
    }
}

#Preview {
    ContentView()
}
