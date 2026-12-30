public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingNetworkTokenNetworkData: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.IssuingNetworkTokenNetworkData.TypeValue
        public var device: Stripe.IssuingNetworkTokenDevice?
        public var mastercard: Stripe.IssuingNetworkTokenMastercard?
        public var visa: Stripe.IssuingNetworkTokenVisa?
        public var walletProvider: Stripe.IssuingNetworkTokenWalletProvider?

        public init(
            type: Stripe.IssuingNetworkTokenNetworkData.TypeValue,
            device: Stripe.IssuingNetworkTokenDevice? = nil,
            mastercard: Stripe.IssuingNetworkTokenMastercard? = nil,
            visa: Stripe.IssuingNetworkTokenVisa? = nil,
            walletProvider: Stripe.IssuingNetworkTokenWalletProvider? = nil
        ) {
            self.type = type
            self.device = device
            self.mastercard = mastercard
            self.visa = visa
            self.walletProvider = walletProvider
        }
    }
}

extension Stripe.IssuingNetworkTokenNetworkData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mastercard": .mastercard
            case "visa": .visa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mastercard: "mastercard"
        case .visa: "visa"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingNetworkTokenNetworkData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mastercard
        case visa
        case other(String)
    }
}
