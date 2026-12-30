public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2CoreEvent: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2CoreEvent.Object
        public var type: String
        public var changes: JSON?
        public var context: String?
        public var data: JSON?
        public var reason: Stripe.V2CoreEvent.Reason?
        public var relatedObject: Stripe.V2CoreEvent.RelatedObject?
        public var snapshotEvent: String?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            type: String,
            changes: JSON? = nil,
            context: String? = nil,
            data: JSON? = nil,
            reason: Stripe.V2CoreEvent.Reason? = nil,
            relatedObject: Stripe.V2CoreEvent.RelatedObject? = nil,
            snapshotEvent: String? = nil
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.type = type
            self.changes = changes
            self.context = context
            self.data = data
            self.reason = reason
            self.relatedObject = relatedObject
            self.snapshotEvent = snapshotEvent
            self.object = .v2CoreEvent
        }

        private init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            object: Stripe.V2CoreEvent.Object,
            type: String,
            changes: JSON?,
            context: String?,
            data: JSON?,
            reason: Stripe.V2CoreEvent.Reason?,
            relatedObject: Stripe.V2CoreEvent.RelatedObject?,
            snapshotEvent: String?
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.type = type
            self.changes = changes
            self.context = context
            self.data = data
            self.reason = reason
            self.relatedObject = relatedObject
            self.snapshotEvent = snapshotEvent
        }
    }
}

extension Stripe.V2CoreEvent.Object {
    public var description: String { rawValue }
}

extension Stripe.V2CoreEvent.Reason.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2CoreEvent.Reason {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Request: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var idempotencyKey: String

        public init(id: String, idempotencyKey: String) {
            self.id = id
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension Stripe.V2CoreEvent.Reason {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case request
    }
}

extension Stripe.V2CoreEvent {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2CoreEvent = "v2.core.event"
    }
}

extension Stripe.V2CoreEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reason: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.V2CoreEvent.Reason.TypeValue
        public var request: Stripe.V2CoreEvent.Reason.Request?

        public init(request: Stripe.V2CoreEvent.Reason.Request? = nil) {
            self.request = request
            self.type = .request
        }

        private init(type: Stripe.V2CoreEvent.Reason.TypeValue, request: Stripe.V2CoreEvent.Reason.Request?) {
            self.type = type
            self.request = request
        }
    }
}

extension Stripe.V2CoreEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedObject: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var url: String
        public var id: String?

        public init(type: String, url: String, id: String? = nil) {
            self.type = type
            self.url = url
            self.id = id
        }
    }
}
