public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsFpx: Hashable, Sendable, JSON.Coded {
        public var bank: Stripe.PaymentMethodDetailsFpx.Bank
        public var transactionId: String?

        public init(bank: Stripe.PaymentMethodDetailsFpx.Bank, transactionId: String? = nil) {
            self.bank = bank
            self.transactionId = transactionId
        }
    }
}

extension Stripe.PaymentMethodDetailsFpx.Bank {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "affin_bank": .affinBank
            case "agrobank": .agrobank
            case "alliance_bank": .allianceBank
            case "ambank": .ambank
            case "bank_islam": .bankIslam
            case "bank_muamalat": .bankMuamalat
            case "bank_of_china": .bankOfChina
            case "bank_rakyat": .bankRakyat
            case "bnp_paribas": .bnpParibas
            case "bsn": .bsn
            case "cimb": .cimb
            case "citibank": .citibank
            case "deutsche_bank": .deutscheBank
            case "hong_leong_bank": .hongLeongBank
            case "hsbc": .hsbc
            case "kfh": .kfh
            case "maybank2e": .maybank2e
            case "maybank2u": .maybank2u
            case "mbsb_bank": .mbsbBank
            case "ocbc": .ocbc
            case "pb_enterprise": .pbEnterprise
            case "public_bank": .publicBank
            case "rhb": .rhb
            case "standard_chartered": .standardChartered
            case "uob": .uob
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .affinBank: "affin_bank"
        case .agrobank: "agrobank"
        case .allianceBank: "alliance_bank"
        case .ambank: "ambank"
        case .bankIslam: "bank_islam"
        case .bankMuamalat: "bank_muamalat"
        case .bankOfChina: "bank_of_china"
        case .bankRakyat: "bank_rakyat"
        case .bnpParibas: "bnp_paribas"
        case .bsn: "bsn"
        case .cimb: "cimb"
        case .citibank: "citibank"
        case .deutscheBank: "deutsche_bank"
        case .hongLeongBank: "hong_leong_bank"
        case .hsbc: "hsbc"
        case .kfh: "kfh"
        case .maybank2e: "maybank2e"
        case .maybank2u: "maybank2u"
        case .mbsbBank: "mbsb_bank"
        case .ocbc: "ocbc"
        case .pbEnterprise: "pb_enterprise"
        case .publicBank: "public_bank"
        case .rhb: "rhb"
        case .standardChartered: "standard_chartered"
        case .uob: "uob"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodDetailsFpx {
    public enum Bank: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case affinBank
        case agrobank
        case allianceBank
        case ambank
        case bankIslam
        case bankMuamalat
        case bankOfChina
        case bankRakyat
        case bnpParibas
        case bsn
        case cimb
        case citibank
        case deutscheBank
        case hongLeongBank
        case hsbc
        case kfh
        case maybank2e
        case maybank2u
        case mbsbBank
        case ocbc
        case pbEnterprise
        case publicBank
        case rhb
        case standardChartered
        case uob
        case other(String)
    }
}
