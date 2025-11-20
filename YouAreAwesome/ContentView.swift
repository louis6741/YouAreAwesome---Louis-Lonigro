//
//  ContentView.swift
//  YouAreAwesome
//
//  Created by Student3 on 11/3/25.
//

import SwiftUI

struct ContentView: View {
    @State private var message = ""
    @State private var imageName = ""
    @State private var imageNumber = 0
    @State private var messageNumber = 0
    var body: some View {
        VStack {
           
            Spacer()
           
            Image(imageName)
                .resizable()
                .scaledToFit()
                .clipShape(RoundedRectangle(cornerRadius: 30))
                .shadow(radius: 30)
            Text(message)
                .font(.largeTitle)
                .fontWeight(.ultraLight)
                .foregroundStyle(.black)
                .multilineTextAlignment(.center)
            Spacer()
          
            Button("Show Message") {
               let messages = ["You are Awesome", "You are Great", "You are Fantastic", "Fabu? That's You!", "u make me smile", "i am the coolest guy ", "soemtimes i feel like a unicorn without the horn also known as a horse but then it doesn't sound speical."]
                
                message = messages[messageNumber]
                messageNumber += 1
                if messageNumber == messages.count{
                    messageNumber = 0
                }
               
                imageName = "image\(imageNumber)"
                imageNumber = imageNumber + 1
                
                if imageNumber > 9{
                    imageNumber = 0
                }

             
                }
                    
            
            .buttonStyle(.borderedProminent)
            .font(.title2)
           
        }
        .padding()
    }
    
}
    #Preview {
        ContentView()
    }



