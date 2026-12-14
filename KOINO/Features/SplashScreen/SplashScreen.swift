//
//  SplashScreen.swift
//  KOINO
//
//  Created by Toluwalase on 08/12/2026.
//

import SwiftUI

struct SplashScreen: View {
    var body: some View {
        VStack{
            Image( "Yellow Ball Logo")
                .resizable()
                .scaledToFit()
                .frame(width: 200, height: 200, alignment: .center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
        .background(KoinoColor.primary.ignoresSafeArea())
        
    }
}

#Preview {
    SplashScreen()
}
