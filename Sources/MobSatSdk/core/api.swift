//
//  api.swift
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
import os.log

public class MobSatApi: @unchecked Sendable {
    /// - Singlenton Patron
    /// - Logger Debug
    /// - Response
    public static let shared = MobSatApi()
    private let response = NetWork.shared
    private let logger = Logger()

    // MARK: - Recharge

    public func makeRecharge(product_id: Int, phone: String, email: String, status: StatusResp, order_id: String, api_order_id: String, product: String, destination_amount: Int, destination_currency: String, price_charged: Double, currency: String, balance_remaining: Int, completion: @escaping (Result<RechargeResp, NetWorkError>) -> Void) async {
        /// - Params
        let params = RechargeRequest(
            product_id: product_id,
            phone: phone,
            email: email,
            status: status,
            order_id: order_id,
            api_order_id: api_order_id,
            product: product,
            destination_amount: destination_amount,
            destination_currency: destination_currency,
            price_charged: price_charged,
            currency: currency,
            balance_remaining: balance_remaining
        ).jsonString()!

        /// - Router
        let router = Routers.recharge(params: params)
        /// - Send Response
        await response.sendResponse(router: router, type: RechargeResp.self) { [self] result in
            switch result {
                case let .success(model):
                    completion(.success(model))
                    logger.debug("✅ DEBUG: JSON RESPONSE SUCCESS \(model)")
                case let .failure(error):
                    completion(.failure(NetWorkError.jsonFailure(msg: "❌ DEBUG: JSON FAILURE RESPONSE \(error.localizedDescription)")))
                    logger.error("❌ DEBUG: JSON RESPONSE FAILURE \(NetWorkError.jsonFailure(msg: error.localizedDescription))")
            }
        }
    }
}
