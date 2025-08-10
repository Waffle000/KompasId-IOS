//
//  FeaturedSection.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//

import SwiftUI

struct FeaturedSection: View {
    let title: String
    let articles: [Article]
    let showMore: Bool
    let moreText: String?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            if !title.isEmpty {
                SectionHeaderView(title: title, isArrowVisible: false)
            }
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(articles) { article in
                        FeaturedArticleCard(article: article)
                    }
                }
                .padding(.horizontal)
            }
            
            if showMore, let moreText = moreText {
                HStack {
                    Spacer()
                    Button(moreText) {}
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                    Spacer()
                }
                .padding(.top, 8)
            }
        }
        .background(Color(.systemBackground))
    }
}
