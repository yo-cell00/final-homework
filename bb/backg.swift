//
//  backg.swift
//  bb
//
//  Created by 114-1iosClassStudent01 on 2025/12/6.
//

import SwiftUI

struct backg: View {
   @State private var  Animation = false
    var body: some View {
    LinearGradient(
        colors: Animation ? [Color(red: 229/255, green: 174/255, blue: 156/255), Color(red: 63/255, green: 132/255, blue: 177/255)] : [Color(red: 252/255, green: 174/255, blue: 197/255), Color(red: 185/255, green: 212/255, blue: 222/255)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    .ignoresSafeArea()
    .animation(.easeInOut(duration: 3).repeatForever(autoreverses: true),value: Animation)
    .onAppear
    {
        
        Animation = true
        }
    }
    }

#Preview {
    backg()
}
