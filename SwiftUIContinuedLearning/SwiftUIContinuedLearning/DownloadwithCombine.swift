//
//  DownloadwithCombine.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 08/05/25.
//

import SwiftUI
import Combine

struct PostModel: Identifiable, Codable {
    var userId: Int
    var id: Int
    var title: String
    var body: String
}

class DownloadwithCombineViewModel: ObservableObject {
    @Published var posts: [PostModel] = []
    var cancellables = Set<AnyCancellable>()
    
    init() {
        getPosts()
    }
    
    func getPosts() {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/posts") else { return }
        
        // Combine descussion
        /*
        //1. Sign up for monthly subsription for package to be delivered
        //2. The company would make the package behind the scene.
        //3. received the package at your front door
        //4. Make sure the box isn't damaged
        //5. open and make sure the item is correct.
        //6. Use the item..
        //7. Cancellable at the any time!!
        
        //1. create publisher
        //2. subscribe publisher on background thread.
        //3. receive on main thread.
        //4. tryMap (check that the data is good)
        //5. decode (decode data into PostModels)
        //6. sink (put the item into our app)
        //7. store (cancel subscription if needed)
        */
        
        /*
        URLSession.shared.dataTaskPublisher(for: url) //#1
            .subscribe(on: DispatchQueue.global(qos: .background))//#2 (Optional)
            .receive(on: DispatchQueue.main)//#3
            .tryMap { (data, response) -> Data in//#4
                guard let response = response as? HTTPURLResponse,
                      response.statusCode >= 200 && response.statusCode < 300 else {
                    throw URLError(.badServerResponse)
                }
                return data
            }
            .decode(type: [PostModel].self, decoder: JSONDecoder())//#5
            .sink { (completion) in //#6
                print("COMPLETION: \(completion)")
                switch completion {
                case.finished:
                    print("finished!")
                case .failure(let error):
                    print("ERROR: \(error)")
                }
            } receiveValue: { [weak self] (returnedPosts) in
                self?.posts = returnedPosts
            }
            .store(in: &cancellables)//#7
        */
        
       
        URLSession.shared.dataTaskPublisher(for: url) //#1
            .receive(on: DispatchQueue.main)//#3
            .tryMap(handleOutput)//#4
            .decode(type: [PostModel].self, decoder: JSONDecoder())//#5
            .replaceError(with: [])
            .sink(receiveValue: { [weak self] (returnedPosts) in //#6
                self?.posts = returnedPosts
            })
            .store(in: &cancellables)//#7
       
    }
    
    func handleOutput(output: URLSession.DataTaskPublisher.Output) throws -> Data {
        guard let response = output.response as? HTTPURLResponse,
              response.statusCode >= 200 && response.statusCode < 300 else {
                  throw URLError(.badServerResponse)
        }
        return output.data
    }
}

struct DownloadwithCombine: View {
    
    @StateObject var vm = DownloadwithCombineViewModel()
    
    var body: some View {
        List {
            ForEach(vm.posts) { post in
                VStack (alignment: .leading) {
                    Text(post.title)
                        .font(.headline)
                    Text(post.body)
                        .foregroundStyle(.gray)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }
}

#Preview {
    DownloadwithCombine()
}
