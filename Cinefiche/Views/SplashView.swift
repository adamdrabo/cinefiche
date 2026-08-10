//
//  SplashView.swift
//  Cinefiche
//
//  Created by Drabo Adam Abdoul-Karim on 2026-08-06.
//

import SwiftUI

struct SplashView: View {
    
    @State private var isActive = false
    
    var body: some View {
        
        if isActive {
            ContentView()
        } else {
            ZStack {
                Color.black
                    .ignoresSafeArea()
                VStack {
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(.yellow, lineWidth: 4)
                            .frame(width: 100, height: 100)
                        
                        Circle()
                            .foregroundStyle(.yellow)
                            .frame(width: 25, height: 25)
                        
                    }
                    .padding(20)
                    
                    Text("CinéFiche")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                    
                    Text("Journal de visionnage")
                        .font(.title2)
                        .fontWeight(.thin)
                        .foregroundStyle(.gray)
                }
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 20) {
                    isActive = true
                }
            }
        }
            
    }
}

#Preview {
    SplashView()
}
