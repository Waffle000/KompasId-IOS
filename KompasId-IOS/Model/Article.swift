//
//  Article.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//


struct Article: Codable, Identifiable, Hashable {
    let id: String
    let title: String
    let publishedTime: String?
    let description: String?
    let imageUrl: String?
    let category: String?
    let hasAudio: Bool?
    let author: String?
    let content: String?
    
    var isBookmarked: Bool = false
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case publishedTime = "published_time"
        case description
        case imageUrl
        case category
        case hasAudio
        case author
        case content
    }
}
