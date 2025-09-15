//
//  CheckBox.swift
//  LearnSwiftUI
//
//  Created by ly.houleng on 14/9/25.
//
import SwiftUI

struct CheckboxStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack {
            Image(systemName: configuration.isOn ? "checkmark.square" : "square")
                .foregroundColor(configuration.isOn ? .blue : .secondary)
                .onTapGesture {
                    configuration.isOn.toggle()
                }
            configuration.label
        }
    }
}

struct AppCheckbox: View {
    
    @State private var isChecked = false
    
    var label : String
    
    var body: some View {
        Toggle(label, isOn: $isChecked)
            .toggleStyle(CheckboxStyle())
            .padding()
    }
}
