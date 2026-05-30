//
//  operators.swift
//
//  Copyright (c) 2026 Pedro Omar
//
//  Permission is hereby granted, free of charge, to any person obtaining a copy
//  of this software and associated documentation files (the "Software"), to deal
//  in the Software without restriction, including without limitation the rights
//  to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
//  copies of the Software, and to permit persons to whom the Software is
//  furnished to do so, subject to the following conditions:
//
//  The above copyright notice and this permission notice shall be included in
//  all copies or substantial portions of the Software.
//
//  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
//  IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
//  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
//  AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
//  LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
//  OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
//  THE SOFTWARE.
//

import Foundation

// MARK: - Operators

public struct Operador: Codable, Sendable {
    public let success: Bool
    public let message: String
    public let data: NewData
    
    enum CodingKeys: String, CodingKey {
        case success = "success"
        case message = "message"
        case data = "data"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.success = try container.decode(Bool.self, forKey: .success)
        self.message = try container.decode(String.self, forKey: .message)
        self.data = try container.decode(NewData.self, forKey: .data)
    }
    
    public init(success: Bool, message: String, data: NewData) {
        self.success = success
        self.message = message
        self.data = data
    }
}

extension Operador: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "success: \(success), message: \(message), data: \(data)"
    }
}

// MARK: - Data

public struct NewData: Codable, Sendable {
    public let operators: [Operators]
    
    enum CodingKeys: String, CodingKey {
        case operators = "operators"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.operators = try container.decode([Operators].self, forKey: .operators)
    }
    
    public init(operators: [Operators]) {
        self.operators = operators
    }
}

extension NewData: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "operators: \(operators)"
    }
}

// MARK: - Operators

public struct Operators: Codable, Sendable {
    public let id: Int
    public let name: String
    public let photo: String
    public let country: NewDate
    
    enum CodingKeys: String, CodingKey {
        case id = "id"
        case name = "name"
        case photo = "photo"
        case country = "country"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(Int.self, forKey: .id)
        self.name = try container.decode(String.self, forKey: .name)
        self.photo = try container.decode(String.self, forKey: .photo)
        self.country = try container.decode(NewDate.self, forKey: .country)
    }
    
    public init(id: Int, name: String, photo: String, country: NewDate) {
        self.id = id
        self.name = name
        self.photo = photo
        self.country = country
    }
}

extension Operators: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "id: \(id), name: \(name), photo: \(photo), country: \(country)"
    }
}
