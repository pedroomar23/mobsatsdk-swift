//
//  operatorsID.swift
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

// MARK: - OperatorsID

public struct OperatorsID: Codable, Sendable {
    public let success: Bool
    public let message: String
    public let data: Dates
    
    enum CodingKeys: String, CodingKey {
        case success = "success"
        case message = "message"
        case data = "data"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.success = try container.decode(Bool.self, forKey: .success)
        self.message = try container.decode(String.self, forKey: .message)
        self.data = try container.decode(Dates.self, forKey: .data)
    }
    
    public init(success: Bool, message: String, data: Dates) {
        self.success = success
        self.message = message
        self.data = data
    }
}

extension OperatorsID: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "success: \(success), message: \(message), data: \(data)"
    }
}

// MARK: - Data

public struct Dates: Codable, Sendable {
    public let products: [Products]
    public let operador: Operators
    public let subcategory: String
    public let benefits: [Benefits]
    public let promotions: [Promotions]
    
    enum CodingKeys: String, CodingKey {
        case products = "products"
        case operador = "operator"
        case subcategory = "subcategory"
        case benefits = "benefits"
        case promotions = "promotions"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.products = try container.decode([Products].self, forKey: .products)
        self.operador = try container.decode(Operators.self, forKey: .operador)
        self.subcategory = try container.decode(String.self, forKey: .subcategory)
        self.benefits = try container.decode([Benefits].self, forKey: .benefits)
        self.promotions = try container.decode([Promotions].self, forKey: .promotions)
    }
    
    public init(products: [Products], operador: Operators, subcategory: String, benefits: [Benefits], promotions: [Promotions]) {
        self.products = products
        self.operador = operador
        self.subcategory = subcategory
        self.benefits = benefits
        self.promotions = promotions
    }
}

extension Dates: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "products: \(products)"
    }
}

// MARK: - Products

public struct Products: Codable, Sendable {
    public let id: Int
    public let name: String
    public let description: String
    public let type: String
    public let destination_amount: Int
    public let destination_currency_unit: String
    public let price: Int
    public let currency_unit: String
    public let required_fields: [String?]
    
    enum CodingKeys: String, CodingKey {
        case id = "id"
        case name = "name"
        case description = "description"
        case type = "type"
        case destination_amount = "destination_amount"
        case destination_currency_unit = "destination_currency_unit"
        case price = "price"
        case currency_unit = "currency_unit"
        case required_fields = "required_fields"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(Int.self, forKey: .id)
        self.name = try container.decode(String.self, forKey: .name)
        self.description = try container.decode(String.self, forKey: .description)
        self.type = try container.decode(String.self, forKey: .type)
        self.destination_amount = try container.decode(Int.self, forKey: .destination_amount)
        self.destination_currency_unit = try container.decode(String.self, forKey: .destination_currency_unit)
        self.price = try container.decode(Int.self, forKey: .price)
        self.currency_unit = try container.decode(String.self, forKey: .currency_unit)
        self.required_fields = try container.decode([String?].self, forKey: .required_fields)
    }
    
    public init(id: Int, name: String, description: String, type: String, destination_amount: Int, destination_currency_unit: String, price: Int, currency_unit: String, required_fields: [String?]) {
        self.id = id
        self.name = name
        self.description = description
        self.type = type
        self.destination_amount = destination_amount
        self.destination_currency_unit = destination_currency_unit
        self.price = price
        self.currency_unit = currency_unit
        self.required_fields = required_fields
        
    }
}

extension Products: CustomStringConvertible {
    /// - Description Debug
    public var descriptions: String {
        return "id: \(id), name: \(name), description: \(description), type: \(type), destination_amount: \(destination_amount), destination_currency_unit: \(destination_currency_unit), price: \(price), currency_unit: \(currency_unit), required_fields: \(required_fields)"
    }
}

// MARK: - Benefits

public struct Benefits: Codable, Sendable {
    public let id: Int
    public let product_id: Int
    public let type: String
    public let unit: String
    public let unit_type: String
    public let amount: String
    public let additional_information: String
    public let created_at: String
    public let updated_at: String
    
    enum CodingKeys: String, CodingKey {
        case id = "id"
        case product_id = "product_id"
        case type = "type"
        case unit = "unit"
        case unit_type = "unit_type"
        case amount = "amount"
        case additional_information = "additional_information"
        case created_at = "created_at"
        case updated_at = "updated_at"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(Int.self, forKey: .id)
        self.product_id = try container.decode(Int.self, forKey: .product_id)
        self.type = try container.decode(String.self, forKey: .type)
        self.unit = try container.decode(String.self, forKey: .unit)
        self.unit_type = try container.decode(String.self, forKey: .unit_type)
        self.amount = try container.decode(String.self, forKey: .amount)
        self.additional_information = try container.decode(String.self, forKey: .additional_information)
        self.created_at = try container.decode(String.self, forKey: .created_at)
        self.updated_at = try container.decode(String.self, forKey: .updated_at)
    }
    
    public init(id: Int, product_id: Int, type: String, unit: String, unit_type: String, amount: String, additional_information: String, created_at: String, updated_at: String) {
        self.id = id
        self.product_id = product_id
        self.type = type
        self.unit = unit
        self.unit_type = unit_type
        self.amount = amount
        self.additional_information = additional_information
        self.created_at = created_at
        self.updated_at = updated_at
    }
}

// MARK: - Promotions

public struct Promotions: Codable, Sendable {
    public let id: Int
    public let product_id: Int
    public let name: String
    public let description: String
    public let bonus_amount: String
    public let bonus_type: String
    public let valid_from: String
    public let valid_until: String
    public let is_active: Bool
    public let created_at: String
    public let updated_at: String
    
    enum CodingKeys: String, CodingKey {
        case id = "id"
        case product_id = "product_id"
        case name = "name"
        case description = "description"
        case bonus_amount = "bonus_amount"
        case bonus_type = "bonus_type"
        case valid_from = "valid_from"
        case valid_until = "valid_until"
        case is_active = "is_active"
        case created_at = "created_at"
        case updated_at = "updated_at"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(Int.self, forKey: .id)
        self.product_id = try container.decode(Int.self, forKey: .product_id)
        self.name = try container.decode(String.self, forKey: .name)
        self.description = try container.decode(String.self, forKey: .description)
        self.bonus_amount = try container.decode(String.self, forKey: .bonus_amount)
        self.bonus_type = try container.decode(String.self, forKey: .bonus_type)
        self.valid_from = try container.decode(String.self, forKey: .valid_from)
        self.valid_until = try container.decode(String.self, forKey: .valid_until)
        self.is_active = try container.decode(Bool.self, forKey: .is_active)
        self.created_at = try container.decode(String.self, forKey: .created_at)
        self.updated_at = try container.decode(String.self, forKey: .updated_at)
    }
    
    public init(id: Int, product_id: Int, name: String, description: String, bonus_amount: String, bonus_type: String, valid_from: String, valid_until: String, is_active: Bool, created_at: String, updated_at: String) {
        self.id = id
        self.product_id = product_id
        self.name = name
        self.description = description
        self.bonus_amount = bonus_amount
        self.bonus_type = bonus_type
        self.valid_from = valid_from
        self.valid_until = valid_until
        self.is_active = is_active
        self.created_at = created_at
        self.updated_at = updated_at
    }
}
