//
//  auth.swift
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

// MARK: - Auth

public struct Auth: Codable, Sendable {
    public let data: Datas
    
    enum CodingKeys: String, CodingKey {
        case data = "data"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.data = try container.decode(Datas.self, forKey: .data)
    }
    
    public init(data: Datas) {
        self.data = data
    }
}

extension Auth: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "data: \(data)"
    }
}

// MARK: - Data

public struct Datas: Codable, Sendable {
    public let uid: String
    public let name: String
    public let email: String
    public let balance: Int
    
    enum CodingKeys: String, CodingKey {
        case uid = "uid"
        case name = "name"
        case email = "email"
        case balance = "balance"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.uid = try container.decode(String.self, forKey: .uid)
        self.name = try container.decode(String.self, forKey: .name)
        self.email = try container.decode(String.self, forKey: .email)
        self.balance = try container.decode(Int.self, forKey: .balance)
    }
    
    public init(uid: String, name: String, email: String, balance: Int) {
        self.uid = uid
        self.name = name
        self.email = email
        self.balance = balance
    }
}

extension Datas: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "uid: \(uid), name: \(name), email: \(email), balance: \(balance)"
    }
}
