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
public import Stripe_Types_6

extension StripeContracts4.Identity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VerificationSessions: VerificationSessions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts4.Identity.VerificationSessions.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts4.Identity.VerificationSessions.Reply.List
            func create(
                _ headers: StripeContracts4.Identity.VerificationSessions.Request.CreateHeaders,
                _ request: StripeContracts4.Identity.VerificationSessions.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.IdentityVerificationSession
            func get(session: String, _ query: StripeContracts4.Identity.VerificationSessions.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.IdentityVerificationSession
            func update(
                session: String,
                _ headers: StripeContracts4.Identity.VerificationSessions.Request.UpdateHeaders,
                _ request: StripeContracts4.Identity.VerificationSessions.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.IdentityVerificationSession
            func cancel(
                session: String,
                _ headers: StripeContracts4.Identity.VerificationSessions.Request.CancelHeaders,
                _ request: StripeContracts4.Identity.VerificationSessions.Request.Cancel
            ) async throws(Stripe.Failure) -> Stripe.IdentityVerificationSession
            func redact(
                session: String,
                _ headers: StripeContracts4.Identity.VerificationSessions.Request.RedactHeaders,
                _ request: StripeContracts4.Identity.VerificationSessions.Request.Redact
            ) async throws(Stripe.Failure) -> Stripe.IdentityVerificationSession
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions: HTTP.Interface {}

extension StripeContracts4.Identity.VerificationSessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/identity/verification_sessions"
        HTTP.Query.form(StripeContracts4.Identity.VerificationSessions.Request.ListQuery.self)
    }
}

extension StripeContracts4.Identity.VerificationSessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/identity/verification_sessions"
        HTTP.Header.record(StripeContracts4.Identity.VerificationSessions.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts4.Identity.VerificationSessions.Request.Create.self)
    }
}

extension StripeContracts4.Identity.VerificationSessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/identity/verification_sessions"
        \.session
        HTTP.Query.form(StripeContracts4.Identity.VerificationSessions.Request.GetQuery.self)
    }
}

extension StripeContracts4.Identity.VerificationSessions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/identity/verification_sessions"
        \.session
        HTTP.Header.record(StripeContracts4.Identity.VerificationSessions.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts4.Identity.VerificationSessions.Request.Update.self)
    }
}

extension StripeContracts4.Identity.VerificationSessions.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/identity/verification_sessions"
        \.session
        "cancel"
        HTTP.Header.record(StripeContracts4.Identity.VerificationSessions.Request.CancelHeaders.self)
        HTTP.Body.form(StripeContracts4.Identity.VerificationSessions.Request.Cancel.self)
    }
}

extension StripeContracts4.Identity.VerificationSessions.Redact: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/identity/verification_sessions"
        \.session
        "redact"
        HTTP.Header.record(StripeContracts4.Identity.VerificationSessions.Request.RedactHeaders.self)
        HTTP.Body.form(StripeContracts4.Identity.VerificationSessions.Request.Redact.self)
    }
}

extension StripeContracts4.Identity.VerificationSessions {
    public enum Request {}
}

extension StripeContracts4.Identity.VerificationSessions.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var clientReferenceId: String?
        public var created: StripeContracts4.Identity.VerificationSessions.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var relatedCustomer: String?
        public var relatedCustomerAccount: String?
        public var startingAfter: String?
        public var status: StripeContracts4.Identity.VerificationSessions.Request.ListQuery.Status?

        public init(
            clientReferenceId: String? = nil,
            created: StripeContracts4.Identity.VerificationSessions.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            relatedCustomer: String? = nil,
            relatedCustomerAccount: String? = nil,
            startingAfter: String? = nil,
            status: StripeContracts4.Identity.VerificationSessions.Request.ListQuery.Status? = nil
        ) {
            self.clientReferenceId = clientReferenceId
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.relatedCustomer = relatedCustomer
            self.relatedCustomerAccount = relatedCustomerAccount
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var clientReferenceId: String?
        public var expand: [String]?
        public var metadata: [String: String]?
        public var options: StripeContracts4.Identity.VerificationSessions.Request.Create.Options?
        public var providedDetails: StripeContracts4.Identity.VerificationSessions.Request.Create.ProvidedDetails?
        public var relatedCustomer: String?
        public var relatedCustomerAccount: String?
        public var relatedPerson: StripeContracts4.Identity.VerificationSessions.Request.Create.RelatedPerson?
        public var returnUrl: String?
        public var type: StripeContracts4.Identity.VerificationSessions.Request.Create.TypeValue?
        public var verificationFlow: String?

        public init(
            clientReferenceId: String? = nil,
            expand: [String]? = nil,
            metadata: [String: String]? = nil,
            options: StripeContracts4.Identity.VerificationSessions.Request.Create.Options? = nil,
            providedDetails: StripeContracts4.Identity.VerificationSessions.Request.Create.ProvidedDetails? = nil,
            relatedCustomer: String? = nil,
            relatedCustomerAccount: String? = nil,
            relatedPerson: StripeContracts4.Identity.VerificationSessions.Request.Create.RelatedPerson? = nil,
            returnUrl: String? = nil,
            type: StripeContracts4.Identity.VerificationSessions.Request.Create.TypeValue? = nil,
            verificationFlow: String? = nil
        ) {
            self.clientReferenceId = clientReferenceId
            self.expand = expand
            self.metadata = metadata
            self.options = options
            self.providedDetails = providedDetails
            self.relatedCustomer = relatedCustomer
            self.relatedCustomerAccount = relatedCustomerAccount
            self.relatedPerson = relatedPerson
            self.returnUrl = returnUrl
            self.type = type
            self.verificationFlow = verificationFlow
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var metadata: [String: String]?
        public var options: StripeContracts4.Identity.VerificationSessions.Request.Update.Options?
        public var providedDetails: StripeContracts4.Identity.VerificationSessions.Request.Update.ProvidedDetails?
        public var type: StripeContracts4.Identity.VerificationSessions.Request.Update.TypeValue?

        public init(
            expand: [String]? = nil,
            metadata: [String: String]? = nil,
            options: StripeContracts4.Identity.VerificationSessions.Request.Update.Options? = nil,
            providedDetails: StripeContracts4.Identity.VerificationSessions.Request.Update.ProvidedDetails? = nil,
            type: StripeContracts4.Identity.VerificationSessions.Request.Update.TypeValue? = nil
        ) {
            self.expand = expand
            self.metadata = metadata
            self.options = options
            self.providedDetails = providedDetails
            self.type = type
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request {
    @Form(keys: .snake)
    public struct Cancel: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request {
    public struct RedactHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request {
    @Form(keys: .snake)
    public struct Redact: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions {
    public enum Reply {}
}

extension StripeContracts4.Identity.VerificationSessions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.IdentityVerificationSession]
        public var hasMore: Bool
        public let object: StripeContracts4.Identity.VerificationSessions.Reply.List.Object
        public var url: String

        public init(data: [Stripe.IdentityVerificationSession], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.IdentityVerificationSession], hasMore: Bool, object: StripeContracts4.Identity.VerificationSessions.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts4.Identity.VerificationSessions.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts4.Identity.VerificationSessions.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request.ListQuery.Created {
    @Form(keys: .snake)
    public struct RangeQuerySpecs: Hashable, Sendable, Form.Coded {
        public var gt: Int64?
        public var gte: Int64?
        public var lt: Int64?
        public var lte: Int64?

        public init(gt: Int64? = nil, gte: Int64? = nil, lt: Int64? = nil, lte: Int64? = nil) {
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts4.Identity.VerificationSessions.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts4.Identity.VerificationSessions.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case canceled
        case processing
        case requiresInput = "requires_input"
        case verified
    }
}

extension StripeContracts4.Identity.VerificationSessions.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts4.Identity.VerificationSessions.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Identity.VerificationSessions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request.Create.Options.Document.AllowedTypes {
    public var description: String { rawValue }
}

extension StripeContracts4.Identity.VerificationSessions.Request.Create.Options.Document {
    public enum AllowedTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case drivingLicense = "driving_license"
        case idCard = "id_card"
        case passport
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request.Create.Options {
    @Form(keys: .snake)
    public struct Document: Hashable, Sendable, Form.Coded {
        public var allowedTypes: [StripeContracts4.Identity.VerificationSessions.Request.Create.Options.Document.AllowedTypes]?
        public var requireIdNumber: Bool?
        public var requireLiveCapture: Bool?
        public var requireMatchingSelfie: Bool?

        public init(
            allowedTypes: [StripeContracts4.Identity.VerificationSessions.Request.Create.Options.Document.AllowedTypes]? = nil,
            requireIdNumber: Bool? = nil,
            requireLiveCapture: Bool? = nil,
            requireMatchingSelfie: Bool? = nil
        ) {
            self.allowedTypes = allowedTypes
            self.requireIdNumber = requireIdNumber
            self.requireLiveCapture = requireLiveCapture
            self.requireMatchingSelfie = requireMatchingSelfie
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Identity.VerificationSessions.Request.Create {
    @Form(keys: .snake)
    public struct Options: Hashable, Sendable, Form.Coded {
        public var document: Stripe.Change<StripeContracts4.Identity.VerificationSessions.Request.Create.Options.Document>?

        public init(document: Stripe.Change<StripeContracts4.Identity.VerificationSessions.Request.Create.Options.Document>? = nil) {
            self.document = document
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request.Create {
    @Form(keys: .snake)
    public struct ProvidedDetails: Hashable, Sendable, Form.Coded {
        public var email: String?
        public var phone: String?

        public init(email: String? = nil, phone: String? = nil) {
            self.email = email
            self.phone = phone
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request.Create {
    @Form(keys: .snake)
    public struct RelatedPerson: Hashable, Sendable, Form.Coded {
        public var account: String
        public var person: String

        public init(account: String, person: String) {
            self.account = account
            self.person = person
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case document
        case idNumber = "id_number"
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Identity.VerificationSessions.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request.Update.Options.Document.AllowedTypes {
    public var description: String { rawValue }
}

extension StripeContracts4.Identity.VerificationSessions.Request.Update.Options.Document {
    public enum AllowedTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case drivingLicense = "driving_license"
        case idCard = "id_card"
        case passport
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request.Update.Options {
    @Form(keys: .snake)
    public struct Document: Hashable, Sendable, Form.Coded {
        public var allowedTypes: [StripeContracts4.Identity.VerificationSessions.Request.Update.Options.Document.AllowedTypes]?
        public var requireIdNumber: Bool?
        public var requireLiveCapture: Bool?
        public var requireMatchingSelfie: Bool?

        public init(
            allowedTypes: [StripeContracts4.Identity.VerificationSessions.Request.Update.Options.Document.AllowedTypes]? = nil,
            requireIdNumber: Bool? = nil,
            requireLiveCapture: Bool? = nil,
            requireMatchingSelfie: Bool? = nil
        ) {
            self.allowedTypes = allowedTypes
            self.requireIdNumber = requireIdNumber
            self.requireLiveCapture = requireLiveCapture
            self.requireMatchingSelfie = requireMatchingSelfie
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request.Update.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Identity.VerificationSessions.Request.Update {
    @Form(keys: .snake)
    public struct Options: Hashable, Sendable, Form.Coded {
        public var document: Stripe.Change<StripeContracts4.Identity.VerificationSessions.Request.Update.Options.Document>?

        public init(document: Stripe.Change<StripeContracts4.Identity.VerificationSessions.Request.Update.Options.Document>? = nil) {
            self.document = document
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request.Update {
    @Form(keys: .snake)
    public struct ProvidedDetails: Hashable, Sendable, Form.Coded {
        public var email: String?
        public var phone: String?

        public init(email: String? = nil, phone: String? = nil) {
            self.email = email
            self.phone = phone
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request.Update {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case document
        case idNumber = "id_number"
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request.CancelHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Identity.VerificationSessions.Request.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Identity.VerificationSessions.Request.RedactHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Identity.VerificationSessions.Request.RedactHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
