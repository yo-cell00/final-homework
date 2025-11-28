//
//  cho.swift
//  bb
//
//  Created by 114-1iosClassStudent01 on 2025/12/5.
//

import SwiftUI
import AVFoundation
struct cho: View {
    @State private var lotText = ""
       @State private var showLot = false
       @State private var lotOffset: CGFloat = 120
       @State private var audioPlayer: AVAudioPlayer?
    @State private var shakeOffset: CGFloat = 0
    @State private var isDrawing = false
    @State private var showAlert = false
    struct pa
    {
        let un : String
        let chen : String
        let picname : String
    }
    @State var schen : pa?
    let list : [pa] = [
        pa(un: "大吉", chen: "沒事，你非常好，多喝水就好", picname: "a"),
        pa(un: "吉", chen: "沒事，你很好，多喝水就好", picname: "b"),
        pa(un: "凶", chen: "稍微有點事，但多喝水就好", picname: "c"),
        pa(un: "大凶", chen: "有事，請多喝熱水", picname: "d"),
        pa(un: "大吉", chen: "今日大吉，宜出門逛該", picname: "a"),
        pa(un: "吉", chen: "今日小吉，可能遇到吉娃娃", picname: "b"),
        pa(un: "凶", chen: "今日兇，過馬路請小心", picname: "c"),
        pa(un: "大凶", chen: "今日大兇，想改運的話可以坐上吉普車", picname: "d"),
        pa(un: "大吉", chen: "小心有人跟你救吉", picname: "a"),
        pa(un: "吉", chen: "來拿著這隻吉娃娃給你", picname: "b"),
        pa(un: "凶", chen: "注意停車，有人在檢舉", picname: "c"),
        pa(un: "大凶", chen: "手上五張牌，兩隻蟑螂，三張(灰)髮小女孩(流)過去,非常亮(麗)", picname: "d"),
        
]
    var body: some View {
        
        ZStack{
            backgb()
            backg().opacity(0.3)
            ZStack {
                
               
                
                
                if showLot {
                    RoundedRectangle(cornerRadius: 5)
                        .fill(Color.white)
                        .frame(width: 40, height: 180)
                        .overlay(
                            Text(schen?.un ?? "")
                                .font(.title)
                                .foregroundColor(.black)
                        )
                        .offset(y: lotOffset)
                        .zIndex(1)
                    
                }
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color(red: 185/255, green: 212/255, blue: 222/255))
                    .frame(width: 160, height: 220
                    )
                    .zIndex(2)
            }.offset(x: shakeOffset)
            VStack{
                Button("抽籤")
                {
                    playClick()
                    drawLot()
                   
                    
                }.font(.system(size: 25, weight: .bold, design: .monospaced))
                    .padding()
                
                .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
            }
        }.alert( schen?.chen ?? "",isPresented:$showAlert){
            Button("確定")
            {
                playClick()
               
            }
        }
    }
    func drawLot() {
            guard !isDrawing else { return }
            isDrawing = true
            
            showLot = false
            
           
            shakeTube()
            
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                
                playSound()
                impact()
                
                schen = list.randomElement()
               
                showLot = true
                lotOffset = 0
                showAlert = true
                withAnimation(.easeOut(duration: 1.0)) {
                    lotOffset = -200
                }
                
                isDrawing = false
            }
        }
        
        
        func playSound() {
            guard let url = Bundle.main.url(forResource: "draw", withExtension: "wav") else { return }
            audioPlayer = try? AVAudioPlayer(contentsOf: url)
            audioPlayer?.play()
        }
    func impact() {
            let generator = UIImpactFeedbackGenerator(style: .medium)
            generator.prepare()
            generator.impactOccurred()
        }
    func shakeTube() {
        withAnimation(
            .easeInOut(duration: 0.08)
            .repeatCount(6, autoreverses: true)
        ) {
            shakeOffset = 12
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            shakeOffset = 0
        }
    }

    }


#Preview {
    cho()
}
