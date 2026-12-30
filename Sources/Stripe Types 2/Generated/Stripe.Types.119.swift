public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsAchDebit: Hashable, Sendable, JSON.Coded {
        public var accountHolderType: Stripe.PaymentMethodDetailsAchDebit.AccountHolderType?
        public var bankName: String?
        public var country: String?
        public var fingerprint: String?
        public var last4: String?
        public var routingNumber: String?

        public init(
            accountHolderType: Stripe.PaymentMethodDetailsAchDebit.AccountHolderType? = nil,
            bankName: String? = nil,
            country: String? = nil,
            fingerprint: String? = nil,
            last4: String? = nil,
            routingNumber: String? = nil
        ) {
            self.accountHolderType = accountHolderType
            self.bankName = bankName
            self.country = country
            self.fingerprint = fingerprint
            self.last4 = last4
            self.routingNumber = routingNumber
        }
    }
}

extension Stripe.PaymentMethodDetailsAchDebit.AccountHolderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "company": .company
            case "individual": .individual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .company: "company"
        case .individual: "individual"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodDetailsAchDebit {
    public enum AccountHolderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case company
        case individual
        case other(String)
    }
}
