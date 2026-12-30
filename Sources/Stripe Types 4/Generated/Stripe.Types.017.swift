public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2CoreAccountPersonToken: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2CoreAccountPersonToken.Object
        public var used: Bool

        public init(created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, id: String, livemode: Bool, used: Bool) {
            self.created = created
            self.expiresAt = expiresAt
            self.id = id
            self.livemode = livemode
            self.used = used
            self.object = .v2CoreAccountPersonToken
        }

        private init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            object: Stripe.V2CoreAccountPersonToken.Object,
            used: Bool
        ) {
            self.created = created
            self.expiresAt = expiresAt
            self.id = id
            self.livemode = livemode
            self.object = object
            self.used = used
        }
    }
}

extension Stripe.V2CoreAccountPersonToken.Object {
    public var description: String { rawValue }
}

extension Stripe.V2CoreAccountPersonToken {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2CoreAccountPersonToken = "v2.core.account_person_token"
    }
}
