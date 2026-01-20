//
//  SubscribersBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 12/05/25.
//

import SwiftUI
import Combine

class SubscriberViewModel: ObservableObject {
    @Published var count:Int = 0
    var cancellables = Set<AnyCancellable>()
    
    @Published var textFieldValue: String = ""
    @Published var textIsValid: Bool = false
    
    @Published var showButton: Bool = false
    
    init () {
        setUpTimer()
        addTextFieldSubscriber()
        addButtonSubscriber()
    }
    
    func addTextFieldSubscriber() {
        $textFieldValue
            .debounce(for: 0.5, scheduler: DispatchQueue.main) //debounce: The time the publisher should wait before publishing an element.
            .map { (text) -> Bool in
                if text.count > 3 {
                    return true
                }
                return false
            }
            //.assign(to: \.textIsValid, on: self) //Here .assign and .sink both are works same.
            .sink { [weak self] valid in
                guard let self = self else { return }
                self.textIsValid = valid
            }
            .store(in: &cancellables)
    }
    
    func setUpTimer() {
        Timer
            .publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                
                guard let self = self else { return }
                
                self.count += 1
                
//                if self.count == 10 {
//                    for item in self.cancellables {
//                        item.cancel()
//                    }
//                }
            }
            .store(in: &cancellables)
    }
    
    func addButtonSubscriber() {
        $textIsValid
            .combineLatest($count)
            .sink { [weak self] isValid, count in
                guard let self = self else { return }
                if isValid && count >= 10 {
                    self.showButton = true
                } else {
                    self.showButton = false
                }
            }
            .store(in: &cancellables)
    }
}

struct SubscribersBootcamp: View {
    
    @StateObject var vm = SubscriberViewModel()
    
    var body: some View {
        VStack {
            Text("\(vm.count)")
                .font(.largeTitle)
            
//            Text("\(vm.textIsValid)")
//                .font(.largeTitle)
            
            TextField("Enter Text", text: $vm.textFieldValue)
                .padding(.leading)
                .frame(height: 55)
                .font(.headline)
                .background(Color.gray.opacity(0.2))
                .cornerRadius(10)
                .overlay(
                    ZStack {
                        Image(systemName: "xmark")
                            .foregroundColor(.red)
                            .opacity(
                                vm.textFieldValue.count < 1 ? 0 : vm.textIsValid ? 0 : 1)
                        Image(systemName: "checkmark")
                            .foregroundColor(.green)
                            .opacity(vm.textIsValid ? 1 : 0)
                    }
                        .font(.title)
                        .padding(.trailing)
                    , alignment: .trailing
                )
                
            
            Button {
                
            } label: {
                Text("Submit".uppercased())
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(height: 55)
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .cornerRadius(10)
                    .opacity(vm.showButton ? 1 : 0.5)
            }
            .disabled(!vm.showButton)

        }
        .padding()
    }
}

#Preview {
    SubscribersBootcamp()
}
