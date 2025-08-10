//
//  SectionType.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//


enum SectionType: Codable, Equatable {
    case featured, highlightArticleList, newsArticleList, topics, singleArticle,
         liveReport, ads, campaign, breakingNews, unknown(String)
    
    init(from decoder: Decoder) throws {
        let raw = (try? decoder.singleValueContainer().decode(String.self)) ?? "unknown"
        switch raw {
        case "featured": self = .featured
        case "highlightArticleList": self = .highlightArticleList
        case "newsArticleList": self = .newsArticleList
        case "topics": self = .topics
        case "singleArticle": self = .singleArticle
        case "liveReport": self = .liveReport
        case "ads": self = .ads
        case "campaign": self = .campaign
        case "breakingNews": self = .breakingNews
        default: self = .unknown(raw)
        }
    }
    
    func encode(to encoder: Encoder) throws {
        let s: String = {
            switch self {
            case .featured: return "featured"
            case .highlightArticleList: return "highlightArticleList"
            case .newsArticleList: return "newsArticleList"
            case .topics: return "topics"
            case .singleArticle: return "singleArticle"
            case .liveReport: return "liveReport"
            case .ads: return "ads"
            case .campaign: return "campaign"
            case .breakingNews: return "breakingNews"
            case .unknown(let s): return s
            }
        }()
        var c = encoder.singleValueContainer()
        try c.encode(s)
    }
}