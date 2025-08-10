//
//  NewsSection.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//


struct NewsSection: Codable, Identifiable {
    let id: String
    let type: SectionType
    let title: String
    let content: SectionContent?
    
    enum CodingKeys: String, CodingKey { case id, type, title; case content = "data" }
    
    init(id: String, type: SectionType, title: String, content: SectionContent?) {
           self.id = id
           self.type = type
           self.title = title
           self.content = content
       }
    
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decode(String.self, forKey: .id)
        type = try c.decode(SectionType.self, forKey: .type)
        title = (try? c.decode(String.self, forKey: .title)) ?? ""
        
        func map<T: Decodable, U>(_ t: T.Type, _ f: (T) -> U) -> U? {
            (try? c.decode(T.self, forKey: .content)).map(f)
        }
        
        switch type {
        case .featured:
            content = map(FeaturedData.self, SectionContent.featured)
        case .highlightArticleList:
            content = map(ArticleListData.self, SectionContent.highlightArticleList)
        case .newsArticleList:
            content = map(ArticleListData.self, SectionContent.newsArticleList)
        case .topics:
            content = map(TopicsData.self, SectionContent.topics)
        case .singleArticle:
            content = map(SingleArticleData.self, SectionContent.singleArticle)
        case .liveReport:
            content = map(LiveReportData.self, SectionContent.liveReport)
        case .ads:
            content = map(AdContent.self, SectionContent.ads)
        case .campaign:
            content = map(WidgetContent.self, SectionContent.campaign)
        case .breakingNews:
            content = map(BreakingNewsData.self, SectionContent.breakingNews)
        case .unknown:
            content = nil
        }
    }
}
