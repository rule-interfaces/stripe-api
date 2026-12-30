import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_5

extension StripeContracts5.Issuing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PersonalizationDesigns: PersonalizationDesigns.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts5.Issuing.PersonalizationDesigns.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts5.Issuing.PersonalizationDesigns.Reply.List
            func create(
                _ headers: StripeContracts5.Issuing.PersonalizationDesigns.Request.CreateHeaders,
                _ request: StripeContracts5.Issuing.PersonalizationDesigns.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.IssuingPersonalizationDesign
            func get(personalizationDesign: String, _ query: StripeContracts5.Issuing.PersonalizationDesigns.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.IssuingPersonalizationDesign
            func update(
                personalizationDesign: String,
                _ headers: StripeContracts5.Issuing.PersonalizationDesigns.Request.UpdateHeaders,
                _ request: StripeContracts5.Issuing.PersonalizationDesigns.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.IssuingPersonalizationDesign
        }
    }
}

extension StripeContracts5.Issuing.PersonalizationDesigns: HTTP.Interface {}

extension StripeContracts5.Issuing.PersonalizationDesigns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/issuing/personalization_designs"
        HTTP.Query.form(StripeContracts5.Issuing.PersonalizationDesigns.Request.ListQuery.self)
    }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/issuing/personalization_designs"
        HTTP.Header.record(StripeContracts5.Issuing.PersonalizationDesigns.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts5.Issuing.PersonalizationDesigns.Request.Create.self)
    }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/issuing/personalization_designs"
        \.personalizationDesign
        HTTP.Query.form(StripeContracts5.Issuing.PersonalizationDesigns.Request.GetQuery.self)
    }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/issuing/personalization_designs"
        \.personalizationDesign
        HTTP.Header.record(StripeContracts5.Issuing.PersonalizationDesigns.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts5.Issuing.PersonalizationDesigns.Request.Update.self)
    }
}

extension StripeContracts5.Issuing.PersonalizationDesigns {
    public enum Request {}
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var lookupKeys: [String]?
        public var preferences: StripeContracts5.Issuing.PersonalizationDesigns.Request.ListQuery.Preferences?
        public var startingAfter: String?
        public var status: StripeContracts5.Issuing.PersonalizationDesigns.Request.ListQuery.Status?

        public init(
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            lookupKeys: [String]? = nil,
            preferences: StripeContracts5.Issuing.PersonalizationDesigns.Request.ListQuery.Preferences? = nil,
            startingAfter: String? = nil,
            status: StripeContracts5.Issuing.PersonalizationDesigns.Request.ListQuery.Status? = nil
        ) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.lookupKeys = lookupKeys
            self.preferences = preferences
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var physicalBundle: String
        public var cardLogo: String?
        public var carrierText: StripeContracts5.Issuing.PersonalizationDesigns.Request.Create.CarrierText?
        public var expand: [String]?
        public var lookupKey: String?
        public var metadata: [String: String]?
        public var name: String?
        public var preferences: StripeContracts5.Issuing.PersonalizationDesigns.Request.Create.Preferences?
        public var transferLookupKey: Bool?

        public init(
            physicalBundle: String,
            cardLogo: String? = nil,
            carrierText: StripeContracts5.Issuing.PersonalizationDesigns.Request.Create.CarrierText? = nil,
            expand: [String]? = nil,
            lookupKey: String? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            preferences: StripeContracts5.Issuing.PersonalizationDesigns.Request.Create.Preferences? = nil,
            transferLookupKey: Bool? = nil
        ) {
            self.physicalBundle = physicalBundle
            self.cardLogo = cardLogo
            self.carrierText = carrierText
            self.expand = expand
            self.lookupKey = lookupKey
            self.metadata = metadata
            self.name = name
            self.preferences = preferences
            self.transferLookupKey = transferLookupKey
        }
    }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var cardLogo: Stripe.Change<String>?
        public var carrierText: Stripe.Change<StripeContracts5.Issuing.PersonalizationDesigns.Request.Update.CarrierText>?
        public var expand: [String]?
        public var lookupKey: Stripe.Change<String>?
        public var metadata: [String: String]?
        public var name: Stripe.Change<String>?
        public var physicalBundle: String?
        public var preferences: StripeContracts5.Issuing.PersonalizationDesigns.Request.Update.Preferences?
        public var transferLookupKey: Bool?

        public init(
            cardLogo: Stripe.Change<String>? = nil,
            carrierText: Stripe.Change<StripeContracts5.Issuing.PersonalizationDesigns.Request.Update.CarrierText>? = nil,
            expand: [String]? = nil,
            lookupKey: Stripe.Change<String>? = nil,
            metadata: [String: String]? = nil,
            name: Stripe.Change<String>? = nil,
            physicalBundle: String? = nil,
            preferences: StripeContracts5.Issuing.PersonalizationDesigns.Request.Update.Preferences? = nil,
            transferLookupKey: Bool? = nil
        ) {
            self.cardLogo = cardLogo
            self.carrierText = carrierText
            self.expand = expand
            self.lookupKey = lookupKey
            self.metadata = metadata
            self.name = name
            self.physicalBundle = physicalBundle
            self.preferences = preferences
            self.transferLookupKey = transferLookupKey
        }
    }
}

extension StripeContracts5.Issuing.PersonalizationDesigns {
    public enum Reply {}
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.IssuingPersonalizationDesign]
        public var hasMore: Bool
        public let object: StripeContracts5.Issuing.PersonalizationDesigns.Reply.List.Object
        public var url: String

        public init(data: [Stripe.IssuingPersonalizationDesign], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.IssuingPersonalizationDesign], hasMore: Bool, object: StripeContracts5.Issuing.PersonalizationDesigns.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Request.ListQuery {
    @Form(keys: .snake)
    public struct Preferences: Hashable, Sendable, Form.Coded {
        public var isDefault: Bool?
        public var isPlatformDefault: Bool?

        public init(isDefault: Bool? = nil, isPlatformDefault: Bool? = nil) {
            self.isDefault = isDefault
            self.isPlatformDefault = isPlatformDefault
        }
    }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case inactive
        case rejected
        case review
    }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Request.Create {
    @Form(keys: .snake)
    public struct CarrierText: Hashable, Sendable, Form.Coded {
        public var footerBody: Stripe.Change<String>?
        public var footerTitle: Stripe.Change<String>?
        public var headerBody: Stripe.Change<String>?
        public var headerTitle: Stripe.Change<String>?

        public init(footerBody: Stripe.Change<String>? = nil, footerTitle: Stripe.Change<String>? = nil, headerBody: Stripe.Change<String>? = nil, headerTitle: Stripe.Change<String>? = nil) {
            self.footerBody = footerBody
            self.footerTitle = footerTitle
            self.headerBody = headerBody
            self.headerTitle = headerTitle
        }
    }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Request.Create {
    @Form(keys: .snake)
    public struct Preferences: Hashable, Sendable, Form.Coded {
        public var isDefault: Bool

        public init(isDefault: Bool) {
            self.isDefault = isDefault
        }
    }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Request.Update {
    @Form(keys: .snake)
    public struct CarrierText: Hashable, Sendable, Form.Coded {
        public var footerBody: Stripe.Change<String>?
        public var footerTitle: Stripe.Change<String>?
        public var headerBody: Stripe.Change<String>?
        public var headerTitle: Stripe.Change<String>?

        public init(footerBody: Stripe.Change<String>? = nil, footerTitle: Stripe.Change<String>? = nil, headerBody: Stripe.Change<String>? = nil, headerTitle: Stripe.Change<String>? = nil) {
            self.footerBody = footerBody
            self.footerTitle = footerTitle
            self.headerBody = headerBody
            self.headerTitle = headerTitle
        }
    }
}

extension StripeContracts5.Issuing.PersonalizationDesigns.Request.Update {
    @Form(keys: .snake)
    public struct Preferences: Hashable, Sendable, Form.Coded {
        public var isDefault: Bool

        public init(isDefault: Bool) {
            self.isDefault = isDefault
        }
    }
}
