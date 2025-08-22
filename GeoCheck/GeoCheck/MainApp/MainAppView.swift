//
//  MainAppView.swift
//  GeoCheck
//
//  Created by Dmitriy on 18.08.2025.
//

import SwiftUI

struct MainAppView: View {
    @EnvironmentObject private var authService: AuthService
    @State private var showingLogoutAlert = false
    
    var body: some View {
        NavigationView {
            Text("Добро пожаловать в GeoCheck 🚴‍♂️📍")
                .font(.title2)
                .multilineTextAlignment(.center)
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Выйти") {
                            showingLogoutAlert = true
                        }
                        .foregroundStyle(.red)
                    }
                }
                .alert("Выйти из аккаунта?", isPresented: $showingLogoutAlert) {
                    Button("Отмена", role: .cancel) { }
                    Button("Выйти", role: .destructive) {
                        authService.logout()
                    }
                } message: {
                    Text("Вы уверены, что хотите выйти из аккаунта?")
                }
        }
    }
}

#Preview {
    MainAppView()
        .environmentObject(AuthService())
}
