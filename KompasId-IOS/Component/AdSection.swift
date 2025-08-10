//
//  AdSection.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//


import SwiftUI

struct AdSection: View {
    let content: AdContent
    
    var body: some View {
        VStack(spacing: 0){
            Text("Iklan - Gulir kebawah untuk melanjutkan")
                .font(.callout)
                .padding(.vertical, 8)
            
            CustomKFImage(url: content.url, cornerRadius: 16)
                .padding(.horizontal)
        }
        .background(Color.white)
    }
}
