//
//  RegisterView.swift
//  LearnSwiftUI
//
//  Created by ly.houleng on 14/9/25.
//


import SwiftUI

struct RegisterView : View {
    
    @State private var email: String = ""
    @State private var pwd: String = ""
    @State private var cfPwd: String = ""
    @State private var fullName: String = ""
//    @EnvironmentObject var appState: AppState
    
    
    
    
    var body: some View {
        VStack(alignment: .leading) {
            
            Spacer()
                .frame(height: 40)
            
            VStack {
                Image("app_logo")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 100)
                
                Text("Welcome to Book Shop")
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
                    .opacity(0.7)
            }
            .frame(maxWidth: .infinity) // this centers the VStack horizontally
            .padding(.bottom, 30)
            
            
            TextField("Enter full name..", text: $fullName)
                .padding(.vertical, 15)
                .padding(.horizontal, 20)
                .font(.system(size: 14))
                .cornerRadius(12)

                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray, lineWidth: 1)
                )
            
            Spacer()
                .frame(height: 30)
            
            TextField("Enter email..", text: $email)
                .padding(.vertical, 15)
                .padding(.horizontal, 20)
                .font(.system(size: 14))
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray, lineWidth: 1)
                )

            
            Spacer()
                .frame(height: 30)
            
            
            SecureField("Enter password", text: $pwd)
                .padding(.vertical, 15)
                .padding(.horizontal, 20)
                .font(.system(size: 14))
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray, lineWidth: 1)
                )
            
            Spacer()
                .frame(height: 20)
            
            SecureField("Enter confirm password", text: $cfPwd)
                .padding(.vertical, 15)
                .padding(.horizontal, 20)
                .font(.system(size: 14))
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray, lineWidth: 1)
                )
            Spacer()
                .frame(height: 30)
            
            // Login button
            Button(action: {
//                handleClickLogin()
            }) {
                Text("Register")
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(Color(hex: "#365c99"))
                    .cornerRadius(12)
            }
            
            HStack {
                Text("Already have account?")
                Text("Go login")
                    .foregroundColor(.blue)
                    .underline()
                    .onTapGesture {
                        NavigationManager.shared.pop()
                    }
            }
            
            Spacer()
        }
        .padding(20)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

