//
//  HomeView.swift
//  LearnSwiftUI
//
//  Created by ly.houleng on 14/9/25.
//

import SwiftUI

struct HomeView : View {
    
    
    @State private var selectedTab = 2
    @StateObject private var nav = NavigationManager.shared
    
    
    var body : some View {
        TabView(selection: $selectedTab){
            Text("Home Screen")
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
                .tag(0)
            
            UserView()
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("Users")
                }
                .tag(1)

            SearchView()
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Search")
                }
                .tag(2)

            VStack {

                Spacer()
                    .frame(height: 15)
                
                HStack {
                    Spacer()
                    
                    Button(action: {
                        print("You're clicked button!.")
                    }){
                        Text("Edit Profile")
                            .foregroundColor(.white)
                            .padding(.vertical,8)
                            .padding(.horizontal,20)
                            .background(.blue)
                            .cornerRadius(15)
                    }
                    
                    Spacer()
                        .frame(width: 20)
                    
                    Button(action: {
                        print("You're clicked button!.")
                    }){
                        Text("Edit Profile")
                            .foregroundColor(.white)
                            .padding(.vertical,10)
                            .padding(.horizontal,20)
                            .background(.green)
                            .cornerRadius(15)
                    }
                    Spacer()
                }
                
                Button(action: {
                    print("call removeAllAndPush() ...")
                    nav.removeAllAndPush(.login)
                    
                }){
                    Text("Sign-out")
                        .foregroundColor(.white)
                        .padding(.vertical,10)
                        .padding(.horizontal,20)
                        .background(.red)
                        .cornerRadius(15)
                }
                
                
            }
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("Profile")
                }
                .tag(3)
        }
    }
    
}
