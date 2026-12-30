public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2CoreAccountToken: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2CoreAccountToken.Object
        public var used: Bool

        public init(created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, id: String, livemode: Bool, used: Bool) {
            self.created = created
            self.expiresAt = expiresAt
            self.id = id
            self.livemode = livemode
            self.used = used
            self.object = .v2CoreAccountToken
        }

        private init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            object: Stripe.V2CoreAccountToken.Object,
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

extension Stripe.V2CoreAccountToken.Object {
    public var description: String { rawValue }
}

extension Stripe.V2CoreAccountToken {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2CoreAccountToken = "v2.core.account_token"
    }
}
