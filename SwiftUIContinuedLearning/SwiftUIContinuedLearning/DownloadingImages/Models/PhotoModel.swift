//
//  PhotoModel.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 14/05/25.
//

import Foundation

/*
 {
     "albumId": 1,
     "id": 1,
     "title": "accusamus beatae ad facilis cum similique qui sunt",
     "url": "https://via.placeholder.com/600/92c952",
     "thumbnailUrl": "https://via.placeholder.com/150/92c952"
   }
 */

struct PhotoModel: Identifiable, Codable {
    var id: Int
    var albumId: Int
    var title: String
    var url: String
    var thumbnailUrl: String
}
