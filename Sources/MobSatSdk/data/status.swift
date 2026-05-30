//
//  status.swift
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

// MARK: - Status

public struct Status: Codable, Sendable {
    public let success: Bool
    public let message: String
    public let data: Datos
    
    enum CodingKeys: String, CodingKey {
        case success = "success"
        case message = "message"
        case data = "data"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.success = try container.decode(Bool.self, forKey: .success)
        self.message = try container.decode(String.self, forKey: .message)
        self.data = try container.decode(Datos.self, forKey: .data)
    }
    
    public init(success: Bool, message: String, data: Datos) {
        self.success = success
        self.message = message
        self.data = data
    }
}

extension Status: CustomStringConvertible {
    /// - Description for Debug
    public var description: String {
        return "success: \(success), message: \(message), data: \(data)"
    }
}

// MARK: - Data

public struct Datos: Codable, Sendable {
    public let status: String
    public let api_version: String
    public let timestamp: String
    
    enum CodingKeys: String, CodingKey {
        case status = "status"
        case api_version = "api_version"
        case timestamp = "timestamp"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.status = try container.decode(String.self, forKey: .status)
        self.api_version = try container.decode(String.self, forKey: .api_version)
        self.timestamp = try container.decode(String.self, forKey: .timestamp)
    }
    
    public init(status: String, api_version: String, timestamp: String) {
        self.status = status
        self.api_version = api_version
        self.timestamp = timestamp
    }
}

extension Datos: CustomStringConvertible {
    /// - Description for Debug
    public var description: String {
        return "status: \(status), api_version: \(api_version), timestamp: \(timestamp)"
    }
}


