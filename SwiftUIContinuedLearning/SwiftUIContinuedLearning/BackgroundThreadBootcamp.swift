//
//  BackgroundThreadBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 06/05/25.
//

import SwiftUI

class BackgroundThreadViewModel: ObservableObject {
    
    @Published var dataArray: [String] = []
    
    func fetchData() {
        DispatchQueue.global(qos: .background).async {
            let newData = self.downloadData()
            
            print("CHECK 1 isMainThread: ", Thread.isMainThread)
            print("CHECK 1 current: ", Thread.current)
            
            DispatchQueue.main.async {
                self.dataArray = newData
                print("CHECK 2 isMainThread: ", Thread.isMainThread)
                print("CHECK 2 current: ", Thread.current)
            }
        }
    }
    
    func downloadData() -> [String] {
        var data: [String] = []
        for x in 0..<100 {
            data.append("Item \(x)")
            print(data)
        }
        return data
    }
    
}

struct BackgroundThreadBootcamp: View {
    
    @StateObject var vm = BackgroundThreadViewModel()
    
    var body: some View {
        ScrollView {
            LazyVStack (spacing: 10){
                Text("LOAD DATA")
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .onTapGesture {
                        vm.fetchData()
                    }
                
                
                ForEach(vm.dataArray, id: \.self) { item in
                    Text(item)
                        .font(.headline)
                        .foregroundStyle(.red)
                }
                
            }
        }
    }
}

#Preview {
    BackgroundThreadBootcamp()
}
