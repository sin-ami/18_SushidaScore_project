import Foundation

class APIClient {
    func fetchData<T: Decodable>(from urlString: String, responseType: T.Type) async -> T? {
        do {
            //guard let encodedUrlString = urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
            //      let url = URL(string: encodedUrlString) else {
            //    return nil
            //}
            
            guard let url = URL(string: urlString) else {
                return nil
            }
            
            let (data, response) = try await URLSession.shared.data(from: url)
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                return nil
            }
            
            print(String(data: data, encoding: .utf8) ?? "")
            
            let decodedData = try JSONDecoder().decode(responseType, from: data)
            return decodedData
        
    }catch let decodingError as DecodingError {
            print("Decoding error:", decodingError)
            return nil
        } catch {
            print("Failed to fetch data:", error)
            return nil
        }
        
        
        //catch {
        // print("Failed to fetch data:", error)
        // return nil
        //}
    
    }
}
