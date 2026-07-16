//
//  Navigation.swift
//  InstagramClone
//
//  Created by Erik Valencia Cardona on 16/07/26.
//

import SwiftUI

struct Navigation: View {
    var body: some View {
        HStack {
            Image(Asset.logo.name)
            Spacer()
            ForEach(["add", "heart", "messenger"],
                    id: \.self) { imageName in
            NavigationLink(
                destination: Text(imageName)) {
                    Image(imageName)
                }
            }
        }
    }
}

#Preview {
    Navigation()
}
