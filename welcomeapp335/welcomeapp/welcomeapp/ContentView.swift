//
//  ContentView.swift
//  welcomeapp
//
//  Created by Harsh Bhanushali on 1/20/25.
//
import ConfettiSwiftUI
import SwiftUI

struct ContentView: View {
    @State var Firstname : String = " "
    @State var Lastname : String = " "
    @State var greeting : String = " "
    @State private var trigger: Int = 0
    
    var body: some View {
        VStack {
            Text("Welcome to CSE 335")
          Spacer()
            Text ("Enter your full name" )
            HStack{
                Text ("First Name: " )
                Spacer()
                Spacer ()
                TextField( "first name here", text: $Firstname)
                }
            HStack{
                Text ("Last Name: " )
                TextField("last name here", text: $Lastname)}
            
            Spacer()
          
            Button (action: {
                self.greeting = "\(self.Firstname)\(self.Lastname) Welcome to CSE 335  "
                
                trigger += 3
                    
            })
            {
                
                Text ("Greeting !")
                    .padding()
                Spacer ()
                
                
                
                    .confettiCannon(trigger: $trigger)
                Spacer ()
                Text(greeting)
                
                
                
            }
        }
    }
    
    struct ContentView_Previews: PreviewProvider{
        static var previews: some View{
            ContentView()
        }
    }
    
}
