//
//  BookmarkView.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//

import Foundation
import SwiftUI

struct BookMarkView: View {
    
    @EnvironmentObject var router : Router
    @EnvironmentObject var viewModel : BookMarkViewModel
    
    var body: some View {
        ZStack {
            if viewModel.isLoading {
                ProgressView("Loading...")
                    .scaleEffect(1.2)
            } else {
                ScrollView {
                    LazyVStack(spacing: 16) {
                        if let err = viewModel.errorMessage {
                            Text(err)
                                .foregroundColor(.red)
                                .padding()
                        } else {
                            ForEach(viewModel.articles) { article in
                                SingleArticleSection(
                                    article: article,
                                    onBookmark: {
                                        viewModel.toggleBookmark(for: article.id)
                                    },
                                    onToggleAudio: {
                                        viewModel.toggleAudio(for: article.id)
                                    },
                                    isAudioPlaying: viewModel.isPlaying(for: article.id),
                                    onStopAudio: {
                                        viewModel.stopAudioIfPlaying(ArticleId: article.id)
                                    }
                                )
                            }
                        }
                    }
                    .padding(.vertical)
                    .disabled(viewModel.isLoading)
                }

            }
        }
        .onAppear {
            Task {
                await viewModel.loadArticlesFromBookmarks()
            }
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
                Text("Baca Nanti")
                    .font(.headline)
                    .foregroundStyle(Color.white)
            }
        }
    }
}
