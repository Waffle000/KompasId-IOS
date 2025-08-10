//
//  ArticleListData.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//


struct ArticleListData: Codable {
    var articles: [Article]
    let showMore: Bool?
    let moreText: String?
}
