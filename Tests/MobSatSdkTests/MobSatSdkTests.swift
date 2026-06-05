//
//  MobSatSdkTests.swift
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

import XCTest
@testable import MobSatSdk
import os.log

final class MobSatSdkTests: XCTestCase {
    private let logger = Logger()

    // MARK: - TEST Api Status

    func testSatus() throws {
        let jsonString = """
            {
              "success": true,
              "message": "API is running",
              "data": {
                "status": "string",
                "api_version": "string",
                "timestamp": "2019-08-24T14:15:22Z"
              }
            }
        """
        let jsonData = jsonString.data(using: .utf8)!
        let status = try JSONDecoder().decode(Status.self, from: jsonData)
        logger.debug("✅ DEBUG: TEST JSON RESPONSE SUCCESS \(status.description)")

        XCTAssertEqual(status.success, true)
        XCTAssertEqual(status.message, "API is running")
        XCTAssertEqual(status.data.status, "string")
        XCTAssertEqual(status.data.api_version, "string")
        XCTAssertEqual(status.data.timestamp, "2019-08-24T14:15:22Z")
    }

    // MARK: - TEST Authentication

    func testAuth() throws {
        let jsonString = """
            {
              "data": {
                "uid": "string",
                "name": "string",
                "email": "string",
                "balance": 0
              }
            }
        """
        let jsonData = jsonString.data(using: .utf8)!
        let auth = try JSONDecoder().decode(Auth.self, from: jsonData)
        logger.debug("✅ DEBUG: TEST JSON RESPONSE SUCCESS \(auth.description)")

        XCTAssertEqual(auth.data.uid, "string")
        XCTAssertEqual(auth.data.name, "string")
        XCTAssertEqual(auth.data.email, "string")
        XCTAssertEqual(auth.data.email, "string")
        XCTAssertEqual(auth.data.balance, 0)
    }

    // MARK: - TEST Countrys

    func testCountrys() throws {
        let jsonString = """
            {
              "success": true,
              "message": "Countries retrieved successfully.",
              "data": {
                "id": 0,
                "iso_code": "string",
                "name": "string",
                "flag_png": "string",
                "flag_svg": "string",
                "calling_code": 0
              }
            }
        """
        let jsonData = jsonString.data(using: .utf8)!
        let country = try JSONDecoder().decode(Countrys.self, from: jsonData)
        logger.debug("✅ DEBUG: TEST JSON RESPONSE SUCCESS \(country.description)")

        XCTAssertEqual(country.success, true)
        XCTAssertEqual(country.message, "Countries retrieved successfully.")
        XCTAssertEqual(country.data.id, 0)
        XCTAssertEqual(country.data.iso_code, "string")
        XCTAssertEqual(country.data.name, "string")
        XCTAssertEqual(country.data.flag_png, "string")
        XCTAssertEqual(country.data.flag_svg, "string")
        XCTAssertEqual(country.data.calling_code, 0)
    }

    // MARK: - TEST Operators

    func testOperators() throws {
        let jsonString = """
            {
              "success": true,
              "message": "Operators retrieved successfully.",
              "data": {
                "operators": [
                  {
                    "id": 0,
                    "name": "string",
                    "photo": "string",
                    "country": {
                      "id": 0,
                      "iso_code": "string",
                      "name": "string",
                      "flag_png": "string",
                      "flag_svg": "string",
                      "calling_code": 0
                    }
                  }
                ]
              }
            }
        """
        let jsonData = jsonString.data(using: .utf8)!
        let operators = try JSONDecoder().decode(Operador.self, from: jsonData)
        logger.debug("✅ DEBUG: TEST JSON RESPONSE SUCCESS \(operators.description)")

        XCTAssertEqual(operators.success, true)
        XCTAssertEqual(operators.message, "Operators retrieved successfully.")
        XCTAssertEqual(operators.data.operators[0].id, 0)
        XCTAssertEqual(operators.data.operators[0].name, "string")
        XCTAssertEqual(operators.data.operators[0].photo, "string")
        XCTAssertEqual(operators.data.operators[0].country.id, 0)
        XCTAssertEqual(operators.data.operators[0].country.iso_code, "string")
        XCTAssertEqual(operators.data.operators[0].country.name, "string")
        XCTAssertEqual(operators.data.operators[0].country.flag_png, "string")
        XCTAssertEqual(operators.data.operators[0].country.flag_svg, "string")
        XCTAssertEqual(operators.data.operators[0].country.calling_code, 0)
    }

    // MARK: - TEST OperatorsID

    func testOperatorsID() throws {
        let jsonString = """
            {
              "success": true,
              "message": "Products retrieved successfully.",
              "data": {
                "products": [
                  {
                    "id": 0,
                    "name": "string",
                    "description": "string",
                    "type": "string",
                    "destination_amount": 0,
                    "destination_currency_unit": "string",
                    "price": 0,
                    "currency_unit": "string",
                    "required_fields": [
                      null
                    ],
                    "operator": {
                      "id": 0,
                      "name": "string",
                      "photo": "string",
                      "country": {
                        "id": 0,
                        "iso_code": "string",
                        "name": "string",
                        "flag_png": "string",
                        "flag_svg": "string",
                        "calling_code": 0
                      }
                    },
                    "subcategory": "string",
                    "benefits": [
                      {
                        "id": 0,
                        "product_id": 0,
                        "type": "string",
                        "unit": "string",
                        "unit_type": "string",
                        "amount": "string",
                        "additional_information": "string",
                        "created_at": "2019-08-24T14:15:22Z",
                        "updated_at": "2019-08-24T14:15:22Z"
                      }
                    ],
                    "promotions": [
                      {
                        "id": 0,
                        "product_id": 0,
                        "name": "string",
                        "description": "string",
                        "bonus_amount": "string",
                        "bonus_type": "string",
                        "valid_from": "2019-08-24T14:15:22Z",
                        "valid_until": "2019-08-24T14:15:22Z",
                        "is_active": true,
                        "created_at": "2019-08-24T14:15:22Z",
                        "updated_at": "2019-08-24T14:15:22Z"
                      }
                    ]
                  }
                ]
              }
            }
        """
        let jsonData = jsonString.data(using: .utf8)!
        let operatorsID = try JSONDecoder().decode(OperatorsID.self, from: jsonData)
        logger.debug("✅ DEBUG: JSON RESPONSE SUCCESS \(operatorsID)")

        XCTAssertEqual(operatorsID.success, true)
        XCTAssertEqual(operatorsID.message, "Products retrieved successfully.")
        XCTAssertEqual(operatorsID.data.products[0].id, 0)
        XCTAssertEqual(operatorsID.data.products[0].name, "string")
        XCTAssertEqual(operatorsID.data.products[0].description, "string")
        XCTAssertEqual(operatorsID.data.products[0].type, "string")
        XCTAssertEqual(operatorsID.data.products[0].destination_amount, 0)
        XCTAssertEqual(operatorsID.data.products[0].destination_currency_unit, "string")
        XCTAssertEqual(operatorsID.data.products[0].price, 0)
        XCTAssertEqual(operatorsID.data.products[0].currency_unit, "string")
        XCTAssertEqual(operatorsID.data.products[0].required_fields, [""])
        XCTAssertEqual(operatorsID.data.operador.id, 0)
        XCTAssertEqual(operatorsID.data.operador.name, "string")
        XCTAssertEqual(operatorsID.data.operador.photo, "string")
        XCTAssertEqual(operatorsID.data.operador.country.id, 0)
        XCTAssertEqual(operatorsID.data.operador.country.iso_code, "string")
        XCTAssertEqual(operatorsID.data.operador.country.name, "string")
        XCTAssertEqual(operatorsID.data.operador.country.flag_png, "string")
        XCTAssertEqual(operatorsID.data.operador.country.flag_svg, "string")
        XCTAssertEqual(operatorsID.data.operador.country.calling_code, 0)
        XCTAssertEqual(operatorsID.data.subcategory, "string")
        XCTAssertEqual(operatorsID.data.benefits[0].id, 0)
        XCTAssertEqual(operatorsID.data.benefits[0].product_id, 0)
        XCTAssertEqual(operatorsID.data.benefits[0].type, "string")
        XCTAssertEqual(operatorsID.data.benefits[0].unit_type, "string")
        XCTAssertEqual(operatorsID.data.benefits[0].amount, "string")
        XCTAssertEqual(operatorsID.data.benefits[0].additional_information, "string")
        XCTAssertEqual(operatorsID.data.benefits[0].type, "string")
        XCTAssertEqual(operatorsID.data.benefits[0].created_at, "2019-08-24T14:15:22Z")
        XCTAssertEqual(operatorsID.data.benefits[0].updated_at, "2019-08-24T14:15:22Z")
        XCTAssertEqual(operatorsID.data.promotions[0].id, 0)
        XCTAssertEqual(operatorsID.data.promotions[0].product_id, 0)
        XCTAssertEqual(operatorsID.data.promotions[0].name, "string")
        XCTAssertEqual(operatorsID.data.promotions[0].description, "string")
        XCTAssertEqual(operatorsID.data.promotions[0].bonus_amount, "string")
        XCTAssertEqual(operatorsID.data.promotions[0].bonus_type, "string")
        XCTAssertEqual(operatorsID.data.promotions[0].valid_from, "2019-08-24T14:15:22Z")
        XCTAssertEqual(operatorsID.data.promotions[0].valid_until, "2019-08-24T14:15:22Z")
        XCTAssertEqual(operatorsID.data.promotions[0].is_active, true)
        XCTAssertEqual(operatorsID.data.promotions[0].created_at, "2019-08-24T14:15:22Z")
        XCTAssertEqual(operatorsID.data.promotions[0].updated_at, "2019-08-24T14:15:22Z")
    }

    // MARK: - Recharge

    func testRechargeRequest() throws {
        let jsonString = """
            {
              "product_id": 12345,
              "phone": "+15551234567",
              "email": "customer@example.com",
              "status": {
                "message": "DECLINED",
                "id": 90000,
                "class_message": "DECLINED",
                "class_id": 9
              },
              "order_id": "a2b60877-f49d-4a42-b93e-37afa6b6d4ad",
              "api_order_id": "2240367309",
              "product": "CubaCel Cuba 1000 CUP",
              "destination_amount": 1000,
              "destination_currency": "CUP",
              "price_charged": 40.5,
              "currency": "USD",
              "balance_remaining": 48
            }
        """
        let jsonData = jsonString.data(using: .utf8)!
        let recharge = try JSONDecoder().decode(RechargeRequest.self, from: jsonData)
        logger.debug("✅ DEBUG: JSON RESPONSE SUCCESS \(recharge)")

        XCTAssertEqual(recharge.product_id, 12345)
        XCTAssertEqual(recharge.phone, "+15551234567")
        XCTAssertEqual(recharge.email, "customer@example.com")
        XCTAssertEqual(recharge.status.message, "DECLINED")
        XCTAssertEqual(recharge.status.id, 90000)
        XCTAssertEqual(recharge.status.class_message, "DECLINED")
        XCTAssertEqual(recharge.status.class_id, 9)
        XCTAssertEqual(recharge.order_id, "a2b60877-f49d-4a42-b93e-37afa6b6d4ad")
        XCTAssertEqual(recharge.api_order_id, "2240367309")
        XCTAssertEqual(recharge.product, "CubaCel Cuba 1000 CUP")
        XCTAssertEqual(recharge.destination_amount, 1000)
        XCTAssertEqual(recharge.destination_currency, "CUP")
        XCTAssertEqual(recharge.price_charged, 40.5)
        XCTAssertEqual(recharge.currency, "USD")
        XCTAssertEqual(recharge.balance_remaining, 48)
    }

    func testRechargeResponse() throws {
        let jsonString = """
            {
              "success": true,
              "message": "Recharge successful.",
              "data": {
                "order_id": "string",
                "api_order_id": "string",
                "product": "string",
                "destination_amount": 0,
                "destination_currency": "string",
                "phone": "string",
                "status": {
                  "message": "string",
                  "id": 0,
                  "class_message": "string",
                  "class_id": 0
                },
                "price_charged": 0,
                "currency": "string",
                "balance_remaining": 0
              }
            }
        """
        let jsonData = jsonString.data(using: .utf8)!
        let recharge = try JSONDecoder().decode(RechargeResp.self, from: jsonData)
        logger.debug("✅ DEBUG: JSON RESPONSE SUCCESS \(recharge)")

        XCTAssertEqual(recharge.success, true)
        XCTAssertEqual(recharge.message, "Recharge successful.")
        XCTAssertEqual(recharge.data.order_id, "string")
        XCTAssertEqual(recharge.data.api_order_id, "string")
        XCTAssertEqual(recharge.data.product, "string")
        XCTAssertEqual(recharge.data.destination_amount, 0)
        XCTAssertEqual(recharge.data.destination_currency, "string")
        XCTAssertEqual(recharge.data.phone, "string")
        XCTAssertEqual(recharge.data.status.message, "string")
        XCTAssertEqual(recharge.data.status.id, 0)
        XCTAssertEqual(recharge.data.status.class_message, "string")
        XCTAssertEqual(recharge.data.status.class_id, 0)
        XCTAssertEqual(recharge.data.price_charged, 0)
        XCTAssertEqual(recharge.data.currency, "string")
        XCTAssertEqual(recharge.data.balance_remaining, 0)
    }
}
