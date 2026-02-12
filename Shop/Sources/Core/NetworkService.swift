//
//  NetworkService.swift
//  Shop
//
//  Created by Shadi Ghelman on 11/22/1404 AP.
//

import Foundation

// MARK: - Network Errors
enum NetworkError: Error {
    case invalidURL
    case noData
    case decodingError
    case serverError(Int)
    case unknown(Error)
}

// MARK: - API Configuration
enum EBCOMEndpoint {
    case shopHome

    var url: URL? {
        var components = URLComponents()
        components.scheme = AppConfiguration.Network.scheme
        components.host = AppConfiguration.Network.host
        components.port = AppConfiguration.Network.port
        components.path = "/ebcom/shop.json"
        return components.url
    }
}

// MARK: - Generic Service
protocol NetworkServiceProtocol {
    func request<T: Decodable>(endpoint: EBCOMEndpoint) async throws -> T
}

class NetworkService: NetworkServiceProtocol {
    func request<T: Decodable>(endpoint: EBCOMEndpoint) async throws -> T {
        guard let url = endpoint.url else { throw NetworkError.invalidURL }

        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.noData
        }
        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.serverError(httpResponse.statusCode)
        }

        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw NetworkError.decodingError
        }
    }
}
