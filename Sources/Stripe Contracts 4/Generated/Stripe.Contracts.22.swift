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
public import Stripe_Types_1

extension StripeContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InvoiceRenderingTemplates: InvoiceRenderingTemplates.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts4.InvoiceRenderingTemplates.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts4.InvoiceRenderingTemplates.Reply.List
            func get(template: String, _ query: StripeContracts4.InvoiceRenderingTemplates.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.InvoiceRenderingTemplate
            func archive(
                template: String,
                _ headers: StripeContracts4.InvoiceRenderingTemplates.Request.ArchiveHeaders,
                _ request: StripeContracts4.InvoiceRenderingTemplates.Request.Archive
            ) async throws(Stripe.Failure) -> Stripe.InvoiceRenderingTemplate
            func unarchive(
                template: String,
                _ headers: StripeContracts4.InvoiceRenderingTemplates.Request.UnarchiveHeaders,
                _ request: StripeContracts4.InvoiceRenderingTemplates.Request.Unarchive
            ) async throws(Stripe.Failure) -> Stripe.InvoiceRenderingTemplate
        }
    }
}

extension StripeContracts4.InvoiceRenderingTemplates: HTTP.Interface {}

extension StripeContracts4.InvoiceRenderingTemplates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/invoice_rendering_templates"
        HTTP.Query.form(StripeContracts4.InvoiceRenderingTemplates.Request.ListQuery.self)
    }
}

extension StripeContracts4.InvoiceRenderingTemplates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/invoice_rendering_templates"
        \.template
        HTTP.Query.form(StripeContracts4.InvoiceRenderingTemplates.Request.GetQuery.self)
    }
}

extension StripeContracts4.InvoiceRenderingTemplates.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/invoice_rendering_templates"
        \.template
        "archive"
        HTTP.Header.record(StripeContracts4.InvoiceRenderingTemplates.Request.ArchiveHeaders.self)
        HTTP.Body.form(StripeContracts4.InvoiceRenderingTemplates.Request.Archive.self)
    }
}

extension StripeContracts4.InvoiceRenderingTemplates.Unarchive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/invoice_rendering_templates"
        \.template
        "unarchive"
        HTTP.Header.record(StripeContracts4.InvoiceRenderingTemplates.Request.UnarchiveHeaders.self)
        HTTP.Body.form(StripeContracts4.InvoiceRenderingTemplates.Request.Unarchive.self)
    }
}

extension StripeContracts4.InvoiceRenderingTemplates {
    public enum Request {}
}

extension StripeContracts4.InvoiceRenderingTemplates.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var status: StripeContracts4.InvoiceRenderingTemplates.Request.ListQuery.Status?

        public init(
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            status: StripeContracts4.InvoiceRenderingTemplates.Request.ListQuery.Status? = nil
        ) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts4.InvoiceRenderingTemplates.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var version: Int64?

        public init(expand: [String]? = nil, version: Int64? = nil) {
            self.expand = expand
            self.version = version
        }
    }
}

extension StripeContracts4.InvoiceRenderingTemplates.Request {
    public struct ArchiveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.InvoiceRenderingTemplates.Request {
    @Form(keys: .snake)
    public struct Archive: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.InvoiceRenderingTemplates.Request {
    public struct UnarchiveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.InvoiceRenderingTemplates.Request {
    @Form(keys: .snake)
    public struct Unarchive: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.InvoiceRenderingTemplates {
    public enum Reply {}
}

extension StripeContracts4.InvoiceRenderingTemplates.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.InvoiceRenderingTemplate]
        public var hasMore: Bool
        public let object: StripeContracts4.InvoiceRenderingTemplates.Reply.List.Object
        public var url: String

        public init(data: [Stripe.InvoiceRenderingTemplate], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.InvoiceRenderingTemplate], hasMore: Bool, object: StripeContracts4.InvoiceRenderingTemplates.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts4.InvoiceRenderingTemplates.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts4.InvoiceRenderingTemplates.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}

extension StripeContracts4.InvoiceRenderingTemplates.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts4.InvoiceRenderingTemplates.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts4.InvoiceRenderingTemplates.Request.ArchiveHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.InvoiceRenderingTemplates.Request.ArchiveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.InvoiceRenderingTemplates.Request.UnarchiveHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.InvoiceRenderingTemplates.Request.UnarchiveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
