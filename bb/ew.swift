//
//  ew.swift
//  bb
//
//  Created by 114-1iosClassStudent01 on 2025/12/12.
//


import SwiftUI

struct ew: View {
   
    struct pa
    {
        let un : String
        let chen : [String]
        let picname : String
    }
    @State var schen : pa?
    let list : [pa] = [
        pa(un: "大吉", chen: ["多喝水"], picname: "火鍋"),
        pa(un: "吉", chen: ["多喝水"], picname: "快餐"),
        pa(un: "凶", chen: ["多喝水"], picname: "自助餐"),
        pa(un: "大凶", chen: ["多喝水"], picname: "Ｇ腿ban當"),
        pa(un: "大凶", chen: ["多喝水"], picname: "排骨飯"),
pa(un: "大凶", chen: ["多喝水"], picname: "牛肉麵"),
    pa(un: "大凶", chen: ["多喝水"], picname: "陽春麵"),
    pa(un: "大凶", chen: ["多喝水"], picname: "雞肉飯"),
    pa(un: "大凶", chen: ["多喝水"], picname: "燒臘"),
    pa(un: "大凶", chen: ["多喝水"], picname: "海南雞飯"),
        pa(un: "大凶", chen: ["多喝水"], picname: "牛排"),
        pa(un: "大凶", chen: ["多喝水"], picname: "健康餐"),
        pa(un: "大凶", chen: ["多喝水"], picname: "壽司"),
        pa(un: "大凶", chen: ["多喝水"], picname: "牛丼"),
    
]
    var body: some View {
        ZStack{
            backg()
            
                
                VStack{
                    ZStack{
                        Image(.psd2)
                            .resizable()
                            .scaledToFit()
                            .scaleEffect(1.7)
                            .offset(x: 85)
                            .cornerRadius(60)
                            .shadow(radius: 10)
                           
                            
                            .shadow(radius: 10)
                        Button("今天該吃什麼呢？")
                        {playClick()
                            schen = list.randomElement()
                        }   .font(.system(size: 25, weight: .bold, design: .monospaced))
                            .padding()
                            .foregroundStyle(Color.black)
                        .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
                    }
                        if schen != nil {
                            let cchen = schen!
                            
                            let y = cchen.picname
                            Image(y)
                             .resizable()
                             .scaledToFit()
                             .cornerRadius(20)
                             .shadow(radius: 10)
                             .padding(.top, 40)
                             .scaleEffect(0.9)
                             .shadow(radius: 10)
                             .padding(.horizontal)
                           Text(y)
                                .font(.system(size: 40, weight: .bold, design: .monospaced))
                                  .padding()
                                  .foregroundStyle(Color.black)
                              .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
                        }
                        
                    
                
            
               
            }
        }
    }
}

#Preview {
    ew()
}

