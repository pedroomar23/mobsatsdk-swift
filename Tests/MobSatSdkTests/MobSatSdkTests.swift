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
    }
}
