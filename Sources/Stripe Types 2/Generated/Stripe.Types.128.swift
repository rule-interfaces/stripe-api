public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsCrypto: Hashable, Sendable, JSON.Coded {
        public var buyerAddress: String?
        public var network: Stripe.PaymentMethodDetailsCrypto.Network?
        public var tokenCurrency: Stripe.PaymentMethodDetailsCrypto.TokenCurrency?
        public var transactionHash: String?

        public init(
            buyerAddress: String? = nil,
            network: Stripe.PaymentMethodDetailsCrypto.Network? = nil,
            tokenCurrency: Stripe.PaymentMethodDetailsCrypto.TokenCurrency? = nil,
            transactionHash: String? = nil
        ) {
            self.buyerAddress = buyerAddress
            self.network = network
            self.tokenCurrency = tokenCurrency
            self.transactionHash = transactionHash
        }
    }
}

extension Stripe.PaymentMethodDetailsCrypto.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base": .base
            case "ethereum": .ethereum
            case "polygon": .polygon
            case "solana": .solana
            case "sui": .sui
            case "tempo": .tempo
            case "tron": .tron
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .base: "base"
        case .ethereum: "ethereum"
        case .polygon: "polygon"
        case .solana: "solana"
        case .sui: "sui"
        case .tempo: "tempo"
        case .tron: "tron"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodDetailsCrypto.TokenCurrency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ousd": .ousd
            case "phantom_cash": .phantomCash
            case "usdc": .usdc
            case "usdg": .usdg
            case "usdp": .usdp
            case "usdsui": .usdsui
            case "usdt": .usdt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ousd: "ousd"
        case .phantomCash: "phantom_cash"
        case .usdc: "usdc"
        case .usdg: "usdg"
        case .usdp: "usdp"
        case .usdsui: "usdsui"
        case .usdt: "usdt"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodDetailsCrypto {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base
        case ethereum
        case polygon
        case solana
        case sui
        case tempo
        case tron
        case other(String)
    }
}

extension Stripe.PaymentMethodDetailsCrypto {
    public enum TokenCurrency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ousd
        case phantomCash
        case usdc
        case usdg
        case usdp
        case usdsui
        case usdt
        case other(String)
    }
}
