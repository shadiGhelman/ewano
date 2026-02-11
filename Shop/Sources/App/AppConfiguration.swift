//
//  AppConfiguration.swift
//  Shop
//
//  Created by Shadi Ghelman on 11/22/1404 AP.
//

import Foundation

enum AppConfiguration {
    enum Network {
        static let scheme = "http"
        static let host = "185.204.197.213"
        static let port = 5906
        static let baseURLString = "\(scheme)://\(host):\(port)"

        static var baseURL: URL {
            guard let url = URL(string: baseURLString) else {
                fatalError("Invalid Base URL Configuration")
            }
            return url
        }
    }
}
