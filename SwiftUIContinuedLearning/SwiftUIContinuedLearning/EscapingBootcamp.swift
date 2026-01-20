//
//  EscapingBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 06/05/25.
//

import SwiftUI

class EscapingViewModel: ObservableObject {
    @Published var text: String = "Hello"
    
    
    
    func getData() {
//        let newData = downloadData2()
//        text = newData
        
//        downloadData2 { returnedData in
//            text = returnedData
//        }
        
//        downloadData3 { returnedData in
//            self.text = returnedData //Strong reference of this class
//        }
        
//        downloadData3 { [weak self] returnedData in
//            self?.text = returnedData //Weak reference of this class
//        }
        
//        downloadData4 { [weak self] returnedData in
//            self?.text = returnedData.data
//        }
        
        downloadData5 { [weak self] returnedData in
            self?.text = returnedData.data
        }
    }
    
    //synchronous
    func downloadData() -> String {
        return "New Data...!"
    }
    
    //Asynchronous
    // function return "-> Void" or "-> ()" both are same.
    func downloadData2(completionHandler: (_ data: String) -> Void ) {
        completionHandler("New Data..!")
    }
    
    func downloadData3(completionHandler: @escaping (_ data: String) -> () ) {
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            completionHandler("New Data..3 !")
        }
    }
    
    func downloadData4(completionHandler: @escaping (DownloadResult) -> Void ) {
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            let result = DownloadResult(data: "New Data..4 !")
            completionHandler(result)
        }
    }
    
    func downloadData5(completionHandler: @escaping DownloadCompletion ) {
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            let result = DownloadResult(data: "New Data..5 !")
            completionHandler(result)
        }
    }
    
}

struct DownloadResult {
    let data: String
}

typealias DownloadCompletion = (DownloadResult) -> ()

struct EscapingBootcamp: View {
    
    @StateObject var vm: EscapingViewModel = .init()
    
    var body: some View {
        Text(vm.text)
            .font(.largeTitle)
            .fontWeight(.bold)
            .foregroundStyle(.blue)
            .onTapGesture {
                vm.getData()
            }
    }
}

#Preview {
    EscapingBootcamp()
}
