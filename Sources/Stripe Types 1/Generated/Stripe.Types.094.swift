public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountUnificationAccountControllerFees: Hashable, Sendable, JSON.Coded {
        public var payer: Stripe.AccountUnificationAccountControllerFees.Payer

        public init(payer: Stripe.AccountUnificationAccountControllerFees.Payer) {
            self.payer = payer
        }
    }
}

extension Stripe.AccountUnificationAccountControllerFees.Payer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "application": .application
            case "application_custom": .applicationCustom
            case "application_express": .applicationExpress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .application: "application"
        case .applicationCustom: "application_custom"
        case .applicationExpress: "application_express"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountUnificationAccountControllerFees {
    public enum Payer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case application
        case applicationCustom
        case applicationExpress
        case other(String)
    }
}
