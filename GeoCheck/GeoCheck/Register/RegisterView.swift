//
//  RegisterView.swift
//  GeoCheck
//
//  Created by Dmitriy on 18.08.2025.
//

import SwiftUI

struct RegisterView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var username = ""
    @State private var errorMessage: String?
    @State private var isLoading = false
    
    @EnvironmentObject private var authService: AuthService
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Text("Создать аккаунт")
                    .font(.largeTitle)
                    .bold()
                
                TextField("Имя пользователя", text: $username)
                    .textInputAutocapitalization(.never)
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                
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
                
                SecureField("Подтвердите пароль", text: $confirmPassword)
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                
                if let errorMessage {
                    Text(errorMessage)
                        .foregroundStyle(.red)
                        .font(.footnote)
                }
                
                Button(action: register) {
                    HStack {
                        if isLoading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                .scaleEffect(0.8)
                        }
                        Text("Создать аккаунт")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .foregroundStyle(.white)
                    .cornerRadius(10)
                }
                .disabled(isLoading)
                
                Spacer()
            }
            .padding()
            .navigationTitle("Регистрация")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    @MainActor
    func register() {
        guard !email.isEmpty, !password.isEmpty, !username.isEmpty else {
            errorMessage = "Заполни все поля"
            return
        }
        
        guard password == confirmPassword else {
            errorMessage = "Пароли не совпадают"
            return
        }
        
        guard password.count >= 6 else {
            errorMessage = "Пароль должен содержать минимум 6 символов"
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        // 🔥 Пока просто симулируем регистрацию
        Task {
            try await Task.sleep(for: .seconds(1))
            // После успешной регистрации можно автоматически войти в систему
            // или показать сообщение об успехе
            isLoading = false
        }
    }
}

#Preview {
    RegisterView()
        .environmentObject(AuthService())
}
