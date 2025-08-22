//
//  AuthService.swift
//  GeoCheck
//
//  Created by Dmitriy on 18.08.2025.
//

import Foundation

// MARK: - Request model

/// Модель запроса на сервер
struct LoginRequest: Codable, Sendable {

    /// Электронная почта
    let email: String

    /// Пароль
    let password: String
}

// MARK: - Response model

/// Модель ответа сервера
struct LoginResponse: Codable, Sendable {

    /// Идентификатор пользователя
    let id: UUID

    /// Электронная почта
    let email: String

    /// Имя пользователя
    let username: String

    /// Токен пользователя
    let token: String
}

// MARK: - AuthError

/// Ошибки сервера
enum AuthError: LocalizedError, Sendable {

    /// Ошибка пользовательских данных
    case invalidCredentials

    var errorDescription: String? {
        switch self {
        case .invalidCredentials:
            return "Неверный email или пароль"
        }
    }
}

// MARK: - Auth Service

/// Сервис авторизации
@MainActor final class AuthService: ObservableObject {

    @Published private(set) var currentUser: LoginResponse?

    var isAuthenticated: Bool {
        currentUser != nil
    }

    /// Метод авторизации
    /// - Parameters:
    ///   - email: электронная почта
    ///   - password: пароль
    /// - Returns: модель ответа / ошибка
    func login(email: String, password: String) async throws -> LoginResponse {
        try await Task.sleep(for: .seconds(1))

        if email == "test@test.com" && password == "123456" {
            let response = LoginResponse(
                id: UUID(),
                email: email,
                username: "TestUser",
                token: "mock-token-123"
            )
            currentUser = response
            return response
        } else {
            throw AuthError.invalidCredentials
        }
    }

    /// Метод выхода из аккаунта
    func logout() {
        currentUser = nil
    }
}
