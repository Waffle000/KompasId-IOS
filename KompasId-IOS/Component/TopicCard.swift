//
//  TopicCard.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//


import SwiftUI

struct TopicCard: View {
    let topic: TopicItem
    @State private var showUnavailable = false
    
    var body: some View {
        Button(action: {
            showUnavailable = true
        }, label: {
            HStack(spacing: 12) {
                CustomKFImage(url: topic.imageUrl, width: 60, height: 60, cornerRadius: 8)

                Text(topic.title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.primary)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
                    .font(.system(size: 14))
            }
            .padding(.vertical, 8)
            .padding(.horizontal, 16)
            .background(Color(.secondarySystemGroupedBackground))
            .cornerRadius(8)
        })
        .featureUnavailableSheet(isPresented: $showUnavailable)
      
    }
}
