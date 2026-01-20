//
//  FileManagerBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 12/05/25.
//

import SwiftUI

class LocalFileManager {
    
    static let shared = LocalFileManager()
    let folderName = "MyApp_Images"
    
    init() {
        createFolderIfNeeded()
    }
    
    func createFolderIfNeeded() {
        guard
            let path = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first?.appendingPathComponent(folderName).path() else {
            print("Error creating folder")
            return
        }
        
        if !FileManager.default.fileExists(atPath: path) {
            do {
                try FileManager.default.createDirectory(atPath: path, withIntermediateDirectories: true, attributes: nil)
                print("Successfully created folder")
            } catch let error {
                print("Error creating folder: \(error.localizedDescription)")
            }
        }
    }
    
    func deleteFlder() {
        guard
            let path = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first?.appendingPathComponent(folderName).path() else {
            print("Error creating folder")
            return
        }
        
        do {
            try FileManager.default.removeItem(atPath: path)
            print("Folder deleted successfully")
        } catch let error {
            print("Error deleting folder: \(error.localizedDescription)")
        }
    }
    
    func saveImage(_ image: UIImage, name: String) -> String {
        guard
            let data = image.jpegData(compressionQuality: 0.5),
            let path = getPathForImage(named: name) else {
            return "Error getting data"
        }
        
        do {
            try data.write(to: path)
            print("Path: ",path.path())
            return "Image saved successfully"
        } catch let error {
            return "Error saving image: \(error.localizedDescription)"
        }
    }
    
    func getImage(name: String) -> UIImage? {
        guard
            let path = getPathForImage(named: name)?.path(),
            FileManager.default.fileExists(atPath: path) else {
            print("Error getting path")
            return nil
        }
        
        return UIImage(contentsOfFile: path)
    }
    
    func deleteImage(name: String) -> String {
        guard
            let path = getPathForImage(named: name)?.path(),
            FileManager.default.fileExists(atPath: path) else {
            return "Error getting path"
        }
        
        do {
            try FileManager.default.removeItem(atPath: path)
            return "Image deleted successfully"
        } catch let error {
            return "error deleting image: \(error.localizedDescription)"
        }
    }
    
    func getPathForImage(named: String) -> URL? {
        guard
            let path = FileManager
                .default
                .urls(for: .cachesDirectory, in: .userDomainMask)
                .first?
                .appendingPathComponent(folderName)
                .appendingPathComponent("\(named).jpg") else {
            print("Error creating file path")
            return nil
        }
        return path
    }
}

class FimeManagerViewModel: ObservableObject {
    @Published var image: UIImage? = nil
    let imageName = "DummyImage"
    let manager = LocalFileManager.shared
    @Published var infoMessage: String = ""
    
    init () {
        getImageFromAssetsFoleder()
//        getImageFromFileManager()
    }
    
    func getImageFromAssetsFoleder() {
        image = UIImage(named: imageName)
    }
    
    func getImageFromFileManager() {
        image = manager.getImage(name: imageName)
    }
    
    func saveImage() {
        guard let image = image else { return }
        infoMessage = manager.saveImage(image, name: imageName)
    }
    
    func deleteImage() {
        infoMessage = manager.deleteImage(name: imageName)
        manager.deleteFlder()
    }
}

struct FileManagerBootcamp: View {
    
    @StateObject var vm = FimeManagerViewModel()
    
    var body: some View {
        NavigationStack {
            VStack {
                if let image = vm.image {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 200, height: 200)
                        .clipped()
                        .cornerRadius(10)
                }
                
                HStack {
                    Button {
                        vm.saveImage()
                    } label: {
                        Text("Save to FM")
                            .foregroundColor(.white)
                            .padding()
                            .padding(.horizontal)
                            .background(Color.blue)
                            .cornerRadius(10)
                    }
                    
                    Button {
                        vm.deleteImage()
                    } label: {
                        Text("Delete from FM")
                            .foregroundColor(.white)
                            .padding()
                            .padding(.horizontal)
                            .background(Color.red)
                            .cornerRadius(10)
                    }
                }
                
                Text(vm.infoMessage)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.secondary)

                
                Spacer()
            }
            .navigationTitle(Text("File Manager"))
        }
    }
}

#Preview {
    FileManagerBootcamp()
}
