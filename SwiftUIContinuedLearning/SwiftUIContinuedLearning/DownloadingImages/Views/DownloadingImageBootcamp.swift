//
//  DownloadingImageBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 14/05/25.
//

import SwiftUI

//Codable
//Background thread
//Weak self
//Combine
//Publisher and Subscribers
//FileManager
//NSCache

struct DownloadingImageBootcamp: View {
    
    @StateObject var vm = DownloadingImagesViewModel()
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(vm.dataArray) { model in
                    DownloadingImagesRow(model: model)
                }
            }
            .listStyle(PlainListStyle())
            .navigationTitle("Downloading Image!")
        }
    }
}

#Preview {
    DownloadingImageBootcamp()
}
