public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_2

extension StripeContracts1.V2.Commerce.ProductCatalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Imports: Imports.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts1.V2.Commerce.ProductCatalog.Imports.Reply.List
            func create(
                _ headers: StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.CreateHeaders,
                _ request: StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.V2CommerceProductCatalogImport
            func get(id: String) async throws(Stripe.Failure) -> Stripe.V2CommerceProductCatalogImport
        }
    }
}

extension StripeContracts1.V2.Commerce.ProductCatalog.Imports: HTTP.Interface {}

extension StripeContracts1.V2.Commerce.ProductCatalog.Imports.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/commerce/product_catalog/imports"
        HTTP.Query.form(StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.ListQuery.self)
    }
}

extension StripeContracts1.V2.Commerce.ProductCatalog.Imports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/commerce/product_catalog/imports"
        HTTP.Header.record(StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.CreateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.Create.self)
    }
}

extension StripeContracts1.V2.Commerce.ProductCatalog.Imports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/commerce/product_catalog/imports"
        \.id
    }
}

extension StripeContracts1.V2.Commerce.ProductCatalog.Imports {
    public enum Request {}
}

extension StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdGt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdGte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdLt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdLte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var feedType: StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.ListQuery.FeedType?
        public var limit: Int64?
        public var page: String?
        public var status: StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.ListQuery.Status?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdGt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdGte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdLt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdLte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            feedType: StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.ListQuery.FeedType? = nil,
            limit: Int64? = nil,
            page: String? = nil,
            status: StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.ListQuery.Status? = nil
        ) {
            self.created = created
            self.createdGt = createdGt
            self.createdGte = createdGte
            self.createdLt = createdLt
            self.createdLte = createdLte
            self.feedType = feedType
            self.limit = limit
            self.page = page
            self.status = status
        }
    }
}

extension StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var feedType: StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.Create.FeedType
        public var metadata: [String: String]
        public var mode: StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.Create.Mode

        public init(
            feedType: StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.Create.FeedType,
            metadata: [String: String],
            mode: StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.Create.Mode
        ) {
            self.feedType = feedType
            self.metadata = metadata
            self.mode = mode
        }
    }
}

extension StripeContracts1.V2.Commerce.ProductCatalog.Imports {
    public enum Reply {}
}

extension StripeContracts1.V2.Commerce.ProductCatalog.Imports.Reply {
    @Coded(keys: .snake)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.V2CommerceProductCatalogImport]
        public var nextPageUrl: String?
        public var previousPageUrl: String?

        public init(data: [Stripe.V2CommerceProductCatalogImport], nextPageUrl: String? = nil, previousPageUrl: String? = nil) {
            self.data = data
            self.nextPageUrl = nextPageUrl
            self.previousPageUrl = previousPageUrl
        }
    }
}

extension StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.ListQuery.FeedType {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.ListQuery {
    public enum FeedType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inventory
        case pricing
        case product
        case promotion
    }
}

extension StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case awaitingUpload = "awaiting_upload"
        case failed
        case processing
        case succeeded
        case succeededWithErrors = "succeeded_with_errors"
    }
}

extension StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.Create.FeedType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inventory": .inventory
            case "pricing": .pricing
            case "product": .product
            case "promotion": .promotion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inventory: "inventory"
        case .pricing: "pricing"
        case .product: "product"
        case .promotion: "promotion"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.Create.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "replace": .replace
            case "upsert": .upsert
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .replace: "replace"
        case .upsert: "upsert"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.Create {
    public enum FeedType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inventory
        case pricing
        case product
        case promotion
        case other(String)
    }
}

extension StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.Create {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case replace
        case upsert
        case other(String)
    }
}
