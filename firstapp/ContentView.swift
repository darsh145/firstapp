import SwiftUI

struct ContentView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var rememberMe = false

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            VStack(spacing: 8) {
                Text("Welcome Back")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("Sign in to continue")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            VStack(spacing: 16) {
                TextField("Email", text: $email)
                    .autocorrectionDisabled()
                    .padding()
                    .background(Color.secondary.opacity(0.12))
                    .cornerRadius(12)

                SecureField("Password", text: $password)
                    .padding()
                    .background(Color.secondary.opacity(0.12))
                    .cornerRadius(12)

                Toggle("Remember me", isOn: $rememberMe)
            }

            Button("Log In") {
                // Handle login
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.yellow)
            .foregroundColor(.white)
            .cornerRadius(12)

            Button("Forgot password?") {
                // Handle password reset
            }
            .font(.footnote)

            Spacer()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
