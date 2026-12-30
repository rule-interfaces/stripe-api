public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransferResourceUsBankTransfer: Hashable, Sendable, JSON.Coded {
        public var network: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransferResourceUsBankTransfer.Network?
        public var senderName: String?

        public init(network: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransferResourceUsBankTransfer.Network? = nil, senderName: String? = nil) {
            self.network = network
            self.senderName = senderName
        }
    }
}

extension Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransferResourceUsBankTransfer.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach": .ach
            case "domestic_wire_us": .domesticWireUs
            case "fednow": .fednow
            case "rtp": .rtp
            case "swift": .swift
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ach"
        case .domesticWireUs: "domestic_wire_us"
        case .fednow: "fednow"
        case .rtp: "rtp"
        case .swift: "swift"
        case .other(let value): value
        }
    }
}

extension Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransferResourceUsBankTransfer {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case domesticWireUs
        case fednow
        case rtp
        case swift
        case other(String)
    }
}
