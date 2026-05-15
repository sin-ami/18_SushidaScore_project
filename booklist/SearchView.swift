import SwiftUI

struct SearchView: View {
    @State private var searchText = ""
    @StateObject private var apiClient = BooksAPIClient()
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(apiClient.books?.items ?? [], id: \.id) { item in
                    SearchRowView(imageUrl: item.volumeInfo.imageLinks?.thumbnail, title: item.volumeInfo.title, publisher: item.volumeInfo.publisher)
                }
            }
            .navigationTitle("探す")
            .listStyle(.grouped)
            
            
            .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "検索ワード")
            .onSubmit(of: .search) {
                apiClient.fetchBooks(queryString: searchText)
            }
        }


    }
}

#Preview {
    SearchView()
}
