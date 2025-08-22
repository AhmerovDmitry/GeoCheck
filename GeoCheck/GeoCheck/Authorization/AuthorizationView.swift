//
//  AuthorizationView.swift
//  GeoCheck
//
//  Created by Dmitriy on 18.08.2025.
//

import SwiftUI

struct AuthorizationView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var errorMessage: String?
    @State private var isLoading = false
    
    @EnvironmentObject private var authService: AuthService
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Text("Войти")
                    .font(.largeTitle)
                    .bold()
                
                TextField("Email", text: $email)
                    .textInputAutocapitalization(.never)
                    .keyboardType(.emailAddress)
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                
                SecureField("Пароль", text: $password)
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                
                if let errorMessage {
                    Text(errorMessage)
                        .foregroundStyle(.red)
                        .font(.footnote)
                }
                
                Button(action: login) {
                    HStack {
                        if isLoading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                .scaleEffect(0.8)
                        }
                        Text("Войти")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundStyle(.white)
                    .cornerRadius(10)
                }
                .disabled(isLoading)
                
                NavigationLink("Создать аккаунт", destination: RegisterView())
                    .font(.footnote)
                    .padding(.top, 10)
                
                Spacer()
            }
            .padding()
            .toolbar(.hidden)
        }
    }
    
    @MainActor
    func login() {
        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Заполни все поля"
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        // Копируем данные перед передачей в асинхронный контекст
        let emailCopy = email
        let passwordCopy = password
        
        Task {
            do {
                let _ = try await authService.login(email: emailCopy, password: passwordCopy)
                // Успешный вход автоматически обновит состояние в GeoCheckApp
            } catch {
                errorMessage = error.localizedDescription
            }
            isLoading = false
        }
    }
}

#Preview {
    AuthorizationView()
        .environmentObject(AuthService())
}
