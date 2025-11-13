//
//  ProfileView.swift
//  UI_Training
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 12/11/25.
//

import SwiftUI

struct ProfileView: View {
	
	let name: String
	let color: String
	
	init(name: String, colorName: String) {
		self.name = name
		self.color = colorName
	}
	
	var body: some View {
		VStack {
			Text("Olá! Meu nome é \(name)")
				.font(.largeTitle)
				.padding(.top)
			
			Spacer()
			
			HStack {
				Text("E minha cor favorita é")
				Text(color.capitalized)
					.bold()
					.foregroundStyle(colorForeground())
			}
			.font(.title2)
			
			Spacer()
		}
	}
	
	func colorForeground() -> Color {
		switch self.color.lowercased() {
		case "red": Color.red
		case "blue": Color.blue
		case "green": Color.green
		case "yellow": Color.yellow
		case "purple": Color.purple
		default: Color.black
		}
	}
}

#Preview {
	ProfileView(name: "Paulo", colorName: "GrEEN")
}
