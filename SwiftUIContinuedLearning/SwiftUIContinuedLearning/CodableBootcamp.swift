//
//  CodableBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 07/05/25.
//

import SwiftUI


// Codable = Decodable + Encodable
struct CustomerModel: Identifiable, Codable {
    let id: String
    let name: String
    let points: Int
    let isPremium: Bool
    
    /*
    //If we confirm Decodable and Encodable manually, then we need to do the below code manually, Codable do all the things automatically behind the scenes
    init(id: String, name: String, points: Int, isPremium: Bool) {
        self.id = id
        self.name = name
        self.points = points
        self.isPremium = isPremium
    }
    
    //Decodable
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case points
        case isPremium
    }
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.name = try container.decode(String.self, forKey: .name)
        self.points = try container.decode(Int.self, forKey: .points)
        self.isPremium = try container.decode(Bool.self, forKey: .isPremium)
    }
    
    //Encodable
    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.points, forKey: .points)
        try container.encode(self.isPremium, forKey: .isPremium)
    }*/
}

class CodableViewModel: ObservableObject {
    @Published var customer: CustomerModel? = nil
    //@Published var customers: [CustomerModel] = []
    
    init () {
        getData()
    }
    
    func getData() {
        guard let data = getJSONData() else {
            return
        }
        print("JSON DATA: \n", data)
        do {
            self.customer = try JSONDecoder().decode(CustomerModel.self, from: data)
        } catch let error {
            print("Error decoding JSON:", error)
        }
        
        /*
        if let localData = try? JSONSerialization.jsonObject(with: data, options: []),
           let dictionary = localData as? [String: Any],
           let id = dictionary["id"] as? String,
           let name = dictionary["name"] as? String,
           let points = dictionary["points"] as? Int,
           let isPremium = dictionary["isPremium"] as? Bool {

            let newCustomer = CustomerModel(id: id, name: name, points: points, isPremium: isPremium)
            print("New Customer: ", newCustomer)
            customer = newCustomer
        }
         */
        
    }
    
    func getJSONData() -> Data? {
        
        let customer = CustomerModel(id: "1231", name: "Emily", points: 100, isPremium: true)
        let jsonData = try? JSONEncoder().encode(customer)
        
        /*
        let dictionary: [String: Any] = [
            "id": "123",
            "name": "Atul",
            "points": 100,
            "isPremium": true
        ]*/
        
        //let jsonData = try? JSONSerialization.data(withJSONObject: dictionary, options: [])
        return jsonData
    }
}


struct CodableBootcamp: View {
    
    @StateObject var vm = CodableViewModel()
    
    var body: some View {
        VStack(spacing: 20) {
            if let customer = vm.customer {
                Text("ID: \(customer.id)")
                Text("Name: \(customer.name)")
                Text("Points: \(customer.points)")
                Text("Premium: \(customer.isPremium ? "Yes" : "No")")
            }
        }
    }
}

#Preview {
    CodableBootcamp()
}
