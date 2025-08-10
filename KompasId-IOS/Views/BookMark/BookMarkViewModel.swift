//
//  BookMarkViewModel.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//


import AVFoundation
import Foundation

@MainActor
class BookMarkViewModel : NSObject, ObservableObject {
    
    @Published var articles: [Article] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Inject var coreDataManager: CoreDataManager
    @Published private(set) var isPlaying = false
    @Published private(set) var playingArticleId: String? = nil
    
    @Published private(set) var bookmarkedIDs: Set<String> = []
    
    private var player: AVAudioPlayer?
    
    func refreshBookmarks() {
        bookmarkedIDs = Set(coreDataManager.getBookmarks())
    }
    
    func loadArticlesFromBookmarks() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        
        do {
        
            refreshBookmarks()
            
            let idSet = Set(bookmarkedIDs)
            
            try await Task.sleep(nanoseconds: 800_000_000)
            
            let response: ArticlesResponse = try JSONLoader.load("news_detail_mock")
            let all = response.articles
            
            let filtered: [Article]
            if !bookmarkedIDs.isEmpty {
                filtered = all.filter { idSet.contains($0.id) }
            } else {
                filtered = []
            }
            
            self.articles = filtered
                .uniqued(by: \.id)
                .markingBookmarks(using: idSet)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    
    func toggleBookmark(for articleId: String) {
        
        if bookmarkedIDs.contains(articleId) {
            coreDataManager.removeBookmark(id: articleId)
            bookmarkedIDs.remove(articleId)
        } else {
            coreDataManager.insertBookmark(id: articleId)
            bookmarkedIDs.insert(articleId)
        }
        
        articles = articles.markingBookmarks(using: bookmarkedIDs)
    }
    
    
    func toggleAudio(for ArticleId: String) {
        if isPlaying, playingArticleId == ArticleId {
            pauseAudio()
            return
        }
        if isPlaying, playingArticleId != ArticleId {
            stopAudio()
        }
        playAudio(ArticleId: ArticleId)
    }
    
    func isPlaying(for ArticleId: String) -> Bool {
        isPlaying && playingArticleId == ArticleId
    }
    
    private func playAudio(ArticleId: String) {
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
        try? AVAudioSession.sharedInstance().setActive(true)
        
        guard let url = Bundle.main.url(forResource: "sample", withExtension: "mp3") else {
            print("Audio file not found")
            return
        }
        
        do {
            let p = try AVAudioPlayer(contentsOf: url)
            p.delegate = self
            p.prepareToPlay()
            p.play()
            player = p
            playingArticleId = ArticleId
            isPlaying = true
        } catch {
            print("Failed to play audio: \(error)")
        }
    }
    
    
    func pauseAudio() {
        player?.pause()
        isPlaying = false
    }
    
    func stopAudio() {
        player?.stop()
        player = nil
        isPlaying = false
        playingArticleId = nil
        try? AVAudioSession.sharedInstance().setActive(false, options: .notifyOthersOnDeactivation)
    }
    
    func stopAudioIfPlaying(ArticleId: String) {
        if playingArticleId == ArticleId { stopAudio() }
    }
}


extension BookMarkViewModel: AVAudioPlayerDelegate {
    nonisolated func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        Task { @MainActor in
            self.isPlaying = false
            self.playingArticleId = nil
            self.player = nil
            try? AVAudioSession.sharedInstance().setActive(false, options: .notifyOthersOnDeactivation)
        }
    }
}
