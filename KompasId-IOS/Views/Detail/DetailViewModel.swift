//
//  DetailViewModel.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//

import Foundation

@MainActor
class DetailViewModel : ObservableObject {
    
    @Published var article: Article? = nil
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Inject var coreDataManager: CoreDataManager
    
    func loadArticle(by articleId: String) async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        
        do {
            try await Task.sleep(nanoseconds: 800_000_000)
            let response: ArticlesResponse = try JSONLoader.load("news_detail_mock")
            self.article = response.articles.first { $0.id == articleId }
        } catch {
            self.errorMessage = error.localizedDescription
        }
    }
}
