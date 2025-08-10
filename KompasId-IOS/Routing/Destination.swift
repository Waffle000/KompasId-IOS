//
//  Destination.swift
//  Coop-Member
//
//  Created by Enrico Maricar on 22/07/25.
//

import SwiftUI

indirect enum Destination : Hashable, View{
    
    case home
    case bookmark
    case detail(articleId: String)
    
    var body: some View {
        switch self {
        case .home:
           HomeView()
        case .bookmark:
            BookMarkView()
        case .detail(let articleId):
            DetailView(articleId: articleId)
        }
    }
}
