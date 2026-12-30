public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsInteracPresentReceipt: Hashable, Sendable, JSON.Coded {
        public var accountType: Stripe.PaymentMethodDetailsInteracPresentReceipt.AccountType?
        public var applicationCryptogram: String?
        public var applicationPreferredName: String?
        public var authorizationCode: String?
        public var authorizationResponseCode: String?
        public var cardholderVerificationMethod: String?
        public var dedicatedFileName: String?
        public var terminalVerificationResults: String?
        public var transactionStatusInformation: String?

        public init(
            accountType: Stripe.PaymentMethodDetailsInteracPresentReceipt.AccountType? = nil,
            applicationCryptogram: String? = nil,
            applicationPreferredName: String? = nil,
            authorizationCode: String? = nil,
            authorizationResponseCode: String? = nil,
            cardholderVerificationMethod: String? = nil,
            dedicatedFileName: String? = nil,
            terminalVerificationResults: String? = nil,
            transactionStatusInformation: String? = nil
        ) {
            self.accountType = accountType
            self.applicationCryptogram = applicationCryptogram
            self.applicationPreferredName = applicationPreferredName
            self.authorizationCode = authorizationCode
            self.authorizationResponseCode = authorizationResponseCode
            self.cardholderVerificationMethod = cardholderVerificationMethod
            self.dedicatedFileName = dedicatedFileName
            self.terminalVerificationResults = terminalVerificationResults
            self.transactionStatusInformation = transactionStatusInformation
        }
    }
}

extension Stripe.PaymentMethodDetailsInteracPresentReceipt.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "checking": .checking
            case "savings": .savings
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checking: "checking"
        case .savings: "savings"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodDetailsInteracPresentReceipt {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case unknown
        case other(String)
    }
}
