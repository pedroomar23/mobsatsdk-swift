<p align="center">
    <img src="https://github.com/pedroomar23/mobsatsdk-swift/blob/main/Resourses/Icon-iOS-Default-1024x1024%401x.png" alt="https://recharges.mobsat.com" width="150">
    <h1 align="center">
        MobSat
    </h1>
</p>
<p align="center">
     <img src="https://img.shields.io/badge/release 1.0.0-blue.svg" alt="release 1.0.0" />
    <img src="https://img.shields.io/badge/Swift-6.2-orange.svg" alt="Swift 6.2" />
    <a href="https://recharges.mob-sat.com/docs/api#/operations/v1.api.makeRecharge">
    <img src="https://img.shields.io/badge/documentation-web-blue.svg" alt="Documentation" />
    </a>
    <a href="[https://github.com/pedroomar23/mobsatsdk-swift/blob/main/LICENSE](https://github.com/pedroomar23/mobsatsdk-swift/blob/main/LICENSE.md)"><img src="https://img.shields.io/github/license/danielsaidi/SwiftUIKit" alt="MIT License" /></a>
</p>

## 🌐 Description 
`MobSatSdk` is a sdk write in Swift that work with the [MobSat](https://recharges.mob-sat.com/docs/api#/operations/v1.api.makeRecharge) API.
## ⚡️ Documentation 
`MobSatSdk` have a excelent documentation in [Docs](https://github.com/pedroomar23/mobsatsdk-swift/blob/main/Docs/docs.md)
## 😃 Use 
```swift 
import MobSatSdk

final class MobSatRequest: ObservableObject{
    let mobsatApi = MobSatApi.shared 

    func recharge() async {
        await mobsatApi.recharge(product_id: 0, phone: "phone", email: "email", status: "status", order_id: "order_id", api_order_id: "api_order_id", product: "product", destination_amount: 0, destination_currency: "destination_curreny", price_charged: 0.0, currency: "curreny", balance_remaining: 0) { result in 
            switch result {
            case let .success(model):
                print("DEBUG: RECHARGE SUCCESS \(model)")
            case .failure(let error):
                print("DEBUG: RECHARGE FAILURE \(error.localizedDescription)")
            }
        }
    }
}
```
## 🤝 Contributions
If you are Developer, you've contributed with the sdk, please go to [Contributing](https://github.com/pedroomar23/mobsatsdk-swift/blob/main/Contributing.md) to learn how to contribute. 
## 👨‍💻 Developed By 
- 📱 Telegram: https://t.me/pedroomar23
- 📩 Email: pocl9812@gmail.com
- 🌐 WebSite: https://pedroomar23.github.io
