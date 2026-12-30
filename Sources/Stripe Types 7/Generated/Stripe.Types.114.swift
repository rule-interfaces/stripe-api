public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordIdeal: Hashable, Sendable, JSON.Coded {
        public var bank: Stripe.PaymentMethodDetailsPaymentRecordIdeal.Bank?
        public var bic: Stripe.PaymentMethodDetailsPaymentRecordIdeal.Bic?
        public var generatedSepaDebit: Stripe.Expandable<Stripe.PaymentMethod>?
        public var generatedSepaDebitMandate: Stripe.Expandable<Stripe.Mandate>?
        public var ibanLast4: String?
        public var transactionId: String?
        public var verifiedName: String?

        public init(
            bank: Stripe.PaymentMethodDetailsPaymentRecordIdeal.Bank? = nil,
            bic: Stripe.PaymentMethodDetailsPaymentRecordIdeal.Bic? = nil,
            generatedSepaDebit: Stripe.Expandable<Stripe.PaymentMethod>? = nil,
            generatedSepaDebitMandate: Stripe.Expandable<Stripe.Mandate>? = nil,
            ibanLast4: String? = nil,
            transactionId: String? = nil,
            verifiedName: String? = nil
        ) {
            self.bank = bank
            self.bic = bic
            self.generatedSepaDebit = generatedSepaDebit
            self.generatedSepaDebitMandate = generatedSepaDebitMandate
            self.ibanLast4 = ibanLast4
            self.transactionId = transactionId
            self.verifiedName = verifiedName
        }
    }
}

extension Stripe.PaymentMethodDetailsPaymentRecordIdeal.Bank {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "abn_amro": .abnAmro
            case "adyen": .adyen
            case "asn_bank": .asnBank
            case "bunq": .bunq
            case "buut": .buut
            case "finom": .finom
            case "handelsbanken": .handelsbanken
            case "ing": .ing
            case "knab": .knab
            case "mollie": .mollie
            case "moneyou": .moneyou
            case "n26": .n26
            case "nn": .nn
            case "rabobank": .rabobank
            case "regiobank": .regiobank
            case "revolut": .revolut
            case "sns_bank": .snsBank
            case "triodos_bank": .triodosBank
            case "van_lanschot": .vanLanschot
            case "yoursafe": .yoursafe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .abnAmro: "abn_amro"
        case .adyen: "adyen"
        case .asnBank: "asn_bank"
        case .bunq: "bunq"
        case .buut: "buut"
        case .finom: "finom"
        case .handelsbanken: "handelsbanken"
        case .ing: "ing"
        case .knab: "knab"
        case .mollie: "mollie"
        case .moneyou: "moneyou"
        case .n26: "n26"
        case .nn: "nn"
        case .rabobank: "rabobank"
        case .regiobank: "regiobank"
        case .revolut: "revolut"
        case .snsBank: "sns_bank"
        case .triodosBank: "triodos_bank"
        case .vanLanschot: "van_lanschot"
        case .yoursafe: "yoursafe"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodDetailsPaymentRecordIdeal.Bic {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ABNANL2A": .abnanl2a
            case "ADYBNL2A": .adybnl2a
            case "ASNBNL21": .asnbnl21
            case "BITSNL2A": .bitsnl2a
            case "BUNQNL2A": .bunqnl2a
            case "BUUTNL2A": .buutnl2a
            case "FNOMNL22": .fnomnl22
            case "FVLBNL22": .fvlbnl22
            case "HANDNL2A": .handnl2a
            case "INGBNL2A": .ingbnl2a
            case "KNABNL2H": .knabnl2h
            case "MLLENL2A": .mllenl2a
            case "MOYONL21": .moyonl21
            case "NNBANL2G": .nnbanl2g
            case "NTSBDEB1": .ntsbdeb1
            case "RABONL2U": .rabonl2u
            case "RBRBNL21": .rbrbnl21
            case "REVOIE23": .revoie23
            case "REVOLT21": .revolt21
            case "SNSBNL2A": .snsbnl2a
            case "TRIONL2U": .trionl2u
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .abnanl2a: "ABNANL2A"
        case .adybnl2a: "ADYBNL2A"
        case .asnbnl21: "ASNBNL21"
        case .bitsnl2a: "BITSNL2A"
        case .bunqnl2a: "BUNQNL2A"
        case .buutnl2a: "BUUTNL2A"
        case .fnomnl22: "FNOMNL22"
        case .fvlbnl22: "FVLBNL22"
        case .handnl2a: "HANDNL2A"
        case .ingbnl2a: "INGBNL2A"
        case .knabnl2h: "KNABNL2H"
        case .mllenl2a: "MLLENL2A"
        case .moyonl21: "MOYONL21"
        case .nnbanl2g: "NNBANL2G"
        case .ntsbdeb1: "NTSBDEB1"
        case .rabonl2u: "RABONL2U"
        case .rbrbnl21: "RBRBNL21"
        case .revoie23: "REVOIE23"
        case .revolt21: "REVOLT21"
        case .snsbnl2a: "SNSBNL2A"
        case .trionl2u: "TRIONL2U"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodDetailsPaymentRecordIdeal {
    public enum Bank: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case abnAmro
        case adyen
        case asnBank
        case bunq
        case buut
        case finom
        case handelsbanken
        case ing
        case knab
        case mollie
        case moneyou
        case n26
        case nn
        case rabobank
        case regiobank
        case revolut
        case snsBank
        case triodosBank
        case vanLanschot
        case yoursafe
        case other(String)
    }
}

extension Stripe.PaymentMethodDetailsPaymentRecordIdeal {
    public enum Bic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case abnanl2a
        case adybnl2a
        case asnbnl21
        case bitsnl2a
        case bunqnl2a
        case buutnl2a
        case fnomnl22
        case fvlbnl22
        case handnl2a
        case ingbnl2a
        case knabnl2h
        case mllenl2a
        case moyonl21
        case nnbanl2g
        case ntsbdeb1
        case rabonl2u
        case rbrbnl21
        case revoie23
        case revolt21
        case snsbnl2a
        case trionl2u
        case other(String)
    }
}
