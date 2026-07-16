//
//  ContentView.swift
//  InstagramClone
//
//  Created by Erik Valencia Cardona on 25/06/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        
        
        NavigationView {
            TabView(selection: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Selection@*/.constant(1)/*@END_MENU_TOKEN@*/) {
                Text("Home").tabItem { Image(Asset.home.name) }
                Text("Search").tabItem { Text("Tab Label 2") }
                Text("Search").tabItem { Text("Tab Label 3") }
            }
        }
    }
}

#Preview {
    ContentView()
}
