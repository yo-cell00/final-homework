//
//  egg.swift
//  bb
//
//  Created by 114-1iosClassStudent01 on 2025/11/28.
//
//egg()
import SwiftUI
import Combine


struct egg: View {
   // @State private var tm: Int = 0
    @State private var isOn: Bool = false
    @State private var timer: AnyCancellable?
    @ObservedObject private var audio = AudioManager.shared
    @State private var showAlert = false
    @State private var alertTitle = ""
    @AppStorage("tmm") var tm: Int = 0

    var body: some View
    {
       
        
        ZStack
        {
            
            Image(.m)
                .ignoresSafeArea(edges: .all)
            VStack(spacing: 40){
                
            Text("水滾下蛋\n蛋門永存")
                .font(.system(size: 25, weight: .bold, design: .monospaced))
                .padding()
                .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
            Text(timestring(from: tm))
                .font(.system(size: 70, weight: .bold, design: .monospaced))
                .padding()
            
                .background(RoundedRectangle(cornerRadius: 12).stroke(lineWidth: 2))
            HStack(spacing: 50)
            {
                Button(isOn ? "暫停" : "開始" )
                {playClick()
                    if isOn
                    {
                        pause()
                    }
                    else
                    {
                        start()
                    }
                }  .font(.system(size: 25, weight: .bold, design: .monospaced))
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.white)
                            .shadow(radius: 5)
                    )
                Button("reset")
                {playClick()
                    reset()
                }  .font(.system(size: 25, weight: .bold, design: .monospaced))
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.white)
                            .shadow(radius: 5)
                    )
            }
            HStack(spacing: 30)
            {
                Button("溫泉蛋")
                {playClick()
                    pause()
                    isOn = false
                    tm = 210
                }  .font(.system(size: 25, weight: .bold, design: .monospaced))
                    .padding()
                
                .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
                Button("溏心蛋")
                {playClick()
                    pause()
                    isOn = false
                    tm = 390
                }  .font(.system(size: 25, weight: .bold, design: .monospaced))
                    .padding()
                
                .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
                Button("半熟蛋")
                {playClick()
                    pause()
                    isOn = false
                    tm = 570
                }  .font(.system(size: 25, weight: .bold, design: .monospaced))
                    .padding()
                
                .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
            }
            HStack(spacing: 30)
            {
                Button("全熟蛋")
                {playClick()
                    pause()
                    isOn = false
                    tm = 720
                }  .font(.system(size: 25, weight: .bold, design: .monospaced))
                    .padding()
                
                .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
                Button("＋30秒")
                {playClick()
                    pause()
                    isOn = false
                    tm += 30
                }  .font(.system(size: 25, weight: .bold, design: .monospaced))
                    .padding()
                    
                    .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
                           
                    
                
            }
                HStack(spacing: 30)
                {
                    Button("＋1分")
                    {playClick()
                        pause()
                        isOn = false
                        tm += 60
                    }  .font(.system(size: 25, weight: .bold, design: .monospaced))
                        .padding()
                    
                    .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
                    Button("＋5分")
                    {playClick()
                        pause()
                        isOn = false
                        tm += 300
                    }  .font(.system(size: 25, weight: .bold, design: .monospaced))
                        .padding()
                    
                    .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
                    Button("＋10分")
                    {playClick()
                        pause()
                        isOn = false
                        tm = 600
                    }  .font(.system(size: 25, weight: .bold, design: .monospaced))
                        .padding()
                    
                    .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
                }
            
        }
        } .alert( "時間到了喔",isPresented:$showAlert){
            Button("確定")
            {
                audio.stopBGM()
               
            }
        }
        
        
    }
    func start(){
        guard tm > 0 else {return}
        isOn = true
        timer = Timer
            .publish(every: 1, on: .main, in: .common )
            .autoconnect()
            .sink{ _ in
                if tm > 0{
                    tm -= 1
                }
                else
                {
                    isOn = false
                    timer?.cancel()
                    audio.playBGM(soundName: "bgmh")
                   showAlert = true
                       
                }
                   
            }
        
    }
    func pause(){
        isOn = false
        timer?.cancel()
    }
    func reset() {
        isOn = false
        timer?.cancel()
        tm = 0
    }
}
func timestring (from second: Int) ->String {
    let m = second / 60
    let s = second % 60
    return String(format: "%02d:%02d", m, s)
}
struct egg_Previews: PreviewProvider {
    static var previews: some View {
        egg()
    }
}

