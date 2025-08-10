//
//  LiveReportData.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//


struct LiveReportData: Codable {
    let reportType: String
   var mainArticle: Article
   var relatedArticles: [Article]
    let moreReports: MoreReports
   var featuredArticles: [Article]
    
    enum CodingKeys: String, CodingKey {
        case reportType = "report_type"
        case mainArticle = "main_article"
        case relatedArticles = "related_articles"
        case moreReports = "more_reports"
        case featuredArticles = "featured_articles"
    }
}
