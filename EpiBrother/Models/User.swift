//
//  User.swift
//  EpiBrother
//
//  Created by Guest User on 23/11/2026.
//

import Foundation

public struct User: Identifiable, Codable, Hashable {
    public let id: Int64
    public var username: String
    public var role: Role
    public var fullName: String
    public var createdAt: Date?
    public var managerId: Int64?
    public var managerName: String?
    /// Vrai tant que l'utilisateur doit remplacer son mot de passe initial (première connexion).
    public var mustChangePassword: Bool
    
    public init(
        id: Int64,
        username: String,
        role: Role,
        fullName: String,
        createdAt: Date? = nil,
        managerId: Int64? = nil,
        managerName: String? = nil,
        mustChangePassword: Bool = false
    ) {
        self.id = id
        self.username = username
        self.role = role
        self.fullName = fullName
        self.createdAt = createdAt
        self.managerId = managerId
        self.managerName = managerName
        self.mustChangePassword = mustChangePassword
    }

    private enum CodingKeys: String, CodingKey {
        case id, username, role, fullName, createdAt, managerId, managerName, mustChangePassword
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(Int64.self, forKey: .id)
        username = try container.decode(String.self, forKey: .username)
        role = try container.decode(Role.self, forKey: .role)
        fullName = try container.decode(String.self, forKey: .fullName)
        createdAt = try container.decodeIfPresent(Date.self, forKey: .createdAt)
        managerId = try container.decodeIfPresent(Int64.self, forKey: .managerId)
        managerName = try container.decodeIfPresent(String.self, forKey: .managerName)
        // Absent des sessions sauvegardées par les versions précédentes de l'app
        mustChangePassword = try container.decodeIfPresent(Bool.self, forKey: .mustChangePassword) ?? false
    }
    
    public var initials: String {
        let parts = fullName.split(separator: " ")
        if parts.count >= 2, let first = parts.first?.first, let last = parts.last?.first {
            return "\(first)\(last)".uppercased()
        }
        return String(username.prefix(2)).uppercased()
    }
}

public struct AuthResponseDTO: Codable {
    public let token: String
    public let type: String
    public let id: Int64
    public let username: String
    public let fullName: String
    public let role: Role
    public let mustChangePassword: Bool?
    
    public var toUser: User {
        return User(
            id: id,
            username: username,
            role: role,
            fullName: fullName,
            mustChangePassword: mustChangePassword ?? false
        )
    }
}
