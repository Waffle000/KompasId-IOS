//
//  CampaignSection.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//


import SwiftUI

struct CampaignSection: View {
    let content: WidgetContent
    
    @State private var showUnavailable = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Nama Widget")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.primary)
                
                Spacer()
                
                Button("Lihat Selengkapnya") {
                    showUnavailable = true
                }
                    .font(.system(size: 14))
                    .foregroundColor(Color.colorPrimary)
            }
            .padding(.horizontal)
            
            CustomKFImage(url: content.url)
                .padding(.horizontal)
        }
        .featureUnavailableSheet(isPresented: $showUnavailable)
    }
}
