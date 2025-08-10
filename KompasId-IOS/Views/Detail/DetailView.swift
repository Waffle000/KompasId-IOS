//
//  DetailView.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 08/08/25.
//

import Foundation
import SwiftUI

struct DetailView: View {
    
    @EnvironmentObject var router : Router
    @EnvironmentObject var viewModel: DetailViewModel
    
    let articleId: String
    
    init(articleId: String) {
        self.articleId = articleId
    }
    
    var body: some View {
        ZStack {
            if let article = viewModel.article {
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        
                        if article.imageUrl != nil {
                            CustomKFImage(url: article.imageUrl)
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            
                            Text(article.title)
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(.primary)
                            
                            HStack(spacing: 12) {
                                if let author = article.author {
                                    Text(author)
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }
                                
                                if let time = article.publishedTime {
                                    Text(time)
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }
                                
                                if let category = article.category {
                                    Text(category)
                                        .font(.caption)
                                        .padding(.horizontal, 6)
                                        .padding(.vertical, 2)
                                        .background(Color.blue.opacity(0.1))
                                        .cornerRadius(4)
                                        .foregroundColor(.blue)
                                }
                            }
                            
                            Divider()
                            
                            if let content = article.content {
                                Text(content)
                                    .font(.body)
                                    .foregroundColor(.primary)
                                    .lineSpacing(4)
                                    .multilineTextAlignment(.leading)
                            }
                        }
                        .padding(.horizontal)
                        
                    }
                }
            } else if viewModel.isLoading {
                ProgressView("Loading...")
                    .scaleEffect(1.2)
                    .frame(maxWidth: .infinity, maxHeight: .infinity) 
                    .background(Color(.systemBackground).opacity(0.5))
            } else if let error = viewModel.errorMessage {
                Text("Error: \(error)")
                    .foregroundColor(.red)
            }
        }
        .onAppear {
            Task {
                await viewModel.loadArticle(by: articleId)
            }
        }
        .onDisappear {
            viewModel.article = nil
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Color.colorPrimary, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: {
                    router.navigateBack()
                }) {
                    Image(systemName: "arrow.backward")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 16, height: 16)
                        .foregroundColor(Color.white)
                }
            }
            
            ToolbarItem(placement: .principal) {
                Text("Detail Berita")
                    .font(.headline)
                    .foregroundStyle(Color.white)
            }
        }
    }
}
