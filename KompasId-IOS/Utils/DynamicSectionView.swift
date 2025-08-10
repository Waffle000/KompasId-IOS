//
//  DynamicSectionView.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//

import SwiftUI

struct DynamicSectionView: View {
    @EnvironmentObject private var viewModel : HomeViewModel
    let section: NewsSection
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            switch section.content {
            case .featured(let data):
                FeaturedSection(title: section.title, articles: data.articles, showMore: false, moreText: nil)
                
            case .highlightArticleList(let data):
                HighlightArticleListSection(title: section.title, articles: data.articles)
                
            case .newsArticleList(let data):
                NewsArticleListSection(title: section.title, articles: data.articles)
                
            case .topics(let data):
                TopicSection(title: section.title, topics: data.topics)
                
            case .singleArticle(let data):
                SingleArticleSection(
                    article: data.article,
                    onBookmark: {
                        viewModel.toggleBookmark(for: data.article.id)
                    },
                    onToggleAudio: {
                        viewModel.toggleAudio(for: data.article.id)
                    },
                    isAudioPlaying: viewModel.isPlaying(for: data.article.id),
                    onStopAudio: {
                        viewModel.stopAudioIfPlaying(ArticleId: data.article.id)
                    }
                )
                
            case .liveReport(let data):
                LiveReportSection(data: data)
                
            case .ads(let ad):
                AdSection(content: ad)
                
            case .campaign(let widget):
                CampaignSection(content: widget)
                
            case .breakingNews(let bn):
                BreakingNewsSection(data: bn)
            case .none:
                EmptyView()
            }
        }
    }
}
