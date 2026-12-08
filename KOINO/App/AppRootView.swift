import SwiftUI

struct AppRootView: View {
    @State private var isSplashScreen = true
    var body: some View {
        Group{
            if isSplashScreen{
                SplashScreen()
            }else{
                WelcomeView()
            }
        }
        .onAppear{
            DispatchQueue.main.asyncAfter(deadline: .now() + 5){
                withAnimation(.easeInOut){
                    isSplashScreen = false
                }
            }
        }
        
    }
}



