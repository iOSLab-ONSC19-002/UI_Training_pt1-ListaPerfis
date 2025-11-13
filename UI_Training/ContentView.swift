//
//  ContentView.swift
//  UI_Training
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 12/11/25.
//

import SwiftUI

struct ContentView: View {
	
	let names: [String] = ["Paulo", "Jorge", "Arthur", "Mariana", "Fernanda"]
	let colors: [String] = ["Red", "Blue", "Yellow", "Green", "Purple"]
	
	var body: some View {
		NavigationStack {
			
			List(0..<5) { index in
				NavigationLink {
					ProfileView(name: names[index], colorName: colors[index])
				} label: {
					HStack {
						ColorComponent(colorName: colors[index], size: 15)
						Text(names[index])
					}
				}
			}
			
			.navigationTitle("Perfis")
		}
	}
}

#Preview {
	ContentView()
}
