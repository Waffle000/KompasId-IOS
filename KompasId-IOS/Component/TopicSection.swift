//
//  TopicSection.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//


import SwiftUI

struct TopicSection: View {
    let title: String
    let topics: [TopicItem]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            if !title.isEmpty {
                SectionHeaderView(title: title)
            }
            
            LazyVStack(spacing: 8) {
                ForEach(topics) { topic in
                    TopicCard(topic: topic)
                }
            }
            .padding(.horizontal)
        }
        .background(Color(.systemBackground))
    }
}