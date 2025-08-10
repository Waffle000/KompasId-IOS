//
//  BreakingNewsData.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//


struct BreakingNewsData: Codable {
    let headline: String
    let subheadline: String
    let articleId: String
    let hasAudio: Bool
    let breakingNewsImageUrl: String?
    let publishedTime: String
    var isBookmarked: Bool = false
    var articles: [Article]
    let source: String
    
    enum CodingKeys: String, CodingKey {
        case headline
        case subheadline
        case articleId = "article_id"
        case hasAudio
        case breakingNewsImageUrl = "breaking_news_image_url"
        case publishedTime = "published_time"
        case articles
        case source
    }
}
