//
//  DatabaseManager.swift
//  Shop
//
//  Created by Shadi Ghelman on 2026-02-17.
//

import Foundation
import SwiftData

@MainActor
class DatabaseManager {
    static let shared = DatabaseManager()
    
    let container: ModelContainer
    
    private init() {
        do {
            container = try ModelContainer(for: SearchHistory.self)
        } catch {
            fatalError("Failed to initialize ModelContainer: \(error)")
        }
    }
    
    var context: ModelContext {
        container.mainContext
    }
}
