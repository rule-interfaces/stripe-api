public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2MoneyManagementReceivedCredit: Hashable, Sendable, JSON.Coded {
        public var amount: Stripe.V2MoneyManagementReceivedCredit.Amount
        public var amountReceived: Stripe.V2MoneyManagementReceivedCredit.AmountReceived
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var financialAccount: String
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2MoneyManagementReceivedCredit.Object
        public var status: Stripe.V2MoneyManagementReceivedCredit.Status
        public var type: Stripe.V2MoneyManagementReceivedCredit.TypeValue
        public var balanceTransfer: Stripe.V2MoneyManagementReceivedCredit.BalanceTransfer?
        public var bankTransfer: Stripe.V2MoneyManagementReceivedCredit.BankTransfer?
        public var description: String?
        public var statusDetails: Stripe.V2MoneyManagementReceivedCredit.StatusDetails?
        public var statusTransitions: Stripe.V2MoneyManagementReceivedCredit.StatusTransitions?

        @inline(never)
        public init(
            amount: Stripe.V2MoneyManagementReceivedCredit.Amount,
            amountReceived: Stripe.V2MoneyManagementReceivedCredit.AmountReceived,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            financialAccount: String,
            id: String,
            livemode: Bool,
            status: Stripe.V2MoneyManagementReceivedCredit.Status,
            type: Stripe.V2MoneyManagementReceivedCredit.TypeValue,
            balanceTransfer: Stripe.V2MoneyManagementReceivedCredit.BalanceTransfer? = nil,
            bankTransfer: Stripe.V2MoneyManagementReceivedCredit.BankTransfer? = nil,
            description: String? = nil,
            statusDetails: Stripe.V2MoneyManagementReceivedCredit.StatusDetails? = nil,
            statusTransitions: Stripe.V2MoneyManagementReceivedCredit.StatusTransitions? = nil
        ) {
            self.amount = amount
            self.amountReceived = amountReceived
            self.created = created
            self.financialAccount = financialAccount
            self.id = id
            self.livemode = livemode
            self.status = status
            self.type = type
            self.balanceTransfer = balanceTransfer
            self.bankTransfer = bankTransfer
            self.description = description
            self.statusDetails = statusDetails
            self.statusTransitions = statusTransitions
            self.object = .v2MoneyManagementReceivedCredit
        }

        private init(
            amount: Stripe.V2MoneyManagementReceivedCredit.Amount,
            amountReceived: Stripe.V2MoneyManagementReceivedCredit.AmountReceived,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            financialAccount: String,
            id: String,
            livemode: Bool,
            object: Stripe.V2MoneyManagementReceivedCredit.Object,
            status: Stripe.V2MoneyManagementReceivedCredit.Status,
            type: Stripe.V2MoneyManagementReceivedCredit.TypeValue,
            balanceTransfer: Stripe.V2MoneyManagementReceivedCredit.BalanceTransfer?,
            bankTransfer: Stripe.V2MoneyManagementReceivedCredit.BankTransfer?,
            description: String?,
            statusDetails: Stripe.V2MoneyManagementReceivedCredit.StatusDetails?,
            statusTransitions: Stripe.V2MoneyManagementReceivedCredit.StatusTransitions?
        ) {
            self.amount = amount
            self.amountReceived = amountReceived
            self.created = created
            self.financialAccount = financialAccount
            self.id = id
            self.livemode = livemode
            self.object = object
            self.status = status
            self.type = type
            self.balanceTransfer = balanceTransfer
            self.bankTransfer = bankTransfer
            self.description = description
            self.statusDetails = statusDetails
            self.statusTransitions = statusTransitions
        }
    }
}

extension Stripe.V2MoneyManagementReceivedCredit.BalanceTransfer.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "outbound_payment": .outboundPayment
            case "outbound_transfer": .outboundTransfer
            case "payout": .payout
            case "transfer": .transfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .outboundPayment: "outbound_payment"
        case .outboundTransfer: "outbound_transfer"
        case .payout: "payout"
        case .transfer: "transfer"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementReceivedCredit.BalanceTransfer {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case outboundPayment
        case outboundTransfer
        case payout
        case transfer
        case other(String)
    }
}

extension Stripe.V2MoneyManagementReceivedCredit.BankTransfer.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach": .ach
            case "chaps": .chaps
            case "fedwire": .fedwire
            case "fps": .fps
            case "rtp": .rtp
            case "sepa": .sepa
            case "sepa_instant": .sepaInstant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ach"
        case .chaps: "chaps"
        case .fedwire: "fedwire"
        case .fps: "fps"
        case .rtp: "rtp"
        case .sepa: "sepa"
        case .sepaInstant: "sepa_instant"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementReceivedCredit.BankTransfer.OriginatingBankAccount.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aba": .aba
            case "iban": .iban
            case "sort_code": .sortCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aba: "aba"
        case .iban: "iban"
        case .sortCode: "sort_code"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementReceivedCredit.BankTransfer.OriginatingBankAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Aba: Hashable, Sendable, JSON.Coded {
        public var accountHolderName: String?
        public var bankName: String?
        public var last4: String?
        public var routingNumber: String?

        public init(accountHolderName: String? = nil, bankName: String? = nil, last4: String? = nil, routingNumber: String? = nil) {
            self.accountHolderName = accountHolderName
            self.bankName = bankName
            self.last4 = last4
            self.routingNumber = routingNumber
        }
    }
}

extension Stripe.V2MoneyManagementReceivedCredit.BankTransfer.OriginatingBankAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Iban: Hashable, Sendable, JSON.Coded {
        public var accountHolderName: String?
        public var bankName: String?
        public var bic: String?
        public var country: String?
        public var iban: String?

        public init(accountHolderName: String? = nil, bankName: String? = nil, bic: String? = nil, country: String? = nil, iban: String? = nil) {
            self.accountHolderName = accountHolderName
            self.bankName = bankName
            self.bic = bic
            self.country = country
            self.iban = iban
        }
    }
}

extension Stripe.V2MoneyManagementReceivedCredit.BankTransfer.OriginatingBankAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SortCode: Hashable, Sendable, JSON.Coded {
        public var accountHolderName: String?
        public var bankName: String?
        public var last4: String?
        public var sortCode: String?

        public init(accountHolderName: String? = nil, bankName: String? = nil, last4: String? = nil, sortCode: String? = nil) {
            self.accountHolderName = accountHolderName
            self.bankName = bankName
            self.last4 = last4
            self.sortCode = sortCode
        }
    }
}

extension Stripe.V2MoneyManagementReceivedCredit.BankTransfer.OriginatingBankAccount {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aba
        case iban
        case sortCode
        case other(String)
    }
}

extension Stripe.V2MoneyManagementReceivedCredit.BankTransfer {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case chaps
        case fedwire
        case fps
        case rtp
        case sepa
        case sepaInstant
        case other(String)
    }
}

extension Stripe.V2MoneyManagementReceivedCredit.BankTransfer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OriginatingBankAccount: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.V2MoneyManagementReceivedCredit.BankTransfer.OriginatingBankAccount.TypeValue
        public var aba: Stripe.V2MoneyManagementReceivedCredit.BankTransfer.OriginatingBankAccount.Aba?
        public var iban: Stripe.V2MoneyManagementReceivedCredit.BankTransfer.OriginatingBankAccount.Iban?
        public var sortCode: Stripe.V2MoneyManagementReceivedCredit.BankTransfer.OriginatingBankAccount.SortCode?

        public init(
            type: Stripe.V2MoneyManagementReceivedCredit.BankTransfer.OriginatingBankAccount.TypeValue,
            aba: Stripe.V2MoneyManagementReceivedCredit.BankTransfer.OriginatingBankAccount.Aba? = nil,
            iban: Stripe.V2MoneyManagementReceivedCredit.BankTransfer.OriginatingBankAccount.Iban? = nil,
            sortCode: Stripe.V2MoneyManagementReceivedCredit.BankTransfer.OriginatingBankAccount.SortCode? = nil
        ) {
            self.type = type
            self.aba = aba
            self.iban = iban
            self.sortCode = sortCode
        }
    }
}

extension Stripe.V2MoneyManagementReceivedCredit.Object {
    public var description: String { rawValue }
}

extension Stripe.V2MoneyManagementReceivedCredit.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "pending": .pending
            case "returned": .returned
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .pending: "pending"
        case .returned: "returned"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementReceivedCredit.StatusDetails.Failed.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "capability_inactive": .capabilityInactive
            case "currency_unsupported_on_financial_address": .currencyUnsupportedOnFinancialAddress
            case "financial_address_inactive": .financialAddressInactive
            case "stripe_rejected": .stripeRejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .capabilityInactive: "capability_inactive"
        case .currencyUnsupportedOnFinancialAddress: "currency_unsupported_on_financial_address"
        case .financialAddressInactive: "financial_address_inactive"
        case .stripeRejected: "stripe_rejected"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementReceivedCredit.StatusDetails.Failed {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case capabilityInactive
        case currencyUnsupportedOnFinancialAddress
        case financialAddressInactive
        case stripeRejected
        case other(String)
    }
}

extension Stripe.V2MoneyManagementReceivedCredit.StatusDetails.Returned.Reason {
    public var description: String { rawValue }
}

extension Stripe.V2MoneyManagementReceivedCredit.StatusDetails.Returned {
    public enum Reason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case originatorInitiatedReversal = "originator_initiated_reversal"
    }
}

extension Stripe.V2MoneyManagementReceivedCredit.StatusDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Failed: Hashable, Sendable, JSON.Coded {
        public var reason: Stripe.V2MoneyManagementReceivedCredit.StatusDetails.Failed.Reason

        public init(reason: Stripe.V2MoneyManagementReceivedCredit.StatusDetails.Failed.Reason) {
            self.reason = reason
        }
    }
}

extension Stripe.V2MoneyManagementReceivedCredit.StatusDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Returned: Hashable, Sendable, JSON.Coded {
        public let reason: Stripe.V2MoneyManagementReceivedCredit.StatusDetails.Returned.Reason

        public init() {
            self.reason = .originatorInitiatedReversal
        }

        private init(reason: Stripe.V2MoneyManagementReceivedCredit.StatusDetails.Returned.Reason) {
            self.reason = reason
        }
    }
}

extension Stripe.V2MoneyManagementReceivedCredit.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balance_transfer": .balanceTransfer
            case "bank_transfer": .bankTransfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balanceTransfer: "balance_transfer"
        case .bankTransfer: "bank_transfer"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementReceivedCredit {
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

extension Stripe.V2MoneyManagementReceivedCredit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmountReceived: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension Stripe.V2MoneyManagementReceivedCredit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceTransfer: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.V2MoneyManagementReceivedCredit.BalanceTransfer.TypeValue
        public var fromAccount: String?
        public var outboundPayment: String?
        public var outboundTransfer: String?
        public var payout: String?
        public var transfer: String?

        public init(
            type: Stripe.V2MoneyManagementReceivedCredit.BalanceTransfer.TypeValue,
            fromAccount: String? = nil,
            outboundPayment: String? = nil,
            outboundTransfer: String? = nil,
            payout: String? = nil,
            transfer: String? = nil
        ) {
            self.type = type
            self.fromAccount = fromAccount
            self.outboundPayment = outboundPayment
            self.outboundTransfer = outboundTransfer
            self.payout = payout
            self.transfer = transfer
        }
    }
}

extension Stripe.V2MoneyManagementReceivedCredit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankTransfer: Hashable, Sendable, JSON.Coded {
        public var financialAddress: String
        public var network: Stripe.V2MoneyManagementReceivedCredit.BankTransfer.Network
        public var originatingBankAccount: Stripe.V2MoneyManagementReceivedCredit.BankTransfer.OriginatingBankAccount
        public var statementDescriptor: String?

        public init(
            financialAddress: String,
            network: Stripe.V2MoneyManagementReceivedCredit.BankTransfer.Network,
            originatingBankAccount: Stripe.V2MoneyManagementReceivedCredit.BankTransfer.OriginatingBankAccount,
            statementDescriptor: String? = nil
        ) {
            self.financialAddress = financialAddress
            self.network = network
            self.originatingBankAccount = originatingBankAccount
            self.statementDescriptor = statementDescriptor
        }
    }
}

extension Stripe.V2MoneyManagementReceivedCredit {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2MoneyManagementReceivedCredit = "v2.money_management.received_credit"
    }
}

extension Stripe.V2MoneyManagementReceivedCredit {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case pending
        case returned
        case succeeded
        case other(String)
    }
}

extension Stripe.V2MoneyManagementReceivedCredit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var failed: Stripe.V2MoneyManagementReceivedCredit.StatusDetails.Failed?
        public var returned: Stripe.V2MoneyManagementReceivedCredit.StatusDetails.Returned?

        public init(failed: Stripe.V2MoneyManagementReceivedCredit.StatusDetails.Failed? = nil, returned: Stripe.V2MoneyManagementReceivedCredit.StatusDetails.Returned? = nil) {
            self.failed = failed
            self.returned = returned
        }
    }
}

extension Stripe.V2MoneyManagementReceivedCredit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusTransitions: Hashable, Sendable, JSON.Coded {
        public var failedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var returnedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var succeededAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            failedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            returnedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            succeededAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.failedAt = failedAt
            self.returnedAt = returnedAt
            self.succeededAt = succeededAt
        }
    }
}

extension Stripe.V2MoneyManagementReceivedCredit {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balanceTransfer
        case bankTransfer
        case other(String)
    }
}
