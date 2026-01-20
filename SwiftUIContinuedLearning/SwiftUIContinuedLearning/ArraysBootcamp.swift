//
//  ArraysBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 16/04/25.
//

import SwiftUI

//Model
struct UserModel: Identifiable {
    let id: UUID = UUID()
    let name: String?
    let points: Int
    let isVerified: Bool
}

//ViewModel
class ArrayModificationViewModel: ObservableObject {
    @Published var users: [UserModel] = []
    @Published var filteredUsers: [UserModel] = []
    @Published var mappedUsers: [String] = []
    
    init () {
        getUsers()
        updateFilteredUsers()
    }
    
    func updateFilteredUsers() {
        
        /*
        // Sort
        filteredUsers = users.sorted { (user1, user2) -> Bool in
            return user1.points > user2.points
        }
         
        // Filter
        filteredUsers = users.filter({ (user) -> Bool in
            //return user.points > 500
            return user.isVerified
        })
         
         // Map
        mappedUsers = users.map({ (user) -> String in
            return user.name ?? "ERROR"
        })
        
        mappedUsers = users.compactMap({ (user) -> String? in
            return user.name
        })
         */
        
        /*
        // Sort
        let sortedUsers = users.sorted { $0.points > $1.points }
        // Filter
        filteredUsers = sortedUsers.filter { $0.isVerified }
        
        // Map
        //mappedUsers = users.map({ $0.name ?? "ERROR"})
        mappedUsers = users.compactMap({ $0.name })
         */
        
        /*
        let sortedUser = users.sorted { $0.points > $1.points }
        let filteredUser = sortedUser.filter { $0.isVerified }
        mappedUsers = filteredUser.compactMap(\.name)
        */
        mappedUsers = users
                        .sorted { $0.points > $1.points }
                        .filter { $0.isVerified }
                        .compactMap({$0.name})
    }
    
    func getUsers() {
        let user1 = UserModel(name: "Atul", points: 100, isVerified: true)
        let user2 = UserModel(name: "Amit", points: 0, isVerified: false)
        let user3 = UserModel(name: "Rohit", points: 300, isVerified: true)
        let user4 = UserModel(name: nil, points: 400, isVerified: false)
        let user5 = UserModel(name: "Vishal", points: 0, isVerified: true)
        let user6 = UserModel(name: "Prateek", points: 600, isVerified: false)
        let user7 = UserModel(name: nil, points: 700, isVerified: true)
        let user8 = UserModel(name: "Sagar", points: 800, isVerified: false)
        let user9 = UserModel(name: "Ankit", points: 900, isVerified: true)
        let user10 = UserModel(name: "Jatin", points: 1000, isVerified: false)
        
        users = [user1, user2, user3, user4, user5, user6, user7, user8, user9, user10]
    }
}

//View
struct ArraysBootcamp: View {
    
    @StateObject var vm = ArrayModificationViewModel()
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                /*
                ForEach(vm.filteredUsers) { user in
                    VStack (alignment: .leading){
                        Text(user.name)
                            .font(.headline)
                        HStack {
                            Text("Points: \(user.points)")
                            Spacer()
                            if user.isVerified {
                                Image(systemName: "flame.fill")
                            }
                        }
                    }
                    .foregroundStyle(.white)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(10)
                    .padding(.horizontal)
                }
                */
                
                ForEach(vm.mappedUsers, id: \.self) { name in
                    Text(name)
                        .font(.title)
                }
            }
        }
    }
}

#Preview {
    ArraysBootcamp()
}
