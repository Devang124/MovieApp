//
//  CategoryTabView.swift
//  MovieApp
//
//  Created by Devang Parmar on 10/04/26.
//

import SwiftUI

struct CategoryTabView: View {
    @Namespace private var animation
    @Binding var selectedCategory: MovieCategory

    var body: some View {

        ScrollView(.horizontal, showsIndicators: false) {

            HStack(spacing: 16) {

                ForEach(MovieCategory.allCases, id: \.self) { category in

                    VStack(spacing: 8) {
                        Text(category.rawValue)
                            .font(.system(size: 16, weight: selectedCategory == category ? .semibold : .regular))
                            .foregroundColor(selectedCategory == category ? .primary : .secondary)
                            
                        ZStack {
                            if selectedCategory == category {
                                Rectangle()
                                    .fill(Color.blue)
                                    .frame(height: 4)
                                    .cornerRadius(2)
                                    .matchedGeometryEffect(id: "indicator", in: animation)
                            } else {
                                Rectangle()
                                    .fill(Color.clear)
                                    .frame(height: 4)
                            }
                        }
                    }
                    .fixedSize()
                    .onTapGesture {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                            selectedCategory = category
                        }
                    }
                }
            }
            .padding(.horizontal)
        }
    }
}
