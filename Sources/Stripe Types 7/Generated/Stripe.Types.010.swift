public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingCreditBalanceTransaction: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var creditGrant: Stripe.Expandable<Stripe.BillingCreditGrant>
        public var effectiveAt: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.BillingCreditBalanceTransaction.Object
        public var credit: Stripe.BillingCreditGrantsResourceBalanceCredit?
        public var debit: Stripe.BillingCreditGrantsResourceBalanceDebit?
        public var testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>?
        public var type: Stripe.BillingCreditBalanceTransaction.TypeValue?

        public init(
            created: Int64,
            creditGrant: Stripe.Expandable<Stripe.BillingCreditGrant>,
            effectiveAt: Int64,
            id: String,
            livemode: Bool,
            credit: Stripe.BillingCreditGrantsResourceBalanceCredit? = nil,
            debit: Stripe.BillingCreditGrantsResourceBalanceDebit? = nil,
            testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>? = nil,
            type: Stripe.BillingCreditBalanceTransaction.TypeValue? = nil
        ) {
            self.created = created
            self.creditGrant = creditGrant
            self.effectiveAt = effectiveAt
            self.id = id
            self.livemode = livemode
            self.credit = credit
            self.debit = debit
            self.testClock = testClock
            self.type = type
            self.object = .billingCreditBalanceTransaction
        }

        private init(
            created: Int64,
            creditGrant: Stripe.Expandable<Stripe.BillingCreditGrant>,
            effectiveAt: Int64,
            id: String,
            livemode: Bool,
            object: Stripe.BillingCreditBalanceTransaction.Object,
            credit: Stripe.BillingCreditGrantsResourceBalanceCredit?,
            debit: Stripe.BillingCreditGrantsResourceBalanceDebit?,
            testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>?,
            type: Stripe.BillingCreditBalanceTransaction.TypeValue?
        ) {
            self.created = created
            self.creditGrant = creditGrant
            self.effectiveAt = effectiveAt
            self.id = id
            self.livemode = livemode
            self.object = object
            self.credit = credit
            self.debit = debit
            self.testClock = testClock
            self.type = type
        }
    }
}

extension Stripe.BillingCreditBalanceTransaction.Object {
    public var description: String { rawValue }
}

extension Stripe.BillingCreditBalanceTransaction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credit": .credit
            case "debit": .debit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "credit"
        case .debit: "debit"
        case .other(let value): value
        }
    }
}

extension Stripe.BillingCreditBalanceTransaction {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case billingCreditBalanceTransaction = "billing.credit_balance_transaction"
    }
}

extension Stripe.BillingCreditBalanceTransaction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case other(String)
    }
}
