//
//  WeakSelfBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 06/05/25.
//

import SwiftUI

struct WeakSelfBootcamp: View {
    
    @AppStorage("count") var count:Int?
    
    init() {
        count = 0
    }
    
    var body: some View {
        NavigationStack {
            NavigationLink(destination: weekSelfSecondScreen())
            {
                Text("Tap me")
            }
            .navigationTitle(Text("Screen 1"))
        }
        .overlay(
            Text("\(count ?? 0)")
                .font(.largeTitle)
                .padding()
                .background(.green)
                .cornerRadius(10)
            , alignment: .topTrailing
        )
    }
}

struct weekSelfSecondScreen: View {
    
    @StateObject var vm = WeekSelfSecondScreenViewModel()
    
    var body: some View {
        Text("Second View")
            .font(.largeTitle)
            .foregroundStyle(.red)
        
        if let data = vm.data {
            Text(data)
        }
    }
}

class WeekSelfSecondScreenViewModel: ObservableObject {
    @Published var data: String? = nil
    
    init() {
        print("INITALIZE NOW")
        let currentCount = UserDefaults.standard.integer(forKey: "count")
        UserDefaults.standard.set(currentCount + 1, forKey: "count")
        getData()
    }
    
    deinit {
        print("DEINITIALIZE NOW")
        let currentCount = UserDefaults.standard.integer(forKey: "count")
        UserDefaults.standard.set(currentCount  - 1, forKey: "count")
    }
    
    func getData() {
//        DispatchQueue.global().async {
//            self.data = "New Data ...!"
//        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 500) { [weak self] in
            self?.data = "New Data ...!"
        }
    }
}

#Preview {
    WeakSelfBootcamp()
}
