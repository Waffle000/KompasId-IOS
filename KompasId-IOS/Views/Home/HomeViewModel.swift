//
//  NewsViewModel.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//

import AVFoundation

@MainActor
class HomeViewModel: NSObject, ObservableObject {
    @Published var sections: [NewsSection] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    @Published private(set) var isPlaying = false
    @Published private(set) var playingArticleId: String? = nil

    @Inject var coreDataManager : CoreDataManager
    private var player: AVAudioPlayer?

    @Published private(set) var bookmarkedIDs: Set<String> = []
    
    func refreshBookmarks() {
        bookmarkedIDs = Set(coreDataManager.getBookmarks())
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
    
    func toggleBookmark(for articleId: String) {
           if bookmarkedIDs.contains(articleId) {
               coreDataManager.removeBookmark(id: articleId)
               bookmarkedIDs.remove(articleId)
           } else {
               coreDataManager.insertBookmark(id: articleId)
               bookmarkedIDs.insert(articleId)
           }
           sections = sections.markingBookmarks(using: bookmarkedIDs)
       }

    func loadNews() async {
          isLoading = true
          errorMessage = nil
          do {
              refreshBookmarks()
              
              try await Task.sleep(nanoseconds: 800_000_000)
              let response: NewsResponse = try JSONLoader.load("news_mock")
              self.sections = response.sections
                          .markingBookmarks(using: bookmarkedIDs)
          } catch {
              errorMessage = error.localizedDescription
          }
          isLoading = false
      }
      
      func insertBookmark(articleId: String) {
          coreDataManager.insertBookmark(id: articleId)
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

extension HomeViewModel: AVAudioPlayerDelegate {
    nonisolated func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        Task { @MainActor in
            self.isPlaying = false
            self.playingArticleId = nil
            self.player = nil
            try? AVAudioSession.sharedInstance().setActive(false, options: .notifyOthersOnDeactivation)
        }
    }
}
