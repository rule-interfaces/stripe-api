public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTransaction: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var id: String
        public var livemode: Bool
        public let object: Stripe.SourceTransaction.Object
        public var source: String
        public var status: String
        public var type: Stripe.SourceTransaction.TypeValue
        public var achCreditTransfer: Stripe.SourceTransactionAchCreditTransferData?
        public var chfCreditTransfer: Stripe.SourceTransactionChfCreditTransferData?
        public var gbpCreditTransfer: Stripe.SourceTransactionGbpCreditTransferData?
        public var paperCheck: Stripe.SourceTransactionPaperCheckData?
        public var sepaCreditTransfer: Stripe.SourceTransactionSepaCreditTransferData?

        public init(
            amount: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            livemode: Bool,
            source: String,
            status: String,
            type: Stripe.SourceTransaction.TypeValue,
            achCreditTransfer: Stripe.SourceTransactionAchCreditTransferData? = nil,
            chfCreditTransfer: Stripe.SourceTransactionChfCreditTransferData? = nil,
            gbpCreditTransfer: Stripe.SourceTransactionGbpCreditTransferData? = nil,
            paperCheck: Stripe.SourceTransactionPaperCheckData? = nil,
            sepaCreditTransfer: Stripe.SourceTransactionSepaCreditTransferData? = nil
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.id = id
            self.livemode = livemode
            self.source = source
            self.status = status
            self.type = type
            self.achCreditTransfer = achCreditTransfer
            self.chfCreditTransfer = chfCreditTransfer
            self.gbpCreditTransfer = gbpCreditTransfer
            self.paperCheck = paperCheck
            self.sepaCreditTransfer = sepaCreditTransfer
            self.object = .sourceTransaction
        }

        private init(
            amount: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            livemode: Bool,
            object: Stripe.SourceTransaction.Object,
            source: String,
            status: String,
            type: Stripe.SourceTransaction.TypeValue,
            achCreditTransfer: Stripe.SourceTransactionAchCreditTransferData?,
            chfCreditTransfer: Stripe.SourceTransactionChfCreditTransferData?,
            gbpCreditTransfer: Stripe.SourceTransactionGbpCreditTransferData?,
            paperCheck: Stripe.SourceTransactionPaperCheckData?,
            sepaCreditTransfer: Stripe.SourceTransactionSepaCreditTransferData?
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.id = id
            self.livemode = livemode
            self.object = object
            self.source = source
            self.status = status
            self.type = type
            self.achCreditTransfer = achCreditTransfer
            self.chfCreditTransfer = chfCreditTransfer
            self.gbpCreditTransfer = gbpCreditTransfer
            self.paperCheck = paperCheck
            self.sepaCreditTransfer = sepaCreditTransfer
        }
    }
}

extension Stripe.SourceTransaction.Object {
    public var description: String { rawValue }
}

extension Stripe.SourceTransaction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach_credit_transfer": .achCreditTransfer
            case "ach_debit": .achDebit
            case "alipay": .alipay
            case "bancontact": .bancontact
            case "card": .card
            case "card_present": .cardPresent
            case "eps": .eps
            case "giropay": .giropay
            case "ideal": .ideal
            case "klarna": .klarna
            case "multibanco": .multibanco
            case "p24": .p24
            case "sepa_debit": .sepaDebit
            case "sofort": .sofort
            case "three_d_secure": .threeDSecure
            case "wechat": .wechat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .achCreditTransfer: "ach_credit_transfer"
        case .achDebit: "ach_debit"
        case .alipay: "alipay"
        case .bancontact: "bancontact"
        case .card: "card"
        case .cardPresent: "card_present"
        case .eps: "eps"
        case .giropay: "giropay"
        case .ideal: "ideal"
        case .klarna: "klarna"
        case .multibanco: "multibanco"
        case .p24: "p24"
        case .sepaDebit: "sepa_debit"
        case .sofort: "sofort"
        case .threeDSecure: "three_d_secure"
        case .wechat: "wechat"
        case .other(let value): value
        }
    }
}

extension Stripe.SourceTransaction {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sourceTransaction = "source_transaction"
    }
}

extension Stripe.SourceTransaction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case achCreditTransfer
        case achDebit
        case alipay
        case bancontact
        case card
        case cardPresent
        case eps
        case giropay
        case ideal
        case klarna
        case multibanco
        case p24
        case sepaDebit
        case sofort
        case threeDSecure
        case wechat
        case other(String)
    }
}
