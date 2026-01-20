//
//  CoreDataRelationshipsBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 22/04/25.
//

import SwiftUI
import CoreData

// 3 Entities
// BusinessEntity
// DepartmentEntity
// EmployeeEntity

class CoreDataManager {
    static let shared = CoreDataManager()
    
    let container: NSPersistentContainer
    let context: NSManagedObjectContext
    
    private init() {
        container = NSPersistentContainer(name: "CoreDataContainer")
        container.loadPersistentStores { description, error in
            /*
            guard error == nil else {
                fatalError("Failed to load CoreData persistent stores: \(error!)")
            }*/
            
            if let error = error {
                print("Error loading CoreData persistent stores:",error.localizedDescription)
            } else {
                print("Successfully loaded CoreData persistent stores")
            }
        }
        context = container.viewContext
    }
    
    func save() {
        do {
            try context.save()
            print("Saved...")
        } catch let error {
            print("Error saving CoreData context", error)
        }
    }
}

class CoreDataRelationshipsViewModel: ObservableObject {
    let manager = CoreDataManager.shared
    @Published var businesses: [BusinessEntity] = []
    @Published var departments: [DepartmentEntity] = []
    @Published var employees: [EmployeeEntity] = []
    
    init () {
        getBusinesses()
        getDepartment()
        getEmployees()
    }
    
    func getBusinesses() {
        let request: NSFetchRequest<BusinessEntity> = BusinessEntity.fetchRequest()
        
        //let sort = NSSortDescriptor(key: "name", ascending: true)
        let sort = NSSortDescriptor(keyPath: \BusinessEntity.name, ascending: true)
        request.sortDescriptors = [sort]
        
        //let filter = NSPredicate(format: "name CONTAINS[cd] 'Apple'")
        let filter = NSPredicate(format: "name == %@", "Apple")
        request.predicate = filter
        
        do {
            businesses = try manager.context.fetch(request)
        } catch {
            print("Error fetching businesses:", error)
        }
    }
    
    func getDepartment() {
        let request: NSFetchRequest<DepartmentEntity> = DepartmentEntity.fetchRequest()
        do {
            departments = try manager.context.fetch(request)
        } catch {
            print("Error fetching businesses:", error)
        }
    }
    
    func getEmployees() {
        let request: NSFetchRequest<EmployeeEntity> = EmployeeEntity.fetchRequest()
        do {
            employees = try manager.context.fetch(request)
        } catch {
            print("Error fetching businesses:", error)
        }
    }
    
    func getEmployees(forBusiness business: BusinessEntity) {
        let request: NSFetchRequest<EmployeeEntity> = EmployeeEntity.fetchRequest()
        
        let filter = NSPredicate(format: "business == %@", business)
        request.predicate = filter
        
        do {
            employees = try manager.context.fetch(request)
        } catch {
            print("Error fetching businesses:", error)
        }
    }
    
    func updateBusiness() {
        let existingBusiness = businesses[3]
        existingBusiness.addToDepartments(departments[2])
        save()
    }
    
    func addBusiness() {
        /*
        let newBusiness = BusinessEntity(context: manager.context)
        newBusiness.name = "Apple"
         */
        
        let newBusiness = BusinessEntity(context: manager.context)
        newBusiness.name = "Facebook"
        
        // Add existing department to the new business.
        //newBusiness.departments = [departments[0], departments[1]]
        
        // Add exising emplyee to the new business
        //newBusiness.employees = [employees[1]]
        
        // Add new business to existing department
        //newBusiness.addToDepartments(<#T##value: DepartmentEntity##DepartmentEntity#>)
        
        // Add new business to existing employee
        //newBusiness.addToEmployees(<#T##value: EmployeeEntity##EmployeeEntity#>)
        
        save()
        //businesses.append(newBusiness)
    }
    
    func addDepartment() {
        /*
        let newDepartment = DepartmentEntity(context: manager.context)
        newDepartment.name = "Marketing"
        newDepartment.businesses = [businesses.first!]
         */
        let newDepartment = DepartmentEntity(context: manager.context)
        newDepartment.name = "Finance"
        newDepartment.businesses = [businesses[0], businesses[1], businesses[2]]
        
        //Add existing emplyee to the repartment using two methods
        //1
        //newDepartment.employees = [employees[1]]
        //2
        newDepartment.addToEmployees(employees[1])
        
        
        save()
    }
    
    func addEmplyee() {
        /*
        let newEmployee = EmployeeEntity(context: manager.context)
        newEmployee.age = 30
        newEmployee.name = "John Doe"
        newEmployee.dateJoined = Date()
        
        newEmployee.business = businesses.first!
        newEmployee.department = departments.first!
        */
        let newEmployee = EmployeeEntity(context: manager.context)
        newEmployee.age = 21
        newEmployee.name = "Raju"
        newEmployee.dateJoined = Date()
        
        newEmployee.business = businesses[4]
        newEmployee.department = departments[1]
        
        save()
    }
    
    func deleteDepartment() {
        
        let department = departments[1]
        manager.context.delete(department)
        save()
        
    }
    
    func save() {
        
        businesses.removeAll()
        departments.removeAll()
        employees.removeAll()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.manager.save()
            self.getBusinesses()
            self.getDepartment()
            self.getEmployees()
        }
    }
}

struct CoreDataRelationshipsBootcamp: View {
    
    @StateObject var vm = CoreDataRelationshipsViewModel()
    
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack (spacing: 20) {
                    
                    Button {
                        //vm.addBusiness()
                        //vm.addDepartment()
                        //vm.addEmplyee()
                        //vm.updateBusiness()
                        //vm.getEmployees(forBusiness: vm.businesses.first!)
                        vm.deleteDepartment()
                    } label: {
                        Text("Perform Action")
                            .foregroundStyle(.white)
                            .frame(height: 55)
                            .frame(maxWidth: .infinity)
                            .background(Color.blue)
                            .cornerRadius(10)
                    }

                    ScrollView (.horizontal, showsIndicators: true){
                        HStack (alignment: .top, content: {
                          ForEach(vm.businesses, id: \.self) { business in
                              BusinessView(entity: business)
                            }
                        })
                    }
                    
                    ScrollView (.horizontal, showsIndicators: true){
                        HStack (alignment: .top, content: {
                          ForEach(vm.departments, id: \.self) { department in
                              DepartmentView(entity: department)
                            }
                        })
                    }
                    
                    ScrollView (.horizontal, showsIndicators: true){
                        HStack (alignment: .top, content: {
                            ForEach(vm.employees, id: \.self) { employee in
                                EmployeeView(entity: employee)
                            }
                        })
                    }
                }
                .padding()
            }
            .navigationTitle("Relationships")
        }
    }
}

#Preview {
    CoreDataRelationshipsBootcamp()
}

struct BusinessView: View {
    
    let entity: BusinessEntity
    
    var body: some View {
        VStack (alignment: .leading, spacing: 20, content: {
            Text(entity.name ?? "No Name")
                .fontWeight(.bold)
            
            if let departments = entity.departments?.allObjects as? [DepartmentEntity] {
                Text("Departments:")
                    .fontWeight(.bold)
                ForEach(departments) { department in
                    Text(department.name ?? "No Name")
                        .fontWeight(.light)
                }
            }
            
            if let employees = entity.employees?.allObjects as? [EmployeeEntity] {
                Text("Employees:")
                    .fontWeight(.bold)
                ForEach(employees) { employee in
                    Text(employee.name ?? "No Name")
                        .fontWeight(.light)
                }
            }
            
        })
        .padding()
        .frame(maxWidth: 300, alignment: .leading)
        .background(Color.gray.opacity(0.5))
        .cornerRadius(10)
        .shadow(radius: 10)
    }
}


struct DepartmentView: View {
    
    let entity: DepartmentEntity
    
    var body: some View {
        VStack (alignment: .leading, spacing: 20, content: {
            Text(entity.name ?? "No Name")
                .fontWeight(.bold)
            
            if let businesses = entity.businesses?.allObjects as? [BusinessEntity] {
                Text("Businesses:")
                    .fontWeight(.bold)
                ForEach(businesses) { business in
                    Text(business.name ?? "No Name")
                        .fontWeight(.light)
                }
            }
            
            if let employees = entity.employees?.allObjects as? [EmployeeEntity] {
                Text("Employees:")
                    .fontWeight(.bold)
                ForEach(employees) { employee in
                    Text(employee.name ?? "No Name")
                        .fontWeight(.light)
                }
            }
            
        })
        .padding()
        .frame(maxWidth: 300, alignment: .leading)
        .background(Color.green.opacity(0.5))
        .cornerRadius(10)
        .shadow(radius: 10)
    }
}


struct EmployeeView: View {
    
    let entity: EmployeeEntity
    
    var body: some View {
        VStack (alignment: .leading, spacing: 20, content: {
            Text("name: \(entity.name ?? "No Name")")
                .fontWeight(.bold)
            
            Text("Age: \(entity.age)")
            Text("Date Joined: \(entity.dateJoined ?? Date())")
            
            Text("Business")
                .fontWeight(.bold)
            
            Text(entity.business?.name ?? "")
            
            Text("Department")
                .fontWeight(.bold)
            
            Text(entity.department?.name ?? "")
            
        })
        .padding()
        .frame(maxWidth: 300, alignment: .leading)
        .background(Color.blue.opacity(0.5))
        .cornerRadius(10)
        .shadow(radius: 10)
    }
}
