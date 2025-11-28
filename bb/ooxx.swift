//
//  ooxx.swift
//  bb
//
//  Created by 114-1iosClassStudent01 on 2025/12/12.
//
import SwiftUI

struct ooxx: View {
   
    @State private var board: [String] = Array(repeating: "", count: 9)
   
    @State private var isXTurn = true
    
    var body: some View {
        VStack {
            Text(isXTurn ? "輪到 X" : "輪到 O")
                .font(.title)
                .padding()
            
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 10) {
                ForEach(0..<9) { i in
                    ZStack {
                        Rectangle()
                            .foregroundColor(.blue.opacity(0.2))
                            .cornerRadius(10)
                            .frame(height: 100)
                        
                        Text(board[i])
                            .font(.system(size: 50, weight: .bold))
                            .foregroundColor(board[i] == "X" ? .red : .green)
                    }
                    .onTapGesture {
                        if board[i] == "" {
                            board[i] = isXTurn ? "X" : "O"
                            isXTurn.toggle()
                        }
                    }
                }
            }
            .padding()
            
            Button("重置遊戲") {
                playClick()
                board = Array(repeating: "", count: 9)
                isXTurn = true
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
        }
    }
    
}

#Preview {
    ooxx()
}


