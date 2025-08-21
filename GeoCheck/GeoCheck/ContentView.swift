//
//  ContentView.swift
//  GeoCheck
//
//  Created by Dmitriy on 18.08.2025.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var authService: AuthService
    
    var body: some View {
        if authService.isAuthenticated {
            MainAppView()
        } else {
            AuthorizationView()
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AuthService())
}
