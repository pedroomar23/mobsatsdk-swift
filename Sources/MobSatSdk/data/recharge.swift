//
//  recharge.swift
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

// MARK: - Recarge Request

public struct RechargeRequest: Codable, Sendable {
    public let product_id: Int
    public let phone: String
    public let email: String
    public let status: StatusResp
    public let order_id: String
    public let api_order_id: String
    public let product: String
    public let destination_amount: Int
    public let destination_currency: String
    public let price_charged: Double
    public let currency: String
    public let balance_remaining: Int
    
    enum CodingKeys: String, CodingKey {
        case product_id = "product_id"
        case phone = "phone"
        case email = "email"
        case status = "status"
        case order_id = "order_id"
        case api_order_id = "api_order_id"
        case product = "product"
        case destination_amount = "destination_amount"
        case destination_currency = "destination_currency"
        case price_charged = "price_charged"
        case currency = "currency"
        case balance_remaining = "balance_remaining"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.product_id = try container.decode(Int.self, forKey: .product_id)
        self.phone = try container.decode(String.self, forKey: .phone)
        self.email = try container.decode(String.self, forKey: .email)
        self.status = try container.decode(StatusResp.self, forKey: .status)
        self.order_id = try container.decode(String.self, forKey: .order_id)
        self.api_order_id = try container.decode(String.self, forKey: .api_order_id)
        self.product = try container.decode(String.self, forKey: .product)
        self.destination_amount = try container.decode(Int.self, forKey: .destination_amount)
        self.destination_currency = try container.decode(String.self, forKey: .destination_currency)
        self.price_charged = try container.decode(Double.self, forKey: .price_charged)
        self.currency = try container.decode(String.self, forKey: .currency)
        self.balance_remaining = try container.decode(Int.self, forKey: .balance_remaining)
    }
    
    public init(product_id: Int, phone: String, email: String, status: StatusResp, order_id: String, api_order_id: String, product: String, destination_amount: Int, destination_currency: String, price_charged: Double, currency: String, balance_remaining: Int) {
        self.product_id = product_id
        self.phone = phone
        self.email = email
        self.status = status
        self.order_id = order_id
        self.api_order_id = api_order_id
        self.product = product
        self.destination_amount = destination_amount
        self.destination_currency = destination_currency
        self.price_charged = price_charged
        self.currency = currency
        self.balance_remaining = balance_remaining
    }
    
    func jsonData() -> Data? {
        return try? JSONEncoder().encode(self)
    }
    
    func jsonString(encoding: String.Encoding = .utf8) -> String? {
        let data = self.jsonData()
        return String(data: data!, encoding: encoding)
    }
}

extension RechargeRequest: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "product_id: \(product_id), phone: \(phone), email: \(email), status: \(status), order_id: \(order_id), api_order_id: \(api_order_id), product: \(product), destination_amount: \(destination_amount), destination_currency: \(destination_currency), price_charged: \(price_charged), currency: \(currency), balance_remaining: \(balance_remaining)"
    }
}

public struct StatusResp: Codable, Sendable {
    public let message: String
    public let id: Int
    public let class_message: String
    public let class_id: Int
    
    enum CodingKeys: String, CodingKey {
        case message = "message"
        case id = "id"
        case class_message = "class_message"
        case class_id = "class_id"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.message = try container.decode(String.self, forKey: .message)
        self.id = try container.decode(Int.self, forKey: .id)
        self.class_message = try container.decode(String.self, forKey: .class_message)
        self.class_id = try container.decode(Int.self, forKey: .class_id)
    }
    
    public init(message: String, id: Int, class_message: String, class_id: Int) {
        self.message = message
        self.id = id
        self.class_message = class_message
        self.class_id = class_id
    }
}

// MARK: - Recharge Response

public struct RechargeResp: Codable, Sendable {
    public let success: Bool
    public let message: String
    public let data: NewDates
    
    enum CodingKeys: String, CodingKey {
        case success = "success"
        case message = "message"
        case data = "data"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.success = try container.decode(Bool.self, forKey: .success)
        self.message = try container.decode(String.self, forKey: .message)
        self.data = try container.decode(NewDates.self, forKey: .data)
    }
    
    public init(success: Bool, message: String, data: NewDates) {
        self.success = success
        self.message = message
        self.data = data
    }
}

extension RechargeResp: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "success: \(success), message: \(message), data: \(data)"
    }
}

public struct NewDates: Codable, Sendable {
    public let order_id: String
    public let api_order_id: String
    public let product: String
    public let destination_amount: Int
    public let destination_currency: String
    public let phone: String
    public let status: StatusResp
    public let price_charged: Int
    public let currency: String
    public let balance_remaining: Int
    
    enum CodingKeys: String, CodingKey {
        case order_id = "order_id"
        case api_order_id = "api_order_id"
        case product = "product"
        case destination_amount = "destination_amount"
        case destination_currency = "destination_currency"
        case phone = "phone"
        case status = "status"
        case price_charged = "price_charged"
        case currency = "currency"
        case balance_remaining = "balance_remaining"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.order_id = try container.decode(String.self, forKey: .order_id)
        self.api_order_id = try container.decode(String.self, forKey: .api_order_id)
        self.product = try container.decode(String.self, forKey: .product)
        self.destination_amount = try container.decode(Int.self, forKey: .destination_amount)
        self.destination_currency = try container.decode(String.self, forKey: .destination_currency)
        self.phone = try container.decode(String.self, forKey: .phone)
        self.status = try container.decode(StatusResp.self, forKey: .status)
        self.price_charged = try container.decode(Int.self, forKey: .price_charged)
        self.currency = try container.decode(String.self, forKey: .currency)
        self.balance_remaining = try container.decode(Int.self, forKey: .balance_remaining)
    }
    
    public init(order_id: String, api_order_id: String, product: String, destination_amount: Int, destination_currency: String, phone: String, status: StatusResp, price_charged: Int, currency: String, balance_remaining: Int) {
        self.order_id = order_id
        self.api_order_id = api_order_id
        self.product = product
        self.destination_amount = destination_amount
        self.destination_currency = destination_currency
        self.phone = phone
        self.status = status
        self.price_charged = price_charged
        self.currency = currency
        self.balance_remaining = balance_remaining
    }
}

extension NewDates: CustomStringConvertible {
    /// - Description Debug
    public var description: String {
        return "order_id: \(order_id), api_order_id: \(api_order_id), product: \(product), destination_amount: \(destination_amount), destination_currency: \(destination_currency), phone: \(phone), status: \(status), price_charged: \(price_charged), currency: \(currency), balance_remaining: \(balance_remaining)"
    }
}
