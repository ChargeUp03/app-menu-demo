import SwiftUI

struct AboutSheet: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Thank you for checking out my first iOS app!")
                    Text("Created by Charge on Mac mini")
                    Text("Guidance on errors by Claude")
                    Link("Github ↗", destination: URL(string: "https://github.com/ChargeUp03/app-menu-demo")!)
                }
                .padding()
                .frame(maxWidth: 700)
            }
            .navigationTitle("Info & Credits")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(role: .close) { dismiss() }
                }
            }
        }
    }
}
