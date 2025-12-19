//
//  TrailingIconLabelStyle.swift
//  Scrumdinger
//
//  Created by Dean Wilson on 16/12/2025.
//

import SwiftUI



struct TrailingIconLibraryStyle: LabelStyle{
    func makeBody(configuration: Configuration) -> some View {
        HStack{
            configuration.title
            configuration.icon
        }
    }
}

extension LabelStyle where Self == TrailingIconLibraryStyle{
    static var trailingIcon: Self { Self() }
}

