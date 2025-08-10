//
//  TopicItem.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//


struct TopicItem: Codable, Identifiable {
    let id: String
    let title: String
    let imageUrl: String?
}