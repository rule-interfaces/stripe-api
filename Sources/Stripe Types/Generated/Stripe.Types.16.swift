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
    public struct TreasuryReceivedDebit: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var description: String
        public var id: String
        public var linkedFlows: Stripe.TreasuryReceivedDebitsResourceLinkedFlows
        public var livemode: Bool
        public var network: Stripe.TreasuryReceivedDebit.Network
        public let object: Stripe.TreasuryReceivedDebit.Object
        public var status: Stripe.TreasuryReceivedDebit.Status
        public var failureCode: Stripe.TreasuryReceivedDebit.FailureCode?
        public var financialAccount: String?
        public var hostedRegulatoryReceiptUrl: String?
        public var initiatingPaymentMethodDetails: Stripe.TreasurySharedResourceInitiatingPaymentMethodDetailsInitiatingPaymentMethodDetails?
        public var reversalDetails: Stripe.TreasuryReceivedDebitsResourceReversalDetails?
        public var transaction: Stripe.Expandable<Stripe.TreasuryTransaction>?

        @inline(never)
        public init(
            amount: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            description: String,
            id: String,
            linkedFlows: Stripe.TreasuryReceivedDebitsResourceLinkedFlows,
            livemode: Bool,
            network: Stripe.TreasuryReceivedDebit.Network,
            status: Stripe.TreasuryReceivedDebit.Status,
            failureCode: Stripe.TreasuryReceivedDebit.FailureCode? = nil,
            financialAccount: String? = nil,
            hostedRegulatoryReceiptUrl: String? = nil,
            initiatingPaymentMethodDetails: Stripe.TreasurySharedResourceInitiatingPaymentMethodDetailsInitiatingPaymentMethodDetails? = nil,
            reversalDetails: Stripe.TreasuryReceivedDebitsResourceReversalDetails? = nil,
            transaction: Stripe.Expandable<Stripe.TreasuryTransaction>? = nil
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.description = description
            self.id = id
            self.linkedFlows = linkedFlows
            self.livemode = livemode
            self.network = network
            self.status = status
            self.failureCode = failureCode
            self.financialAccount = financialAccount
            self.hostedRegulatoryReceiptUrl = hostedRegulatoryReceiptUrl
            self.initiatingPaymentMethodDetails = initiatingPaymentMethodDetails
            self.reversalDetails = reversalDetails
            self.transaction = transaction
            self.object = .treasuryReceivedDebit
        }

        private init(
            amount: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            description: String,
            id: String,
            linkedFlows: Stripe.TreasuryReceivedDebitsResourceLinkedFlows,
            livemode: Bool,
            network: Stripe.TreasuryReceivedDebit.Network,
            object: Stripe.TreasuryReceivedDebit.Object,
            status: Stripe.TreasuryReceivedDebit.Status,
            failureCode: Stripe.TreasuryReceivedDebit.FailureCode?,
            financialAccount: String?,
            hostedRegulatoryReceiptUrl: String?,
            initiatingPaymentMethodDetails: Stripe.TreasurySharedResourceInitiatingPaymentMethodDetailsInitiatingPaymentMethodDetails?,
            reversalDetails: Stripe.TreasuryReceivedDebitsResourceReversalDetails?,
            transaction: Stripe.Expandable<Stripe.TreasuryTransaction>?
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.description = description
            self.id = id
            self.linkedFlows = linkedFlows
            self.livemode = livemode
            self.network = network
            self.object = object
            self.status = status
            self.failureCode = failureCode
            self.financialAccount = financialAccount
            self.hostedRegulatoryReceiptUrl = hostedRegulatoryReceiptUrl
            self.initiatingPaymentMethodDetails = initiatingPaymentMethodDetails
            self.reversalDetails = reversalDetails
            self.transaction = transaction
        }
    }
}

extension Stripe.TreasuryReceivedDebit.FailureCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account_closed": .accountClosed
            case "account_frozen": .accountFrozen
            case "insufficient_funds": .insufficientFunds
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
        case .insufficientFunds: "insufficient_funds"
        case .internationalTransaction: "international_transaction"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.TreasuryReceivedDebit.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach": .ach
            case "card": .card
            case "stripe": .stripe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ach"
        case .card: "card"
        case .stripe: "stripe"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryReceivedDebit.Object {
    public var description: String { rawValue }
}

extension Stripe.TreasuryReceivedDebit.Status {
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

extension Stripe.TreasuryReceivedDebit {
    public enum FailureCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountClosed
        case accountFrozen
        case insufficientFunds
        case internationalTransaction
        case other
        case otherValue(String)
    }
}

extension Stripe.TreasuryReceivedDebit {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case card
        case stripe
        case other(String)
    }
}

extension Stripe.TreasuryReceivedDebit {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case treasuryReceivedDebit = "treasury.received_debit"
    }
}

extension Stripe.TreasuryReceivedDebit {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case succeeded
        case other(String)
    }
}
