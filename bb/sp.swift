import SwiftUI

import DotLottie//

struct SpView: View {
    struct pa
    {
        let un : String
        let chen : String
        let picname : String
        let sn : String
        let c: Color
    }
  
    let lll: [pa] = [
        pa(un: "只想成為你的偶像", chen: "sunoai", picname: "a", sn: "Untitled",
           c: Color(red: 1.0, green: 0.55, blue: 0.75)),

        pa(un: "心", chen: "sunoai", picname: "b", sn: "ko",
           c: Color(red: 0.95, green: 0.35, blue: 0.4)),

        pa(un: "日常", chen: "sunoai", picname: "c", sn: "bgmd",
           c: Color(red: 1.0, green: 0.75, blue: 0.25)),

        pa(un: "eemu", chen: "sunoai", picname: "d", sn: "bgmh",
           c: Color(red: 0.3, green: 0.65, blue: 0.9)),

        pa(un: "暇", chen: "sunoai", picname: "d", sn: "bgmc",
           c: Color(red: 0.9, green: 0.9, blue: 0.7)),

        pa(un: "謝謝你我的朋友", chen: "sunoai", picname: "d", sn: "BGMJ",
           c: Color(red: 0.6, green: 0.85, blue: 0.75)),

        pa(un: "早上中午晚上翹", chen: "sunoai", picname: "d", sn: "GM",
           c: Color(red: 0.7, green: 0.6, blue: 0.95)),

        pa(un: "斯波爾特進行曲", chen: "sunoai", picname: "d", sn: "W",
           c: Color(red: 0.95, green: 0.5, blue: 0.2)),
        pa(un: "Mashed potatoes Operator", chen: "sunoai", picname: "d", sn: "so",
           c: Color(red: 0.95, green: 0.5, blue: 0.2))
    ]

    @ObservedObject private var audio = AudioManager.shared
    @State private var isPlaying = false
    @State private var currentTime: Double = 30
    @State private var totalTime: Double = 200
    @State private var id: Int = 0
    var body: some View {
       
        ZStack {
            
       
        backg()
        VStack(spacing: 25) {
            Spacer()
            ZStack{
                
                DotLottieView(dotLottie: DotLottieAnimation(
                    fileName: "",
                    config: AnimationConfig(autoplay: true, loop: true)
                ))
                .frame(width: 400, height: 400).zIndex(1)
                Rectangle()
                 .scaledToFit()
                 .cornerRadius(20)
                 .shadow(radius: 10)
                 .frame(width: 350, height: 350)
                 .foregroundStyle(lll[id].c)
                 .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30))
                 .opacity(0.8)
            }
            VStack(spacing: 6) {
                Text(lll[id].un)
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text(lll[id].chen)
                    .font(.subheadline)
                    .foregroundColor(.black)
            }
            
            
            VStack {
                Slider(value: $currentTime, in: 0...totalTime)
                
                HStack {
                    Text(formatTime(currentTime))
                        .font(.caption)
                        .foregroundColor(.black)
                    
                    Spacer()
                    
                    Text(formatTime(totalTime))
                        .font(.caption)
                        .foregroundColor(.black)
                }
            }
            .padding(.horizontal)
            
            
            HStack(spacing: 40) {
               
                Button(action: {
                    playClick()
                    if id > 0 {
                        id -= 1
                    }
                    else {
                            id = lll.count - 1
                        }
                    if isPlaying {
                        audio.stopBGM()
                        audio.playBGM(soundName: lll[id].sn)
                    }
                   
                    print("\(id)")
                    }) {
                        Image(systemName: "backward.fill")
                            .font(.system(size: 30))
                            .foregroundStyle(.black)
                    }
                
                Button
                {playClick()
                    if isPlaying { audio.stopBGM() }
                    else { audio.playBGM(soundName: lll[id].sn)
                    }
                    isPlaying.toggle() }label:
                { Image(systemName: isPlaying ? "pause.circle.fill" : "play.circle.fill") .font(.system(size: 70)) .foregroundStyle(.black) }
                Button(action: {
                    playClick()
                    if id < lll.count - 1{
                        id += 1
                        if isPlaying {
                            audio.stopBGM()
                            audio.playBGM(soundName: lll[id].sn)
                        }
                    }
                    else {
                           id = 0
                       }
                    print("\(id)")
                    }) {
                        Image(systemName: "forward.fill")
                            .font(.system(size: 30))
                            .foregroundStyle(.black)
                    }
                Menu {
                    ForEach(0..<lll.count, id: \.self) { index in
                        Button(action: {
                            id = index
                            audio.stopBGM()
                            audio.playBGM(soundName: lll[id].sn)
                            isPlaying = true
                        }) {
                            Text(lll[index].un)
                        }
                    }
                } label: {
                    Image(systemName: "list.bullet")
                            .font(.system(size: 20))
                            .foregroundStyle(.black)
                }
            }
            .padding(.top, 10)
            
            Spacer()
        }
        .padding()
        .background(
          
            Image("cover")
                .resizable()
                .scaledToFill()
                .blur(radius: 50)
                .opacity(0.3)
        )
        .ignoresSafeArea()
        .onDisappear {
                    audio.stopBGM()
                    isPlaying = false
                }
    }
    }
    }
 
    func formatTime(_ value: Double) -> String {
        let minutes = Int(value) / 60
        let seconds = Int(value) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
    

    


#Preview {
    SpView()
}

