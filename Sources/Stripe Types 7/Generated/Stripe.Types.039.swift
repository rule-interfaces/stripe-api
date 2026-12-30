public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarEarlyFraudWarning: Hashable, Sendable, JSON.Coded {
        public var actionable: Bool
        public var charge: Stripe.Expandable<Stripe.Charge>
        public var created: Int64
        public var fraudType: String
        public var id: String
        public var livemode: Bool
        public let object: Stripe.RadarEarlyFraudWarning.Object
        public var paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>?

        public init(
            actionable: Bool,
            charge: Stripe.Expandable<Stripe.Charge>,
            created: Int64,
            fraudType: String,
            id: String,
            livemode: Bool,
            paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>? = nil
        ) {
            self.actionable = actionable
            self.charge = charge
            self.created = created
            self.fraudType = fraudType
            self.id = id
            self.livemode = livemode
            self.paymentIntent = paymentIntent
            self.object = .radarEarlyFraudWarning
        }

        private init(
            actionable: Bool,
            charge: Stripe.Expandable<Stripe.Charge>,
            created: Int64,
            fraudType: String,
            id: String,
            livemode: Bool,
            object: Stripe.RadarEarlyFraudWarning.Object,
            paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>?
        ) {
            self.actionable = actionable
            self.charge = charge
            self.created = created
            self.fraudType = fraudType
            self.id = id
            self.livemode = livemode
            self.object = object
            self.paymentIntent = paymentIntent
        }
    }
}

extension Stripe.RadarEarlyFraudWarning.Object {
    public var description: String { rawValue }
}

extension Stripe.RadarEarlyFraudWarning {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case radarEarlyFraudWarning = "radar.early_fraud_warning"
    }
}
