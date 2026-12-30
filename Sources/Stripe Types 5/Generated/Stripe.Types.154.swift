public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FundingInstructionsBankTransferFinancialAddress: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.FundingInstructionsBankTransferFinancialAddress.TypeValue
        public var aba: Stripe.FundingInstructionsBankTransferAbaRecord?
        public var iban: Stripe.FundingInstructionsBankTransferIbanRecord?
        public var sortCode: Stripe.FundingInstructionsBankTransferSortCodeRecord?
        public var spei: Stripe.FundingInstructionsBankTransferSpeiRecord?
        public var supportedNetworks: [Stripe.FundingInstructionsBankTransferFinancialAddress.SupportedNetworks]?
        public var swift: Stripe.FundingInstructionsBankTransferSwiftRecord?
        public var zengin: Stripe.FundingInstructionsBankTransferZenginRecord?

        @inline(never)
        public init(
            type: Stripe.FundingInstructionsBankTransferFinancialAddress.TypeValue,
            aba: Stripe.FundingInstructionsBankTransferAbaRecord? = nil,
            iban: Stripe.FundingInstructionsBankTransferIbanRecord? = nil,
            sortCode: Stripe.FundingInstructionsBankTransferSortCodeRecord? = nil,
            spei: Stripe.FundingInstructionsBankTransferSpeiRecord? = nil,
            supportedNetworks: [Stripe.FundingInstructionsBankTransferFinancialAddress.SupportedNetworks]? = nil,
            swift: Stripe.FundingInstructionsBankTransferSwiftRecord? = nil,
            zengin: Stripe.FundingInstructionsBankTransferZenginRecord? = nil
        ) {
            self.type = type
            self.aba = aba
            self.iban = iban
            self.sortCode = sortCode
            self.spei = spei
            self.supportedNetworks = supportedNetworks
            self.swift = swift
            self.zengin = zengin
        }
    }
}

extension Stripe.FundingInstructionsBankTransferFinancialAddress.SupportedNetworks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach": .ach
            case "bacs": .bacs
            case "chaps": .chaps
            case "domestic_wire_us": .domesticWireUs
            case "fps": .fps
            case "sepa": .sepa
            case "spei": .spei
            case "swift": .swift
            case "zengin": .zengin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ach"
        case .bacs: "bacs"
        case .chaps: "chaps"
        case .domesticWireUs: "domestic_wire_us"
        case .fps: "fps"
        case .sepa: "sepa"
        case .spei: "spei"
        case .swift: "swift"
        case .zengin: "zengin"
        case .other(let value): value
        }
    }
}

extension Stripe.FundingInstructionsBankTransferFinancialAddress.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aba": .aba
            case "iban": .iban
            case "sort_code": .sortCode
            case "spei": .spei
            case "swift": .swift
            case "zengin": .zengin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aba: "aba"
        case .iban: "iban"
        case .sortCode: "sort_code"
        case .spei: "spei"
        case .swift: "swift"
        case .zengin: "zengin"
        case .other(let value): value
        }
    }
}

extension Stripe.FundingInstructionsBankTransferFinancialAddress {
    public enum SupportedNetworks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case bacs
        case chaps
        case domesticWireUs
        case fps
        case sepa
        case spei
        case swift
        case zengin
        case other(String)
    }
}

extension Stripe.FundingInstructionsBankTransferFinancialAddress {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aba
        case iban
        case sortCode
        case spei
        case swift
        case zengin
        case other(String)
    }
}
