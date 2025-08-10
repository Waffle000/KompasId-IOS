//
//  Extension.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//

import Foundation

extension Array {
    func uniqued<T: Hashable>(by keyPath: KeyPath<Element, T>) -> [Element] {
        var seen = Set<T>()
        return self.filter { seen.insert($0[keyPath: keyPath]).inserted }
    }
}

extension Array where Element == NewsSection {
    func markingBookmarks(using ids: Set<String>) -> [NewsSection] {
        map { section in
            guard let content = section.content else { return section }
            switch content {
            case .newsArticleList(var data):
                data.articles = data.articles.map { a in
                    var a = a
                    a.isBookmarked = ids.contains(a.id)
                    return a
                }
                return NewsSection(
                    id: section.id,
                    type: section.type,
                    title: section.title,
                    content: .newsArticleList(data)
                )

            case .highlightArticleList(var data):
                data.articles = data.articles.map { a in
                    var a = a
                    a.isBookmarked = ids.contains(a.id)
                    return a
                }
                return NewsSection(
                    id: section.id,
                    type: section.type,
                    title: section.title,
                    content: .highlightArticleList(data)
                )

            case .singleArticle(var data):
                var a = data.article
                a.isBookmarked = ids.contains(a.id)
                data.article = a
                return NewsSection(
                    id: section.id,
                    type: section.type,
                    title: section.title,
                    content: .singleArticle(data)
                )

            case .featured(var data):
                data.articles = data.articles.map { a in
                    var a = a
                    a.isBookmarked = ids.contains(a.id)
                    return a
                }
                return NewsSection(
                    id: section.id,
                    type: section.type,
                    title: section.title,
                    content: .featured(data)
                )

            case .breakingNews(var data):
                data.articles = data.articles.map { a in
                    var a = a
                    a.isBookmarked = ids.contains(a.id)
                    return a
                }
                data.isBookmarked = ids.contains(data.articleId)
                return NewsSection(
                    id: section.id,
                    type: section.type,
                    title: section.title,
                    content: .breakingNews(data)
                )

            case .liveReport(var data):
                data.featuredArticles = data.featuredArticles.map { a in
                    var a = a
                    a.isBookmarked = ids.contains(a.id)
                    return a
                }
                data.relatedArticles = data.relatedArticles.map { a in
                    var a = a
                    a.isBookmarked = ids.contains(a.id)
                    return a
                }
                data.mainArticle.isBookmarked = ids.contains(
                    data.mainArticle.id
                )

                return NewsSection(
                    id: section.id,
                    type: section.type,
                    title: section.title,
                    content: .liveReport(data)
                )

            case .topics, .ads, .campaign:
                return section
            }
        }
    }
}

extension Array where Element == Article {
    func markingBookmarks(using ids: Set<String>) -> [Article] {
        map { a in
            var a = a
            a.isBookmarked = ids.contains(a.id)
            return a
        }
    }
}

