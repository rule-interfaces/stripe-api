public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsKrCard: Hashable, Sendable, JSON.Coded {
        public var brand: Stripe.PaymentMethodDetailsKrCard.Brand?
        public var buyerId: String?
        public var last4: String?
        public var transactionId: String?

        public init(brand: Stripe.PaymentMethodDetailsKrCard.Brand? = nil, buyerId: String? = nil, last4: String? = nil, transactionId: String? = nil) {
            self.brand = brand
            self.buyerId = buyerId
            self.last4 = last4
            self.transactionId = transactionId
        }
    }
}

extension Stripe.PaymentMethodDetailsKrCard.Brand {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bc": .bc
            case "citi": .citi
            case "hana": .hana
            case "hyundai": .hyundai
            case "jeju": .jeju
            case "jeonbuk": .jeonbuk
            case "kakaobank": .kakaobank
            case "kbank": .kbank
            case "kdbbank": .kdbbank
            case "kookmin": .kookmin
            case "kwangju": .kwangju
            case "lotte": .lotte
            case "mg": .mg
            case "nh": .nh
            case "post": .post
            case "samsung": .samsung
            case "savingsbank": .savingsbank
            case "shinhan": .shinhan
            case "shinhyup": .shinhyup
            case "suhyup": .suhyup
            case "tossbank": .tossbank
            case "woori": .woori
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bc: "bc"
        case .citi: "citi"
        case .hana: "hana"
        case .hyundai: "hyundai"
        case .jeju: "jeju"
        case .jeonbuk: "jeonbuk"
        case .kakaobank: "kakaobank"
        case .kbank: "kbank"
        case .kdbbank: "kdbbank"
        case .kookmin: "kookmin"
        case .kwangju: "kwangju"
        case .lotte: "lotte"
        case .mg: "mg"
        case .nh: "nh"
        case .post: "post"
        case .samsung: "samsung"
        case .savingsbank: "savingsbank"
        case .shinhan: "shinhan"
        case .shinhyup: "shinhyup"
        case .suhyup: "suhyup"
        case .tossbank: "tossbank"
        case .woori: "woori"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodDetailsKrCard {
    public enum Brand: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bc
        case citi
        case hana
        case hyundai
        case jeju
        case jeonbuk
        case kakaobank
        case kbank
        case kdbbank
        case kookmin
        case kwangju
        case lotte
        case mg
        case nh
        case post
        case samsung
        case savingsbank
        case shinhan
        case shinhyup
        case suhyup
        case tossbank
        case woori
        case other(String)
    }
}
