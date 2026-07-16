//
//  FeedItem.swift
//  InstagramClone
//
//  Created by Erik Valencia Cardona on 16/07/26.
//

import SwiftUI

struct FeedItem: View {
    
    let captionButtons = [
        Asset.heart.name,
        Asset.comment.name,
        Asset.share.name,
        Asset.bookmark.name
    ]
    
    
    
    var body: some View {
        VStack{
            HStack {
                Image(Asset.friend.name)
                Button(action: {}) {
                    Text("ERIKO")
                        .bold()
                }.foregroundStyle(.black)
                Spacer()
                Image( Asset.more.name)
                
            }.padding(.horizontal)
            
            Image(Asset.feedImage.name)
                .resizable()
                .aspectRatio(contentMode: .fit)
            
            VStack (alignment: .leading){
                HStack(spacing: 12) {
                    ForEach( captionButtons, id: \.self) {
                        button in
                        Button(action: {}){ Image( button)
                        }
                        if button == Asset.share.name { Spacer()
                        }
                    }
                }
                Button(action: {}) {Text("100 Likes")
                        .font(.system(size:14))
                        .bold()
                }.foregroundColor(.black)
                HStack(spacing: 4){
                    Button(action: {} ) {
                        Text("ERIKO")
                            .bold()
                    }.foregroundColor(.black)
                    Text("Hello World")
                } // User caption
                
                HStack {
                    Image(Asset.friend.name)
                    TextField("Add comment", text:.constant(""))
                    Button(action: {}) {
                        Image(Asset.plus.name)
                    }
                }// comment
                Text("10 minutes ago")
                    .font(.caption)
                    .foregroundColor(Color(.systemGray3))
            }.padding(.horizontal,4)
            Spacer()
        }
        
    }
    
}

#Preview {
    FeedItem()
}
