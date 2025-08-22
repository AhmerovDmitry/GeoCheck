//
//  GeoCheckApp.swift
//  GeoCheck
//
//  Created by Dmitriy on 18.08.2025.
//

import SwiftUI

@main
struct GeoCheckApp: App {
    @StateObject private var authService = AuthService()

    var body: some Scene {
        WindowGroup {
            if authService.isAuthenticated {
                MainAppView()
                    .environmentObject(authService)
            } else {
                AuthorizationView()
                    .environmentObject(authService)
            }
        }
    }
}
