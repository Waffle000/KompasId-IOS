//
//  LiveReportSection.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//


import SwiftUI

struct LiveReportSection: View {
    let data: LiveReportData
    
    @EnvironmentObject private var router: Router
    @EnvironmentObject private var viewModel : HomeViewModel
    @State private var showShare = false
    @State private var showUnavailable = false
    
    var body: some View {
        VStack(spacing: 0) {
            ZStack(alignment: .topLeading) {
                CustomKFImage(url: data.mainArticle.imageUrl, width: UIScreen.main.bounds.width, height: 240)
                
                Text(data.reportType)
                    .font(.system(size: 11, weight: .heavy))
                    .foregroundColor(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Color.red)
                    .clipShape(RoundedRectangle(cornerRadius: 6))
                    .padding()
            }
            
            if let category = data.mainArticle.category {
                HStack {
                    Text(category)
                        .font(.caption)
                        .foregroundColor(.red)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                    Spacer()
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)
            }
           
            
            VStack(alignment: .leading, spacing: 6) {
                Text(data.mainArticle.title)
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(.primary)
                    .fixedSize(horizontal: false, vertical: true)
                
                if let publishedTime = data.mainArticle.publishedTime {
                    Text(publishedTime)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 6)
            
            LazyVStack(alignment: .leading, spacing: 10) {
                ForEach(data.relatedArticles) { item in
                    HStack(alignment: .top, spacing: 8) {
                        Circle()
                            .fill(Color.red)
                            .frame(width: 6, height: 6)
                            .padding(.top, 4)
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text(item.publishedTime ?? "")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            Text(item.title)
                                .font(.subheadline)
                                .foregroundStyle(.primary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 6)
            
            HStack(spacing: 8) {
                Button(action: {
                    showUnavailable = true
                }) {
                    Text(data.moreReports.label)
                        .font(.subheadline)
                        .foregroundStyle(.primary)
                }
                
                Text(data.moreReports.count)
                    .font(.caption).bold()
                    .foregroundColor(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.red)
                    .clipShape(Capsule())
                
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
                        let deepLink = URL(string: "kompasid-ios://article/\(data.mainArticle.id)")!
                        ShareSheet(items: [deepLink, data.mainArticle.title])
                    }
                    
                    Button(action: {
                        viewModel.insertBookmark(articleId: data.mainArticle.id)
                    }) {
                        Image(systemName: "bookmark")
                            .foregroundColor(.gray)
                            .font(.system(size: 16))
                    }
                    
                    if data.mainArticle.hasAudio == true {
                        Button {
                            viewModel.toggleAudio(for: data.mainArticle.id)
                        } label: {
                            Image(systemName: viewModel.isPlaying(for: data.mainArticle.id)
                                  ? "pause.circle.fill"
                                  : "headphones")
                                .foregroundColor(.gray)
                                .font(.system(size: 16))
                        }
                        .buttonStyle(.plain)
                        .onDisappear {
                            viewModel.stopAudioIfPlaying(ArticleId: data.mainArticle.id)
                        }
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            
            Divider().padding(.leading, 16)
            
            LazyVStack(spacing: 0) {
                ForEach(Array(data.featuredArticles.enumerated()), id: \.offset) { index, article in
                    ArticleItemView(article: article)
                    
                    if index < data.featuredArticles.count - 1 {
                        Divider()
                            .padding(.leading, 16)
                    }
                }
            }
        }
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color(.separator), lineWidth: 0.5)
        )
        .featureUnavailableSheet(isPresented: $showUnavailable)
    }
}
