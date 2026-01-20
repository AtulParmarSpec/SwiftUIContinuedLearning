//
//  DownloadingImagesRow.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 14/05/25.
//

import SwiftUI

struct DownloadingImagesRow: View {
    
    let model: PhotoModel
    
    var body: some View {
        HStack {
            DownloadingImageView(url: model.url, key: "\(model.id)")
                .frame(width: 75, height: 75)
            
            VStack (alignment: .leading){
                Text(model.title)
                    .font(.headline)
                Text(model.url)
                    .foregroundStyle(.secondary)
                    .italic()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

#Preview (traits: .sizeThatFitsLayout){
    DownloadingImagesRow(model: PhotoModel(id: 1, albumId: 1, title: "Title", url: "https://picsum.photos/200", thumbnailUrl: "https://picsum.photos/200"))
        .padding()
}
