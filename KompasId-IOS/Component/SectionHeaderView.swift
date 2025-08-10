//
//  SectionHeaderView.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//

import SwiftUI

struct SectionHeaderView: View {
    let title: String
    var isArrowVisible: Bool = true
    var hasOrangeLine: Bool = true
    
    var body: some View {
        HStack {
            if hasOrangeLine {
                Rectangle()
                    .fill(Color.colorSecondary)
                    .frame(width: 4, height: 20)
            }
            
            Text(title)
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(Color.colorPrimary)
            
            Spacer()
            
            if isArrowVisible {
                Image(systemName: "chevron.right")
                    .foregroundColor(Color.colorPrimary)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 12)
        .background(Color(.systemBackground))
    }
}
