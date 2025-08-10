//
//  SectionContent.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//


enum SectionContent: Codable {
    case featured(FeaturedData)
    case highlightArticleList(ArticleListData)
    case newsArticleList(ArticleListData)
    case topics(TopicsData)
    case singleArticle(SingleArticleData)
    case liveReport(LiveReportData)
    case ads(AdContent)
    case campaign(WidgetContent)
    case breakingNews(BreakingNewsData)
}
