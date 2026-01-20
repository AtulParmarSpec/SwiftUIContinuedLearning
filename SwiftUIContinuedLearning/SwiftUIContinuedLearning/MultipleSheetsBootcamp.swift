//
//  MultipleSheetsBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 10/04/25.
//

import SwiftUI

struct RandomModel: Identifiable {
    var id: String = UUID().uuidString
    var title: String
}


// 1 - Use a binding
// 2 - Use multiple .sheets
// 3 - Use $item

struct MultipleSheetsBootcamp: View {
    
    //Use in 1 and 2 method
    //@State var selectedModel: RandomModel = RandomModel(title: "STARTING TITLE")
    //@State var showSheet: Bool = false
    //@State var showSheet2: Bool = false
    
    // 3
    @State var selectedModel: RandomModel? = nil
    
    
    
    var body: some View {
        VStack (spacing: 20) {
            
            ForEach(0..<10) { index in
                Button("Button \(index)") {
                    selectedModel = RandomModel(title: "Sheet # \(index)")
                }
                
            }
            
            Button("Button 1") {
                selectedModel = RandomModel(title: "ONE")
                //showSheet.toggle()
            }
            Button("Button 2") {
                selectedModel = RandomModel(title: "TWO")
                //showSheet2.toggle()
            }
        }
        // 1
        /*
        .sheet(isPresented: $showSheet) {
            NextScreen(selectedModel: $selectedModel)
        }*/
        
        // 2
        /*
        .sheet(isPresented: $showSheet) {
            NextScreen(selectedModel: RandomModel(title: "ONE"))
        }
        .sheet(isPresented: $showSheet2) {
            NextScreen(selectedModel: RandomModel(title: "TWO"))
        }
         */
        //3
        .sheet(item: $selectedModel) { model in
            NextScreen(selectedModel: model)
        }
    }
    
    
    
}

#Preview {
    MultipleSheetsBootcamp()
}

struct NextScreen: View {
    
    // 1 - Use a binding
    //@Binding var selectedModel: RandomModel
    let selectedModel: RandomModel
    
    var body: some View {
        Text(selectedModel.title)
            .font(.largeTitle)
    }
}
