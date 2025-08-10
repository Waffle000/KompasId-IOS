//
//  HomeView.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 08/08/25.
//

import Foundation
import SwiftUI

struct HomeView : View {
    @EnvironmentObject private var viewModel : HomeViewModel
    
    init() {
       UIScrollView.appearance().bounces = false
    }
    
    var body: some View {
        VStack(spacing: 0) {
            HeaderTabView()
            
            ZStack {
                if viewModel.isLoading {
                    VStack {
                        Spacer()
                        ProgressView("Loading...")
                            .scaleEffect(1.2)
                        Spacer()
                    }
             
                } else {
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            if let err = viewModel.errorMessage {
                                Text(err)
                                    .foregroundColor(.red)
                                    .padding()
                            } else {
                                ForEach(viewModel.sections) { section in
                                    DynamicSectionView(section: section)
                                }
                            }
                        }
                        .padding(.vertical)
                    }
                    .background(Color(.systemGroupedBackground))
                }
            }
        }
        .ignoresSafeArea(.all, edges: .top)
        .task {
            await viewModel.loadNews()
        }
    }
}
