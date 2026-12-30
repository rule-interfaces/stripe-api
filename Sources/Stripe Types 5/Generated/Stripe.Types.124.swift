public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryFinancialAccountsResourceFinancialAddress: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.TreasuryFinancialAccountsResourceFinancialAddress.TypeValue
        public var aba: Stripe.TreasuryFinancialAccountsResourceAbaRecord?
        public var supportedNetworks: [Stripe.TreasuryFinancialAccountsResourceFinancialAddress.SupportedNetworks]?

        public init(aba: Stripe.TreasuryFinancialAccountsResourceAbaRecord? = nil, supportedNetworks: [Stripe.TreasuryFinancialAccountsResourceFinancialAddress.SupportedNetworks]? = nil) {
            self.aba = aba
            self.supportedNetworks = supportedNetworks
            self.type = .aba
        }

        private init(
            type: Stripe.TreasuryFinancialAccountsResourceFinancialAddress.TypeValue,
            aba: Stripe.TreasuryFinancialAccountsResourceAbaRecord?,
            supportedNetworks: [Stripe.TreasuryFinancialAccountsResourceFinancialAddress.SupportedNetworks]?
        ) {
            self.type = type
            self.aba = aba
            self.supportedNetworks = supportedNetworks
        }
    }
}

extension Stripe.TreasuryFinancialAccountsResourceFinancialAddress.SupportedNetworks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach": .ach
            case "rtp": .rtp
            case "us_domestic_wire": .usDomesticWire
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ach"
        case .rtp: "rtp"
        case .usDomesticWire: "us_domestic_wire"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryFinancialAccountsResourceFinancialAddress.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.TreasuryFinancialAccountsResourceFinancialAddress {
    public enum SupportedNetworks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case rtp
        case usDomesticWire
        case other(String)
    }
}

extension Stripe.TreasuryFinancialAccountsResourceFinancialAddress {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aba
    }
}
