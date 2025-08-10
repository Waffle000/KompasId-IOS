//
//  SingleArticleSection.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//


import SwiftUI

struct SingleArticleSection: View {
    @EnvironmentObject private var router: Router
    
    let article: Article
    let onBookmark: () -> Void
    let onToggleAudio: (() -> Void)
    let isAudioPlaying: Bool
    let onStopAudio: (() -> Void)
    
    @State private var showShare = false
    
    var body: some View {
        Button(action: {
            router.navigate(to: .detail(articleId: article.id))
        }) {
            VStack(spacing: 0) {
                if article.imageUrl != nil {
                    CustomKFImage(url: article.imageUrl, height: 240)
                }
                
                VStack(alignment: .leading, spacing: 12) {
                    Text(article.title)
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.primary)
                        .multilineTextAlignment(.leading)
                    
                    if let description = article.description {
                        Text(description)
                            .font(.system(size: 14))
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.leading)
                    }
                    
                    HStack(spacing: 16) {
                        Spacer()
                        
                        // SHARE tetap di-handle di dalam
                        Button {
                            showShare = true
                        } label: {
                            Image(systemName: "square.and.arrow.up")
                                .foregroundColor(.gray)
                                .font(.system(size: 16))
                        }
                        .sheet(isPresented: $showShare) {
                            let deepLink = URL(string: "kompasid-ios://article/\(article.id)")!
                            ShareSheet(items: [deepLink, article.title])
                        }
                        
                        Button {
                            onBookmark()
                        } label: {
                            Image(systemName: article.isBookmarked ? "bookmark.fill" : "bookmark")
                                .foregroundColor(article.isBookmarked ? Color.colorPrimary : .gray)
                        }
                        
                        if article.hasAudio == true {
                            Button {
                                onToggleAudio()
                            } label: {
                                Image(systemName: isAudioPlaying
                                      ? "pause.circle.fill"
                                      : "headphones")
                                    .foregroundColor(.gray)
                                    .font(.system(size: 16))
                            }
                            .buttonStyle(.plain)
                            .onDisappear {
                                onStopAudio()
                            }
                        }
                    }
                }
                .padding()
            }
            .background(Color(.systemBackground))
        }
    }
}
