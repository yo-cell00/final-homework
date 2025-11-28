//
//  secondview.swift
//  bb
//
//  Created by 114-1iosClassStudent01 on 2025/12/12.
//
import SwiftUI
import AudioToolbox

struct secondview: View {
  
    @State var isshow: Bool = false
    struct p
    {
       
        let chen : String
        let picname : String
    }
    @State var schen : p?
    let list : [p] = [
        p( chen: "耶～～～～", picname: "psd"),
        p( chen: "上面有東西", picname: "psd1"),
        p( chen: "看有飛碟", picname: "psd12"),
     
        p( chen: "要跟我一起看書嗎？", picname: "psd5"),
        p( chen: "繼續前進", picname: "psd6"),
        p( chen: "出乃玩出乃玩", picname: "psd7"),
        p( chen: "拜託", picname: "psd8"),
        p( chen: "一起跳舞", picname: "psd9"),
        p( chen: "這是給我的嗎？", picname: "psd10"),
        p( chen: "這個扇子送你", picname: "psd11"),
]
    var body: some View {
        
        NavigationView
        {
            
          ZStack
            {
          
                backgb()
                backg().opacity(0.3)
               VStack
                {
                    if isshow == false {
                        Text(list[0].chen)
                            .font(.system(size: 40, weight: .bold, design: .monospaced))
                              .padding()
                              .foregroundStyle(Color.black)
                          .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
                        
                     }
                    if isshow == true {
                      
                        Text(schen!.chen)
                            .font(.system(size: 40, weight: .bold, design: .monospaced))
                              .padding()
                              .foregroundStyle(Color.black)
                          .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
                    }
                   
                    
                }.padding(.top, -340)
                
                ZStack() {
                    
                    Button(action: {
                        playClick()
                        schen = list.randomElement()
                        isshow = true
                    }) {
                        if isshow == false {
                         
                            Image(.psd)
                            
                         }
                        if isshow == true {
                          
                            Image("schen.picname")
                            .resizable()
                                                      
                       
                                        .scaleEffect(1.1)
                        }
                       
                        if schen != nil {
                             let cchen = schen!
                            
                            let y = cchen.picname
                            
                            Image(y)
                                
                         }
                    }.padding(.top, 95)
                       
                    
                    VStack(){
                       
                        NavigationLink(destination: cc() .navigationBarBackButtonHidden(true)
                        ) {
                            
                            ZStack{
                                
                                Rectangle()
                                    .frame(width: 300, height: 100)
                                    .cornerRadius(30)
                                    .foregroundStyle(Color(red: 63/255, green: 132/255, blue: 177/255)).shadow(radius: 30)
                                    .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
                                    .opacity(0.8)
                                Text("功能介面")
                                    .font(.system(size: 25, weight: .bold, design: .rounded))
                                    .foregroundStyle(.black)
                            }
                            
                        }.simultaneousGesture(TapGesture())
                            

                
                    }.padding(.top,670)
                    }
                }
            
        }
        
    }
    struct backgb: View {
        var body: some View {
            ZStack {
                Color.pink.opacity(0.15).ignoresSafeArea()
               
                GeometryReader { geo in
                    Path { path in
                        let size: CGFloat = 40
                        for y in stride(from: 0, to: geo.size.height, by: size) {
                            for x in stride(from: 0, to: geo.size.width, by: size) {
                                path.addEllipse(in: CGRect(x: x, y: y, width: 4, height: 4))
                            }
                        }
                    }
                    .fill(Color.pink.opacity(0.3))
                }
            }
        }
    }
}
func playClick() {
    AudioServicesPlaySystemSound(1104)
}

#Preview {
    secondview()
}


