import Foundation

enum APIError: Error {
    case invalidURL
    case networkError(Error)
    case httpError(statusCode: Int)
    case decodingError(Error)
    case encodingError(Error)
}

struct APIService {
    private let baseURL = "YOUR_BASE_URL"
    private let apiKey = "YOUR_API_KEY"

    private var guestbookURL: URL {
        guard let url = URL(string: "\(baseURL)/guestbook") else {
            fatalError("Invalid guestbook URL")
        }
        return url
    }

    private func makeBaseRequest(url: URL, method: String) -> URLRequest {
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue(apiKey, forHTTPHeaderField: "x-api-key")
        return request
    }

    // MARK: - Fetch Guestbook Entries
    func fetchGuestbookList(receiver: String?) async throws -> [GuestbookEntry] {
        var components = URLComponents(url: guestbookURL, resolvingAgainstBaseURL: false)
        var queryItems: [URLQueryItem] = []
        queryItems.append(URLQueryItem(name: "receiver", value: receiver))

        components?.queryItems = queryItems
        guard let components = components else {
            return []
        }

        guard let finalURL = components.url else {
            return []
        }

        #if DEBUG
        print(finalURL)
        #endif

        let request = makeBaseRequest(url: finalURL, method: "GET")

        let (data, response) = try await URLSession.shared.data(for: request)
        try validate(response: response, data: data)

        let fullRecord = try JSONDecoder().decode([GuestbookEntry].self, from: data)
        return fullRecord
    }

    func fetchGuestbook(id: Int) async throws -> GuestbookEntry {
        let urlString = "\(guestbookURL)/\(id)"
        let url = URL(string: urlString)
        let request = makeBaseRequest(url: url!, method: "GET")

        let (data, response) = try await URLSession.shared.data(for: request)
        try validate(response: response, data: data)

        let record = try JSONDecoder().decode(GuestbookEntry.self, from: data)

        #if DEBUG
        print(record)
        #endif

        return record
    }

    // MARK: - Create Guestbook Entry
    func createGuestbookEntry(_ entry: GuestbookEntry) async throws -> GuestbookEntry {
        var request = makeBaseRequest(url: guestbookURL, method: "POST")

        do {
            request.httpBody = try JSONEncoder().encode(entry)
        } catch {
            debugPrint("Encoding Error")
            throw APIError.encodingError(error)
        }

        let (data, response) = try await URLSession.shared.data(for: request)
        try validate(response: response, data: data)

        return try JSONDecoder().decode(GuestbookEntry.self, from: data)
    }

    // MARK: - Helper
    private func validate(response: URLResponse, data: Data) throws {
        guard let httpResponse = response as? HTTPURLResponse else {
            debugPrint("Invalid URL")
            throw APIError.invalidURL
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            debugPrint("OK")
            throw APIError.httpError(statusCode: httpResponse.statusCode)
        }

        guard !data.isEmpty else {
            debugPrint("An Error Occurred: Code \(httpResponse.statusCode)")
            throw APIError.httpError(statusCode: httpResponse.statusCode)
        }
    }
}

// MARK: - GuestbookEntry
struct GuestbookEntry: Codable {
    let id: Int?
    let receiver: String?
    let name: String?
    let content: String?
    let createdAt: String?
}
