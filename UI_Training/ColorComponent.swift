//
//  ColorComponent.swift
//  UI_Training
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 12/11/25.
//

import SwiftUI

struct ColorComponent: View {
	
	let colorName: String
	let size: CGFloat
	
	init(colorName: String, size: CGFloat) {
		self.colorName = colorName.lowercased()
		self.size = size
	}
	
	var body: some View {
		switch colorName {
		case "red":
			Circle()
				.fill(.red)
				.frame(width: size, height: size)
		case "blue":
			Circle()
				.fill(.blue)
				.frame(width: size, height: size)
		case "green":
			Circle()
				.fill(.green)
				.frame(width: size, height: size)
		case "yellow":
			Circle()
				.fill(.yellow)
				.frame(width: size, height: size)
			case "purple":
			Circle()
				.fill(.purple)
				.frame(width: size, height: size)
		default:
			Circle()
				.fill(.black)
				.frame(width: size, height: size)
		}
	}
}

#Preview {
	ColorComponent(colorName: "purpura", size: 50)
}
