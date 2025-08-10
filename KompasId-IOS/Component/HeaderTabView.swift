//
//  HeaderTabView.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//

import SwiftUI

struct HeaderTabView: View {
    
    @EnvironmentObject private var router: Router
    
    @State private var selectedTab = 0
    private let tabs = ["BERITA UTAMA", "TERBARU", "PILIHANKU", "FAVORITE PEMBACA", "TERPOPULER"]
    
    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Color.colorPrimary
                    .ignoresSafeArea(.all, edges: .top)
                
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        
                        Image("KompasLogoWhite")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 140)
                        
                        Spacer()
                        
                        Button(action: {
                            router.navigate(to: .bookmark)
                        }, label: {
                            Image(systemName: "bookmark")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 18, height: 18)
                                .foregroundColor(.white)
                        })

                    }
                    .padding(.horizontal)
                }
            }
            .frame(height: 100)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 0) {
                    ForEach(Array(tabs.enumerated()), id: \.offset) { index, tab in
                        Button(action: {
                            selectedTab = index
                        }) {
                            VStack(spacing: 8) {
                                Text(tab)
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundColor(selectedTab == index ? .white : .white.opacity(0.7))
                                    .lineLimit(1)
                                    .padding(.vertical, 12)
                                    .padding(.horizontal, 16)
                                
                                Rectangle()
                                    .fill(selectedTab == index ? Color.green : Color.clear)
                                    .frame(height: 2)
                            }
                        }
                    }
                }
            }
            .padding(.top, 8)
        }
        .background(Color.colorPrimary)
    }
}
