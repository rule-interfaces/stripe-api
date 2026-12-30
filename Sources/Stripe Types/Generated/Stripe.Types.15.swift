public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryReceivedCredit: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var description: String
        public var id: String
        public var initiatingPaymentMethodDetails: Stripe.TreasurySharedResourceInitiatingPaymentMethodDetailsInitiatingPaymentMethodDetails
        public var linkedFlows: Stripe.Indirect<Stripe.TreasuryReceivedCreditsResourceLinkedFlows>
        public var livemode: Bool
        public var network: Stripe.TreasuryReceivedCredit.Network
        public let object: Stripe.TreasuryReceivedCredit.Object
        public var status: Stripe.TreasuryReceivedCredit.Status
        public var failureCode: Stripe.TreasuryReceivedCredit.FailureCode?
        public var financialAccount: String?
        public var hostedRegulatoryReceiptUrl: String?
        public var reversalDetails: Stripe.TreasuryReceivedCreditsResourceReversalDetails?
        public var transaction: Stripe.Expandable<Stripe.TreasuryTransaction>?

        public init(
            amount: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            description: String,
            id: String,
            initiatingPaymentMethodDetails: Stripe.TreasurySharedResourceInitiatingPaymentMethodDetailsInitiatingPaymentMethodDetails,
            linkedFlows: Stripe.Indirect<Stripe.TreasuryReceivedCreditsResourceLinkedFlows>,
            livemode: Bool,
            network: Stripe.TreasuryReceivedCredit.Network,
            status: Stripe.TreasuryReceivedCredit.Status,
            failureCode: Stripe.TreasuryReceivedCredit.FailureCode? = nil,
            financialAccount: String? = nil,
            hostedRegulatoryReceiptUrl: String? = nil,
            reversalDetails: Stripe.TreasuryReceivedCreditsResourceReversalDetails? = nil,
            transaction: Stripe.Expandable<Stripe.TreasuryTransaction>? = nil
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.description = description
            self.id = id
            self.initiatingPaymentMethodDetails = initiatingPaymentMethodDetails
            self.linkedFlows = linkedFlows
            self.livemode = livemode
            self.network = network
            self.status = status
            self.failureCode = failureCode
            self.financialAccount = financialAccount
            self.hostedRegulatoryReceiptUrl = hostedRegulatoryReceiptUrl
            self.reversalDetails = reversalDetails
            self.transaction = transaction
            self.object = .treasuryReceivedCredit
        }

        private init(
            amount: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            description: String,
            id: String,
            initiatingPaymentMethodDetails: Stripe.TreasurySharedResourceInitiatingPaymentMethodDetailsInitiatingPaymentMethodDetails,
            linkedFlows: Stripe.Indirect<Stripe.TreasuryReceivedCreditsResourceLinkedFlows>,
            livemode: Bool,
            network: Stripe.TreasuryReceivedCredit.Network,
            object: Stripe.TreasuryReceivedCredit.Object,
            status: Stripe.TreasuryReceivedCredit.Status,
            failureCode: Stripe.TreasuryReceivedCredit.FailureCode?,
            financialAccount: String?,
            hostedRegulatoryReceiptUrl: String?,
            reversalDetails: Stripe.TreasuryReceivedCreditsResourceReversalDetails?,
            transaction: Stripe.Expandable<Stripe.TreasuryTransaction>?
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.description = description
            self.id = id
            self.initiatingPaymentMethodDetails = initiatingPaymentMethodDetails
            self.linkedFlows = linkedFlows
            self.livemode = livemode
            self.network = network
            self.object = object
            self.status = status
            self.failureCode = failureCode
            self.financialAccount = financialAccount
            self.hostedRegulatoryReceiptUrl = hostedRegulatoryReceiptUrl
            self.reversalDetails = reversalDetails
            self.transaction = transaction
        }
    }
}

extension Stripe.TreasuryReceivedCredit.FailureCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account_closed": .accountClosed
            case "account_frozen": .accountFrozen
            case "international_transaction": .internationalTransaction
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountClosed: "account_closed"
        case .accountFrozen: "account_frozen"
        case .internationalTransaction: "international_transaction"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.TreasuryReceivedCredit.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach": .ach
            case "card": .card
            case "rtp": .rtp
            case "stripe": .stripe
            case "us_domestic_wire": .usDomesticWire
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ach"
        case .card: "card"
        case .rtp: "rtp"
        case .stripe: "stripe"
        case .usDomesticWire: "us_domestic_wire"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryReceivedCredit.Object {
    public var description: String { rawValue }
}

extension Stripe.TreasuryReceivedCredit.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryReceivedCredit {
    public enum FailureCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountClosed
        case accountFrozen
        case internationalTransaction
        case other
        case otherValue(String)
    }
}

extension Stripe.TreasuryReceivedCredit {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case card
        case rtp
        case stripe
        case usDomesticWire
        case other(String)
    }
}

extension Stripe.TreasuryReceivedCredit {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case treasuryReceivedCredit = "treasury.received_credit"
    }
}

extension Stripe.TreasuryReceivedCredit {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case succeeded
        case other(String)
    }
}
