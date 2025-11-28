//
//  jay.swift
//  lbj
//
//  Created by 114-1iosClassStudent01 on 2025/10/26.
//

import SwiftUI

struct jay: View {
    
    var onBack: (() -> Void)?
    
    struct Idol {
        let name: String
        let coverImage: String
        let description: String
        let dex: String
    }
    private let idols =  [
        Idol(
            name: "月城 雪音",
            coverImage: "mi",
            description: "簡介：\n你的青梅竹馬，也是你幼兒園開始一直以來的同桌，又是你的對面鄰居。\n興趣：\n莫名的喜歡觀看體育賽事完全看不懂也無所謂。\n喜歡的食物：\n餅乾、餅乾、餅乾、餅乾、餅乾、餅乾、餅乾、餅乾、餅乾\n喜歡的飲料：\n你的特調\n題外話：\n完全不知道特調是菜單上沒有的\n身高：完美的170cm\n體重：和特調的甜美程度一樣令人滿意。",dex:""
            
        ),
    ]
    
    var body: some View {
        ZStack {
            backg()
            ScrollView{
                
                ZStack {
                    
                    jaymon(pc: idols[0].coverImage,mon: idols[0].description,nm: idols[0].name,dex: idols[0].dex)
                    
                    
                    
                    
                    
                }
            }
        }
    }
}
struct jaymon: View {
    let pc: String
    let mon: String
    let nm: String
    let dex: String
    var body: some View {
        
        VStack(spacing: 40){
            Image(.ttt)
                .resizable()
                .scaledToFit()
                .scaleEffect(5)
                
        }.padding(.top,150)
        
         
           
            
            VStack(spacing: 10){
                Spacer()
                
                Text(nm)
                    .font(.system(size: 48, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .shadow(color: .black.opacity(0.3), radius: 3, x: 0, y: 2)
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Rectangle().cornerRadius(30).glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5).overlay(
                        Color.white.opacity(0.2).cornerRadius(30)
                        
                            .overlay(
                                RoundedRectangle(cornerRadius: 30)
                                    .stroke(Color.white.opacity(0.08), lineWidth: 1)
                            )
                    )).padding(.top,300)
               
                Text(mon)
                    .font(.system(size: 24, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .shadow(color: .black.opacity(0.3), radius: 3, x: 0, y: 2)
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Rectangle().cornerRadius(30).glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5).overlay(
                        Color.white.opacity(0.2).cornerRadius(30)
                            .overlay(
                                RoundedRectangle(cornerRadius: 30)
                                    .stroke(Color.white.opacity(0.08), lineWidth: 1)
                            )
                    )).padding(5)
                
                
 
                }
            }
        }
        
    

#Preview {
    jay()
}
