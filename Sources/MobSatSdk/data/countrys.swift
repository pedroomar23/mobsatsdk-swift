//
//  countrys.swift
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

// MARK: - Countrys

public struct Countrys: Codable, Sendable {
    public let success: Bool
    public let message: String
    public let data: NewDate
    
    enum CodingKeys: String, CodingKey {
        case success = "success"
        case message = "message"
        case data = "data"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.success = try container.decode(Bool.self, forKey: .success)
        self.message = try container.decode(String.self, forKey: .message)
        self.data = try container.decode(NewDate.self, forKey: .data)
    }
    
    public init(success: Bool, message: String, data: NewDate) {
        self.success = success
        self.message = message
        self.data = data
    }
}

extension Countrys: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "success: \(success), message: \(message), data: \(data)"
    }
}

// MARK: - Data

public struct NewDate: Codable, Sendable {
    public let id: Int
    public let iso_code: String
    public let name: String
    public let flag_png: String
    public let flag_svg: String
    public let calling_code: Int
    
    enum CodingKeys: String, CodingKey {
        case id = "id"
        case iso_code = "iso_code"
        case name = "name"
        case flag_png = "flag_png"
        case flag_svg = "flag_svg"
        case calling_code = "calling_code"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(Int.self, forKey: .id)
        self.iso_code = try container.decode(String.self, forKey: .iso_code)
        self.name = try container.decode(String.self, forKey: .name)
        self.flag_png = try container.decode(String.self, forKey: .flag_png)
        self.flag_svg = try container.decode(String.self, forKey: .flag_svg)
        self.calling_code = try container.decode(Int.self, forKey: .calling_code)
    }
    
    public init(id: Int, iso_code: String, name: String, flag_png: String, flag_svg: String, calling_code: Int) {
        self.id = id
        self.iso_code = iso_code
        self.name = name
        self.flag_png = flag_png
        self.flag_svg = flag_svg
        self.calling_code = calling_code
    }
}

extension NewDate: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "id: \(id), iso_code: \(iso_code), name: \(name), flag_png: \(flag_png), flag_svg: \(flag_svg), calling_code: \(calling_code)"
    }
}

