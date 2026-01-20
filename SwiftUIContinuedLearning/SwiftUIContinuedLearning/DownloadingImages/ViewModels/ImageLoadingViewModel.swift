//
//  ImageLoadingViewModel.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 14/05/25.
//

import Foundation
import SwiftUI
import Combine

class ImageLoadingViewModel: ObservableObject {
    @Published var image: UIImage? = nil
    @Published var isLoading: Bool = false
    
    var cancellable = Set<AnyCancellable>()
    //let manager = PhotoModelCacheManager.instance //Used Cache
    let manager = PhotoModelFileManager.instance //File manager
    
    let urlString: String
    let imageKey: String
    
    init (url: String, key: String) {
        //urlString = url //Image URL has an issue so i have put static image url below
        urlString = "https://picsum.photos/200"
        imageKey = key
        getImage()
    }
    
    func getImage() {
        if let savedImage = manager.get(key: imageKey) {
            image = savedImage
            //print("Image retrieved from cache!")
            print("Image retrieved from File Manager!")
        } else {
            downloadImage()
        }
    }
    
    func downloadImage() {
        print("Downloading image now!")
        isLoading = true
        guard let url = URL(string: urlString) else {
            isLoading = false
            return
        }
        
        URLSession.shared.dataTaskPublisher(for: url)
            //.map { (data, response) -> UIImage? in
            //   return UIImage(data: data)
            //}
            .map { UIImage(data: $0.data) } //One line code same as above .map
            .receive(on: DispatchQueue.main)
            .sink { [weak self] (_) in
                self?.isLoading = false
            } receiveValue: { [weak self] (returnedImage) in
                guard let self = self,
                      let image = returnedImage else { return }
                self.image = image
                self.manager.add(key: self.imageKey, value: image)
            }
            .store(in: &cancellable)
    }
}
