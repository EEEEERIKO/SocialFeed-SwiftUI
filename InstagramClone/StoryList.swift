//
//  StoryList.swift
//  InstagramClone
//
//  Created by Erik Valencia Cardona on 16/07/26.
//

import SwiftUI

struct StoryList: View {
    static let imageNames = [
        Asset.avatar0.name,
        Asset.avatar1.name,
        Asset.avatar2.name,
        Asset.avatar3.name,
        Asset.avatar2.name,
        Asset.avatar0.name,
        Asset.avatar1.name,
        Asset.avatar1.name,
        Asset.avatar3.name,
        Asset.avatar2.name,
        Asset.avatar0.name,

    ]
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                ForEach(Array(StoryList.imageNames.enumerated()), id: \.offset)
                    { index, name in
                        VStack(spacing: 0) {
                            Story(imageName: name)
                            Text(name)
                                .font(.system(size: 12))
                        }

                    }
            }.padding(.vertical)
        }
    }
}

#Preview {
    StoryList()
}
