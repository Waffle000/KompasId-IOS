//
//  CustomKFImage.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 09/08/25.
//

import SwiftUI
import Kingfisher

struct CustomKFImage: View {
    let url: String?
    var width: CGFloat? = nil
    var height: CGFloat? = nil
    var cornerRadius: CGFloat = 6
    var contentMode: SwiftUI.ContentMode = .fill
    var symbolName: String = "photo"
    var symbolTint: Color = .gray
    var progressTint: Color = .white
    
    @State private var loadFailed = false
    
    var body: some View {
        Group {
            if loadFailed || (url?.isEmpty ?? true) {
                fallbackSymbol
            } else {
                kfRemoteImage
            }
        }
        .frame(width: width, height: height)
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
    }
    
    private var fallbackSymbol: some View {
        Image(systemName: symbolName)
            .resizable()
            .scaled(contentMode)
            .foregroundColor(symbolTint.opacity(0.6))
            .padding(8)
            .background(Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
    }
    
    private var kfRemoteImage: some View {
        KFImage(URL(string: url!))
            .placeholder {
                ProgressView().tint(progressTint)
            }
            .onFailure { _ in loadFailed = true }
            .resizable()
            .scaled(contentMode)
            .background(Color(.secondarySystemBackground))
    }
}

private extension View {
    @ViewBuilder
    func scaled(_ mode: SwiftUI.ContentMode) -> some View {
        switch mode {
        case .fit:  self.scaledToFit()
        case .fill: self.scaledToFill()
        }
    }
}
