public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceMandateNotification: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.SourceMandateNotification.Object
        public var reason: String
        public var source: Stripe.Indirect<Stripe.Source>
        public var status: String
        public var type: String
        public var acssDebit: Stripe.SourceMandateNotificationAcssDebitData?
        public var amount: Int64?
        public var bacsDebit: Stripe.SourceMandateNotificationBacsDebitData?
        public var sepaDebit: Stripe.SourceMandateNotificationSepaDebitData?

        public init(
            created: Int64,
            id: String,
            livemode: Bool,
            reason: String,
            source: Stripe.Indirect<Stripe.Source>,
            status: String,
            type: String,
            acssDebit: Stripe.SourceMandateNotificationAcssDebitData? = nil,
            amount: Int64? = nil,
            bacsDebit: Stripe.SourceMandateNotificationBacsDebitData? = nil,
            sepaDebit: Stripe.SourceMandateNotificationSepaDebitData? = nil
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.reason = reason
            self.source = source
            self.status = status
            self.type = type
            self.acssDebit = acssDebit
            self.amount = amount
            self.bacsDebit = bacsDebit
            self.sepaDebit = sepaDebit
            self.object = .sourceMandateNotification
        }

        private init(
            created: Int64,
            id: String,
            livemode: Bool,
            object: Stripe.SourceMandateNotification.Object,
            reason: String,
            source: Stripe.Indirect<Stripe.Source>,
            status: String,
            type: String,
            acssDebit: Stripe.SourceMandateNotificationAcssDebitData?,
            amount: Int64?,
            bacsDebit: Stripe.SourceMandateNotificationBacsDebitData?,
            sepaDebit: Stripe.SourceMandateNotificationSepaDebitData?
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.reason = reason
            self.source = source
            self.status = status
            self.type = type
            self.acssDebit = acssDebit
            self.amount = amount
            self.bacsDebit = bacsDebit
            self.sepaDebit = sepaDebit
        }
    }
}

extension Stripe.SourceMandateNotification.Object {
    public var description: String { rawValue }
}

extension Stripe.SourceMandateNotification {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sourceMandateNotification = "source_mandate_notification"
    }
}
