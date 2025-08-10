//
//  ArticleItemView.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//


import SwiftUI

struct ArticleItemView: View {
    
    @EnvironmentObject private var router: Router
    @EnvironmentObject private var viewModel : HomeViewModel
    
    let article: Article
    @State private var showShare = false
    
    var body: some View {
        Button(action: {
            router.navigate(to: .detail(articleId: article.id))
        }, label: {
            HStack(alignment: .top, spacing: 12) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(article.title)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.primary)
                        .lineLimit(3)
                        .multilineTextAlignment(.leading)
                    
                    HStack {
                        if let category = article.category {
                            Text(category)
                                .font(.system(size: 12))
                                .foregroundColor(Color.colorPrimary)
                                .lineLimit(1)
                                .minimumScaleFactor(0.8)
                            
                            Text("•")
                        }
                        
                        if let publishedTime = article.publishedTime {
                            Text(publishedTime)
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }
                        
                        Spacer()
                        
                        HStack(spacing: 16) {
                            Button(action: {
                                showShare = true
                            }) {
                                Image(systemName: "square.and.arrow.up")
                                    .foregroundColor(.gray)
                                    .font(.system(size: 16))
                            }
                            .sheet(isPresented: $showShare) {
                                let deepLink = URL(string: "kompasid-ios://article/\(article.id)")!
                                ShareSheet(items: [deepLink, article.title])
                            }
                            
                            Button(action: {
                                viewModel.toggleBookmark(for: article.id)
                            }) {
                                Image(systemName: article.isBookmarked ? "bookmark.fill" : "bookmark")
                                    .foregroundColor(article.isBookmarked ? Color.colorPrimary : .gray)
                            }
                            
                            if article.hasAudio == true {
                                Button {
                                    viewModel.toggleAudio(for: article.id)
                                } label: {
                                    Image(systemName: viewModel.isPlaying(for: article.id)
                                          ? "pause.circle.fill"
                                          : "headphones")
                                    .foregroundColor(.gray)
                                    .font(.system(size: 16))
                                }
                                .buttonStyle(.plain)
                                .onDisappear {
                                    viewModel.stopAudioIfPlaying(ArticleId: article.id)
                                }
                            }
                        }
                    }
                }
                
                if article.imageUrl != nil {
                    CustomKFImage(url: article.imageUrl, width: 80, height: 80, cornerRadius: 8)
                }
            }
            .padding(16)
        })
        
    }
}
