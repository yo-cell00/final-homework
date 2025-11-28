import SwiftUI


struct ooo {
    let pic: String
    let vo: String
    let de: String
}

struct cc: View {
    @ObservedObject private var audio = AudioManager.shared
   
    let oool = [
        ooo(pic: "1", vo: "ChoView", de: "抽籤試手氣"),
        ooo(pic: "m", vo: "EggTimerView", de: "水煮蛋計時器"),
        ooo(pic: "psd5", vo: "WhatToEatView", de: "要吃什麼呢？"),
      
        ooo(pic: "5", vo: "OoxxSingleView", de: "OOXX單人"),
      
        ooo(pic: "psds", vo: "VisualNovelView", de: "故事"),
        ooo(pic: "Image 1", vo: "JayIntroView", de: "介紹"),
        ooo(pic: "Image", vo: "音樂", de: "音樂"),
    ]
    
    let columns = [
        GridItem(.flexible(), spacing: 20),
        GridItem(.flexible(), spacing: 20)
    ]
    
    var body: some View {
       
       ZStack {
        
            NavigationStack {
                
                ScrollView {
                    
                    LazyVGrid(columns: columns, spacing: 25) {
                        ForEach(oool, id: \.vo) { item in //
                            NavigationLink(destination: destinationView(for: item.vo)) {
                                VStack {
                                    
                                    Image(item.pic)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 150, height: 150)
                                        .cornerRadius(35)
                                        .shadow(radius: 5)
                                    
                                    
                                    Text(item.de)
                                    
                                        .foregroundColor(.black)
                                        .font(.title3)
                                        .padding(.top, 5)
                                }
                                .padding()
                                .background(Color(.systemGray6).opacity(0.8))
                                .cornerRadius(20)
                            }
                            
                            .buttonStyle(.plain)
                        }
                    }
                    .padding()
                }.navigationBarBackButtonHidden(true)
                
               
            
                ZStack(){
                    
                    NavigationLink(destination: secondview() .navigationBarBackButtonHidden(true)
                    ) {
                        
                        ZStack{
                            
                            Rectangle()
                                .frame(width: 300, height: 100)
                                .cornerRadius(30)
                                .foregroundStyle(Color(red: 63/255, green: 132/255, blue: 177/255)).shadow(radius: 30)
                                .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
                                .opacity(0.8)
                            Text("返回首頁")
                                .font(.system(size: 25, weight: .bold, design: .rounded))
                                .foregroundStyle(.black)
                        }
                        
                    }.simultaneousGesture(TapGesture())
                    
                    
                }
            
            }
        }
       
    }
    
    
    @ViewBuilder
    func destinationView(for viewName: String) -> some View {
        switch viewName {
     
        case "ChoView":
           cho().navigationBarBackButtonHidden(false)
        case "EggTimerView":
            egg().navigationBarBackButtonHidden(false)
        case "WhatToEatView":
           ew().navigationBarBackButtonHidden(false)
      
        case "OoxxSingleView":
            ooxx().navigationBarBackButtonHidden(false)
       
       case "VisualNovelView":
       VisualNovelMainView().navigationBarBackButtonHidden(true)
            
        case "JayIntroView":
           jay().navigationBarBackButtonHidden(false)
        case "音樂":
            SpView().navigationBarBackButtonHidden(false)
        default:
            Text("找不到畫面: \(viewName)").navigationBarBackButtonHidden(true)
                .foregroundColor(.red)
        }
    }
        
}


#Preview {
    cc()
}


