public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordP24: Hashable, Sendable, JSON.Coded {
        public var bank: Stripe.PaymentMethodDetailsPaymentRecordP24.Bank?
        public var reference: String?
        public var verifiedName: String?

        public init(bank: Stripe.PaymentMethodDetailsPaymentRecordP24.Bank? = nil, reference: String? = nil, verifiedName: String? = nil) {
            self.bank = bank
            self.reference = reference
            self.verifiedName = verifiedName
        }
    }
}

extension Stripe.PaymentMethodDetailsPaymentRecordP24.Bank {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "alior_bank": .aliorBank
            case "bank_millennium": .bankMillennium
            case "bank_nowy_bfg_sa": .bankNowyBfgSa
            case "bank_pekao_sa": .bankPekaoSa
            case "banki_spbdzielcze": .bankiSpbdzielcze
            case "blik": .blik
            case "bnp_paribas": .bnpParibas
            case "boz": .boz
            case "citi_handlowy": .citiHandlowy
            case "credit_agricole": .creditAgricole
            case "envelobank": .envelobank
            case "etransfer_pocztowy24": .etransferPocztowy24
            case "getin_bank": .getinBank
            case "ideabank": .ideabank
            case "ing": .ing
            case "inteligo": .inteligo
            case "mbank_mtransfer": .mbankMtransfer
            case "nest_przelew": .nestPrzelew
            case "noble_pay": .noblePay
            case "pbac_z_ipko": .pbacZIpko
            case "plus_bank": .plusBank
            case "santander_przelew24": .santanderPrzelew24
            case "tmobile_usbugi_bankowe": .tmobileUsbugiBankowe
            case "toyota_bank": .toyotaBank
            case "velobank": .velobank
            case "volkswagen_bank": .volkswagenBank
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aliorBank: "alior_bank"
        case .bankMillennium: "bank_millennium"
        case .bankNowyBfgSa: "bank_nowy_bfg_sa"
        case .bankPekaoSa: "bank_pekao_sa"
        case .bankiSpbdzielcze: "banki_spbdzielcze"
        case .blik: "blik"
        case .bnpParibas: "bnp_paribas"
        case .boz: "boz"
        case .citiHandlowy: "citi_handlowy"
        case .creditAgricole: "credit_agricole"
        case .envelobank: "envelobank"
        case .etransferPocztowy24: "etransfer_pocztowy24"
        case .getinBank: "getin_bank"
        case .ideabank: "ideabank"
        case .ing: "ing"
        case .inteligo: "inteligo"
        case .mbankMtransfer: "mbank_mtransfer"
        case .nestPrzelew: "nest_przelew"
        case .noblePay: "noble_pay"
        case .pbacZIpko: "pbac_z_ipko"
        case .plusBank: "plus_bank"
        case .santanderPrzelew24: "santander_przelew24"
        case .tmobileUsbugiBankowe: "tmobile_usbugi_bankowe"
        case .toyotaBank: "toyota_bank"
        case .velobank: "velobank"
        case .volkswagenBank: "volkswagen_bank"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodDetailsPaymentRecordP24 {
    public enum Bank: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aliorBank
        case bankMillennium
        case bankNowyBfgSa
        case bankPekaoSa
        case bankiSpbdzielcze
        case blik
        case bnpParibas
        case boz
        case citiHandlowy
        case creditAgricole
        case envelobank
        case etransferPocztowy24
        case getinBank
        case ideabank
        case ing
        case inteligo
        case mbankMtransfer
        case nestPrzelew
        case noblePay
        case pbacZIpko
        case plusBank
        case santanderPrzelew24
        case tmobileUsbugiBankowe
        case toyotaBank
        case velobank
        case volkswagenBank
        case other(String)
    }
}
