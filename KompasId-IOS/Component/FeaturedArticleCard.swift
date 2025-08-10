//
//  FeaturedArticleCard.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//

import SwiftUI

struct FeaturedArticleCard: View {
    @EnvironmentObject private var router: Router
    
    let article: Article
    
    var body: some View {
        Button(action: {
            router.navigate(to: .detail(articleId: article.id))
        }, label: {
            ZStack(alignment: .bottomLeading) {
                
                CustomKFImage(url: article.imageUrl, width: 300, height: 200)
                
                LinearGradient(
                    colors: [Color.black.opacity(0.7), Color.clear],
                    startPoint: .bottom,
                    endPoint: .center
                )
                
                Text(article.title)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.leading)
                    .padding()
            }
            .frame(maxWidth: 300)
            .cornerRadius(8)
        })

    }
}
