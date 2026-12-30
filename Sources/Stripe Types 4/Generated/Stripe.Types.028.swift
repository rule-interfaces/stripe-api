public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2MoneyManagementInboundTransfer: Hashable, Sendable, JSON.Coded {
        public var amount: Stripe.V2MoneyManagementInboundTransfer.Amount
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var from: Stripe.V2MoneyManagementInboundTransfer.From
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2MoneyManagementInboundTransfer.Object
        public var to: Stripe.V2MoneyManagementInboundTransfer.To
        public var transferHistory: [Stripe.V2MoneyManagementInboundTransfer.TransferHistory]
        public var metadata: [String: String]?

        public init(
            amount: Stripe.V2MoneyManagementInboundTransfer.Amount,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            from: Stripe.V2MoneyManagementInboundTransfer.From,
            id: String,
            livemode: Bool,
            to: Stripe.V2MoneyManagementInboundTransfer.To,
            transferHistory: [Stripe.V2MoneyManagementInboundTransfer.TransferHistory],
            metadata: [String: String]? = nil
        ) {
            self.amount = amount
            self.created = created
            self.description = description
            self.from = from
            self.id = id
            self.livemode = livemode
            self.to = to
            self.transferHistory = transferHistory
            self.metadata = metadata
            self.object = .v2MoneyManagementInboundTransfer
        }

        private init(
            amount: Stripe.V2MoneyManagementInboundTransfer.Amount,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            from: Stripe.V2MoneyManagementInboundTransfer.From,
            id: String,
            livemode: Bool,
            object: Stripe.V2MoneyManagementInboundTransfer.Object,
            to: Stripe.V2MoneyManagementInboundTransfer.To,
            transferHistory: [Stripe.V2MoneyManagementInboundTransfer.TransferHistory],
            metadata: [String: String]?
        ) {
            self.amount = amount
            self.created = created
            self.description = description
            self.from = from
            self.id = id
            self.livemode = livemode
            self.object = object
            self.to = to
            self.transferHistory = transferHistory
            self.metadata = metadata
        }
    }
}

extension Stripe.V2MoneyManagementInboundTransfer.From {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Debited: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension Stripe.V2MoneyManagementInboundTransfer.From {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethod: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var usBankAccount: String?

        public init(type: String, usBankAccount: String? = nil) {
            self.type = type
            self.usBankAccount = usBankAccount
        }
    }
}

extension Stripe.V2MoneyManagementInboundTransfer.Object {
    public var description: String { rawValue }
}

extension Stripe.V2MoneyManagementInboundTransfer.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credited: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension Stripe.V2MoneyManagementInboundTransfer.TransferHistory.BankDebitFailed.FailureReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bank_account_closed": .bankAccountClosed
            case "bank_account_not_found": .bankAccountNotFound
            case "bank_debit_could_not_be_processed": .bankDebitCouldNotBeProcessed
            case "bank_debit_not_authorized": .bankDebitNotAuthorized
            case "insufficient_funds": .insufficientFunds
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccountClosed: "bank_account_closed"
        case .bankAccountNotFound: "bank_account_not_found"
        case .bankDebitCouldNotBeProcessed: "bank_debit_could_not_be_processed"
        case .bankDebitNotAuthorized: "bank_debit_not_authorized"
        case .insufficientFunds: "insufficient_funds"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementInboundTransfer.TransferHistory.BankDebitFailed {
    public enum FailureReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccountClosed
        case bankAccountNotFound
        case bankDebitCouldNotBeProcessed
        case bankDebitNotAuthorized
        case insufficientFunds
        case other(String)
    }
}

extension Stripe.V2MoneyManagementInboundTransfer.TransferHistory.BankDebitReturned.ReturnReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bank_account_closed": .bankAccountClosed
            case "bank_account_not_found": .bankAccountNotFound
            case "bank_debit_could_not_be_processed": .bankDebitCouldNotBeProcessed
            case "bank_debit_not_authorized": .bankDebitNotAuthorized
            case "insufficient_funds": .insufficientFunds
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccountClosed: "bank_account_closed"
        case .bankAccountNotFound: "bank_account_not_found"
        case .bankDebitCouldNotBeProcessed: "bank_debit_could_not_be_processed"
        case .bankDebitNotAuthorized: "bank_debit_not_authorized"
        case .insufficientFunds: "insufficient_funds"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementInboundTransfer.TransferHistory.BankDebitReturned {
    public enum ReturnReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccountClosed
        case bankAccountNotFound
        case bankDebitCouldNotBeProcessed
        case bankDebitNotAuthorized
        case insufficientFunds
        case other(String)
    }
}

extension Stripe.V2MoneyManagementInboundTransfer.TransferHistory.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bank_debit_failed": .bankDebitFailed
            case "bank_debit_processing": .bankDebitProcessing
            case "bank_debit_queued": .bankDebitQueued
            case "bank_debit_returned": .bankDebitReturned
            case "bank_debit_succeeded": .bankDebitSucceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankDebitFailed: "bank_debit_failed"
        case .bankDebitProcessing: "bank_debit_processing"
        case .bankDebitQueued: "bank_debit_queued"
        case .bankDebitReturned: "bank_debit_returned"
        case .bankDebitSucceeded: "bank_debit_succeeded"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementInboundTransfer.TransferHistory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankDebitFailed: Hashable, Sendable, JSON.Coded {
        public var failureReason: Stripe.V2MoneyManagementInboundTransfer.TransferHistory.BankDebitFailed.FailureReason

        public init(failureReason: Stripe.V2MoneyManagementInboundTransfer.TransferHistory.BankDebitFailed.FailureReason) {
            self.failureReason = failureReason
        }
    }
}

extension Stripe.V2MoneyManagementInboundTransfer.TransferHistory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankDebitReturned: Hashable, Sendable, JSON.Coded {
        public var returnReason: Stripe.V2MoneyManagementInboundTransfer.TransferHistory.BankDebitReturned.ReturnReason

        public init(returnReason: Stripe.V2MoneyManagementInboundTransfer.TransferHistory.BankDebitReturned.ReturnReason) {
            self.returnReason = returnReason
        }
    }
}

extension Stripe.V2MoneyManagementInboundTransfer.TransferHistory {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankDebitFailed
        case bankDebitProcessing
        case bankDebitQueued
        case bankDebitReturned
        case bankDebitSucceeded
        case other(String)
    }
}

extension Stripe.V2MoneyManagementInboundTransfer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension Stripe.V2MoneyManagementInboundTransfer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct From: Hashable, Sendable, JSON.Coded {
        public var debited: Stripe.V2MoneyManagementInboundTransfer.From.Debited
        public var paymentMethod: Stripe.V2MoneyManagementInboundTransfer.From.PaymentMethod

        public init(debited: Stripe.V2MoneyManagementInboundTransfer.From.Debited, paymentMethod: Stripe.V2MoneyManagementInboundTransfer.From.PaymentMethod) {
            self.debited = debited
            self.paymentMethod = paymentMethod
        }
    }
}

extension Stripe.V2MoneyManagementInboundTransfer {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2MoneyManagementInboundTransfer = "v2.money_management.inbound_transfer"
    }
}

extension Stripe.V2MoneyManagementInboundTransfer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct To: Hashable, Sendable, JSON.Coded {
        public var credited: Stripe.V2MoneyManagementInboundTransfer.To.Credited
        public var financialAccount: String

        public init(credited: Stripe.V2MoneyManagementInboundTransfer.To.Credited, financialAccount: String) {
            self.credited = credited
            self.financialAccount = financialAccount
        }
    }
}

extension Stripe.V2MoneyManagementInboundTransfer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferHistory: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var effectiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var type: Stripe.V2MoneyManagementInboundTransfer.TransferHistory.TypeValue
        public var bankDebitFailed: Stripe.V2MoneyManagementInboundTransfer.TransferHistory.BankDebitFailed?
        public var bankDebitProcessing: JSON?
        public var bankDebitQueued: JSON?
        public var bankDebitReturned: Stripe.V2MoneyManagementInboundTransfer.TransferHistory.BankDebitReturned?
        public var bankDebitSucceeded: JSON?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            effectiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            type: Stripe.V2MoneyManagementInboundTransfer.TransferHistory.TypeValue,
            bankDebitFailed: Stripe.V2MoneyManagementInboundTransfer.TransferHistory.BankDebitFailed? = nil,
            bankDebitProcessing: JSON? = nil,
            bankDebitQueued: JSON? = nil,
            bankDebitReturned: Stripe.V2MoneyManagementInboundTransfer.TransferHistory.BankDebitReturned? = nil,
            bankDebitSucceeded: JSON? = nil
        ) {
            self.created = created
            self.effectiveAt = effectiveAt
            self.id = id
            self.type = type
            self.bankDebitFailed = bankDebitFailed
            self.bankDebitProcessing = bankDebitProcessing
            self.bankDebitQueued = bankDebitQueued
            self.bankDebitReturned = bankDebitReturned
            self.bankDebitSucceeded = bankDebitSucceeded
        }
    }
}
