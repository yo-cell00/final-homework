
import Combine
import SwiftUI
import AVFoundation
struct UIView: View {
  
    @State private var goNext = false
    var body: some View {
        NavigationView
        {
          ZStack
            {
                Image(.c)
                    .resizable()
                    .ignoresSafeArea()
                    .offset(x: 0, y: -60)
                VStack
                {
                    ZStack{
                    Image(.c)
                        .resizable()
                        .offset(x: 0, y: 40)
                    Image(.c)
                        .resizable()
                        .frame(width: 400,height: 200)
                        .offset(x: 0, y: 250)
                        .scaledToFit()
          
                }
                    NavigationLink(destination: secondview() .navigationBarBackButtonHidden(true)) {
                       Image(.c)
                            .resizable()
                            
                            .scaledToFit()
                            .frame(width: min(UIScreen.main.bounds.width * 1, 500), height: 150)
                            .offset(x: 0, y: 45)
                        
                          
                            .padding(.horizontal)
                        
                    }.simultaneousGesture(TapGesture().onEnded {
                      
                    })
                    
                    
                }
                
            }
        } 
        
    }
        
    }

#Preview {
    UIView()
}
