//
//  FeatureUnavailableSheet.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//


import SwiftUI

struct FeatureUnavailableSheet: View {
    let onDismiss: () -> Void

    var body: some View {
        VStack(spacing: 16) {
            
            Spacer()
            
            Image(systemName: "wrench.and.screwdriver")
                .resizable()
                .scaledToFit()
                .frame(width: 96, height: 96)
                .padding(.top, 8)
                .foregroundStyle(Color.colorSecondary)

            Text("Fitur Belum Tersedia")
                .font(.system(size: 20, weight: .semibold))
                .multilineTextAlignment(.center)

            Text("Kami masih menyiapkan fitur ini. Nantikan update selanjutnya ya!")
                .font(.system(size: 15))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Spacer()

            Button(action: onDismiss) {
                Text("Mengerti")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.colorPrimary)
                    .foregroundColor(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    .shadow(radius: 1, y: 1)
            }
            .padding(.bottom)
        }
        .padding(.horizontal, 20)
        .presentationDragIndicator(.visible)
    }
}

struct FeatureUnavailableSheetModifier: ViewModifier {
    @Binding var isPresented: Bool

    func body(content: Content) -> some View {
        content
            .sheet(isPresented: $isPresented) {
                FeatureUnavailableSheet {
                    isPresented = false
                }
                .presentationDetents([.medium])
            }
    }
}

extension View {
    func featureUnavailableSheet(isPresented: Binding<Bool>) -> some View {
        self.modifier(FeatureUnavailableSheetModifier(isPresented: isPresented))
    }
}
