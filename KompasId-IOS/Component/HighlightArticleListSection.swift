//
//  HighlightArticleListSection.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//

import SwiftUI

struct HighlightArticleListSection: View {
    let title: String
    let articles: [Article]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            if !title.isEmpty {
                SectionHeaderView(title: title, isArrowVisible: false)
            }
            
            LazyVStack(spacing: 0) {
                ForEach(Array(articles.enumerated()), id: \.offset) { index, article in
                    ArticleItemView(article: article)
                    
                    if index < articles.count - 1 {
                        Divider()
                            .padding(.leading, 16)
                    }
                }
            }
            .background(Color(.systemBackground))
        }
    }
}
