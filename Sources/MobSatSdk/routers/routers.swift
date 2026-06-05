//
//  routers.swift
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

enum Routers: Sendable {
    /// - URL Endponit Api
    private static let urlApi = "https://recharges.mob-sat.com/api/v1"
    /// - Status
    case status
    /// - Authentication
    case authentication
    /// - Country
    case country
    /// - Operator
    case operador
    /// - Products
    case productsId
    /// - Recarge
    case recharge(params: String)

    /// - URL
    private var url: URL {
        return URL(string: Routers.urlApi + path)!
    }
    /// - URL Paths
    private var path: String {
        switch self {
        case .status: return "/status"
        case .authentication: return "/currentUser"
        case .country: return "/getCountry"
        case .operador: return "/getOperators"
        case .productsId: return "/getProducts"
        case .recharge: return "/makeRecharge"
        }
    }
    /// - HTTP Methods
    private var httpMethods: String {
        switch self {
        case .status: return "GET"
        case .authentication: return "GET"
        case .country: return "GET"
        case .operador: return "GET"
        case .productsId: return "GET"
        case .recharge: return "POST"
        }
    }
    /// - Parameters
    private var jsonBody: Data? {
        switch self {
        case .status: return nil
        case .authentication: return nil
        case .country: return nil
        case .operador: return nil
        case .productsId: return nil
        case .recharge(let params): return params.data(using: .utf8)
        }
    }
    /// - URL Request Protocol
    func urlRequest() throws -> URLRequest {
        var request = URLRequest(url: url)
        request.httpBody = jsonBody
        request.httpMethod = httpMethods
        request.timeoutInterval = 10
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        return request
    }
}
