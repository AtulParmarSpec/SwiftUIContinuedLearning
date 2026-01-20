//
//  CoreDataBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 22/04/25.
//

import SwiftUI
import CoreData

// View - UI
// Model - Data point
// ViewModel - Manages the data for a view


//ViewModel
class CoreDataViewModel: ObservableObject {
    
    let container: NSPersistentContainer
    @Published var saveEntities:[FruitEntity] = []
    
    init() {
        container = NSPersistentContainer(name: "FruitsContainer")
        container.loadPersistentStores { description, error in
            if let error = error {
                print("Error loading core data:", error)
            } else {
                print("Successfully loaded core data!")
            }
        }
        
        fetchFruits()
    }
    
    func fetchFruits() {
        let request = NSFetchRequest<FruitEntity>(entityName: "FruitEntity")
        do {
            saveEntities = try container.viewContext.fetch(request)
        } catch {
            print("Error fetching fruits:", error)
        }
    }
    
    func addFruit(_ name: String) {
        let newFruit = FruitEntity(context: container.viewContext)
        newFruit.name = name
        saveData()
    }
    
    func updateFruit(_ entity: FruitEntity) {
        let currentName = entity.name ?? ""
        entity.name = currentName + "!"
        saveData()
    }
    
    func deleteFruit(_ indexSet: IndexSet) {
        guard let index = indexSet.first else { return }
        let entity = saveEntities[index]
        container.viewContext.delete(entity)
        saveData()
    }
    
    func saveData() {
        do {
            try container.viewContext.save()
            fetchFruits()
        } catch let error {
            print("Eoor saving data:", error)
        }
    }
}


//View
struct CoreDataBootcamp: View {
    
    @StateObject var vm = CoreDataViewModel()
    @State var textFieldText: String = ""
    
    var body: some View {
        NavigationStack {
            
            VStack (spacing: 20){
                TextField("Add fruit here", text: $textFieldText)
                    .font(.headline)
                    .padding()
                    .frame(height: 55)
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(10)
                    
                
                
                Button {
                    guard !textFieldText.isEmpty else { return }
                    vm.addFruit(textFieldText)
                    textFieldText = ""
                } label: {
                    Text("Add")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(height: 55)
                        .frame(maxWidth: .infinity)
                        .background(Color.blue)
                        .cornerRadius(10)
                }
                
                List {
                    ForEach(vm.saveEntities) { fruit in
                        Text(fruit.name ?? "No name")
                            .onTapGesture {
                                vm.updateFruit(fruit)
                            }
                    }
                    .onDelete(perform: vm.deleteFruit)
                    
                }
                .listStyle(PlainListStyle())
                
            }
            .padding(.horizontal)
            .navigationBarTitle("Fruits")
        }
    }
}

#Preview {
    CoreDataBootcamp()
}
