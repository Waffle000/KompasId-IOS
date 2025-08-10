//
//  BreakingNewsSection.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//


import SwiftUI

struct BreakingNewsSection: View {
    let data: BreakingNewsData
    
    @EnvironmentObject private var router: Router
    @EnvironmentObject private var viewModel : HomeViewModel
    
    @State private var showShare = false
    
    var body: some View {
        VStack(spacing: 0) {
            headerView()
            
            CustomKFImage(url: data.breakingNewsImageUrl, width: UIScreen.main.bounds.width, height: 240)
                .onTapGesture {
                    router.navigate(to: .detail(articleId: data.articleId))
                }
            
            LazyVStack(spacing: 0) {
                ForEach(Array(data.articles.enumerated()), id: \.offset) { index, article in
                    ArticleItemView(article: article)
                    
                    if index < data.articles.count - 1 {
                        Divider()
                            .padding(.leading, 16)
                    }
                }
            }
            .background(Color(.systemBackground))
        }
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color(.separator), lineWidth: 0.5)
        )
    }
    
    private func headerView() -> some View {
        VStack(spacing: 8) {
            Image("BreakingNews")
                .resizable()
                .scaledToFit()
                .frame(width: 140)
            
            Text(data.headline)
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(.primary)
                .lineLimit(3)
                .multilineTextAlignment(.center)
                .onTapGesture {
                    router.navigate(to: .detail(articleId: data.articleId))
                }
            
            if !data.subheadline.isEmpty {
                Text(data.subheadline)
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .onTapGesture {
                        router.navigate(to: .detail(articleId: data.articleId))
                    }
            }
            
            HStack(spacing: 16) {
                Text(data.publishedTime)
                    .font(.system(size: 11))
                    .foregroundStyle(.secondary)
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
                        let deepLink = URL(string: "kompasid-ios://article/\(data.articleId)")!
                        ShareSheet(items: [deepLink, data.headline])
                    }
                    
                    Button(action: {
                        viewModel.insertBookmark(articleId: data.articleId)
                    }) {
                        Image(systemName: "bookmark")
                            .foregroundColor(.gray)
                            .font(.system(size: 16))
                    }
                    
                    if data.hasAudio == true {
                        Button {
                            viewModel.toggleAudio(for: data.articleId)
                        } label: {
                            Image(systemName: viewModel.isPlaying(for: data.articleId)
                                  ? "pause.circle.fill"
                                  : "headphones")
                                .foregroundColor(.gray)
                                .font(.system(size: 16))
                        }
                        .buttonStyle(.plain)
                        .onDisappear {
                            viewModel.stopAudioIfPlaying(ArticleId: data.articleId)
                        }
                    }
                }
            }
        }
        .padding(16)
        .background(Color(.systemBackground))
    }
}
