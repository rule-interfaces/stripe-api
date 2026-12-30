public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2BillingMeterEventSession: Hashable, Sendable, JSON.Coded {
        public var authenticationToken: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2BillingMeterEventSession.Object

        public init(authenticationToken: String, created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, id: String, livemode: Bool) {
            self.authenticationToken = authenticationToken
            self.created = created
            self.expiresAt = expiresAt
            self.id = id
            self.livemode = livemode
            self.object = .v2BillingMeterEventSession
        }

        private init(
            authenticationToken: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            object: Stripe.V2BillingMeterEventSession.Object
        ) {
            self.authenticationToken = authenticationToken
            self.created = created
            self.expiresAt = expiresAt
            self.id = id
            self.livemode = livemode
            self.object = object
        }
    }
}

extension Stripe.V2BillingMeterEventSession.Object {
    public var description: String { rawValue }
}

extension Stripe.V2BillingMeterEventSession {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2BillingMeterEventSession = "v2.billing.meter_event_session"
    }
}
