//
//  BooksAPIClient.swift
//  booklist
//
//  Created by 小島愛実 on 2026/05/15.
//

import Foundation
import SwiftUI

class BooksAPIClient: ObservableObject {
    @Published var books: BookResponse?
    private let apiClient = APIClient()
    private var searchTask: Task<Void, Never>?
    
    func fetchBooks(queryString: String) {
        searchTask?.cancel()
        print("fetchBooks called with:", queryString)  
        searchTask = Task {
            try? await Task.sleep(nanoseconds: 500_000_000)
            
            guard !Task.isCancelled else { return }
            guard !queryString.isEmpty else { return }
            
            let encodedQuery =
            queryString.addingPercentEncoding(
                withAllowedCharacters: .urlQueryAllowed
            ) ?? ""
            
            let apiKey = "apiKey"
            
            let urlString = "https://www.googleapis.com/books/v1/volumes?q=\(encodedQuery)&key=\(apiKey)"
            
            let result = await apiClient.fetchData(
                from: urlString,
                responseType: BookResponse.self
            )
            
            await MainActor.run {
                self.books = result
                print("Result:", result?.totalItems as Any)
            }
            
            //let urlString = "https://www.googleapis.com/books/v1/volumes?q=\(encodedQuery)"
            //print("Requesting URL:", urlString)  // ← 追加

           // self.books = await apiClient.fetchData(
             //   from: "https://www.googleapis.com/books/v1/volumes?q=\(encodedQuery)",
              //  responseType: BookResponse.self
            //)
           // print("Result:", self.books?.totalItems as Any)
            
            //self.books = await apiClient.fetchData(from: "https://www.googleapis.com/books/v1/volumes?q=\(queryString)", responseType: BookResponse.self)
           // print(self.books as Any)
        }
    }
}
