public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Balance: Hashable, Sendable, JSON.Coded {
        public var available: [Stripe.BalanceAmountAvailable]
        public var livemode: Bool
        public let object: Stripe.Balance.Object
        public var pending: [Stripe.BalanceAmount]
        public var connectReserved: [Stripe.BalanceAmount]?
        public var instantAvailable: [Stripe.BalanceAmountNet]?
        public var issuing: Stripe.BalanceDetail?
        public var refundAndDisputePrefunding: Stripe.BalanceDetailUngated?

        public init(
            available: [Stripe.BalanceAmountAvailable],
            livemode: Bool,
            pending: [Stripe.BalanceAmount],
            connectReserved: [Stripe.BalanceAmount]? = nil,
            instantAvailable: [Stripe.BalanceAmountNet]? = nil,
            issuing: Stripe.BalanceDetail? = nil,
            refundAndDisputePrefunding: Stripe.BalanceDetailUngated? = nil
        ) {
            self.available = available
            self.livemode = livemode
            self.pending = pending
            self.connectReserved = connectReserved
            self.instantAvailable = instantAvailable
            self.issuing = issuing
            self.refundAndDisputePrefunding = refundAndDisputePrefunding
            self.object = .balance
        }

        private init(
            available: [Stripe.BalanceAmountAvailable],
            livemode: Bool,
            object: Stripe.Balance.Object,
            pending: [Stripe.BalanceAmount],
            connectReserved: [Stripe.BalanceAmount]?,
            instantAvailable: [Stripe.BalanceAmountNet]?,
            issuing: Stripe.BalanceDetail?,
            refundAndDisputePrefunding: Stripe.BalanceDetailUngated?
        ) {
            self.available = available
            self.livemode = livemode
            self.object = object
            self.pending = pending
            self.connectReserved = connectReserved
            self.instantAvailable = instantAvailable
            self.issuing = issuing
            self.refundAndDisputePrefunding = refundAndDisputePrefunding
        }
    }
}

extension Stripe.Balance.Object {
    public var description: String { rawValue }
}

extension Stripe.Balance {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case balance
    }
}
