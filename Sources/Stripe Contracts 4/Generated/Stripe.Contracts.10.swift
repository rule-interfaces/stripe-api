import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_1

extension StripeContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts4.Files.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts4.Files.Reply.List
            func create(_ headers: StripeContracts4.Files.Request.CreateHeaders, _ request: StripeContracts4.Files.Request.Create) async throws(Stripe.Failure) -> Stripe.File
            func get(file: String, _ query: StripeContracts4.Files.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.File
        }
    }
}

extension StripeContracts4.Files: HTTP.Interface {}

extension StripeContracts4.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/files"
        HTTP.Query.form(StripeContracts4.Files.Request.ListQuery.self)
    }
}

extension StripeContracts4.Files.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/files"
        HTTP.Header.record(StripeContracts4.Files.Request.CreateHeaders.self)
        HTTP.Body.multipart(StripeContracts4.Files.Request.Create.self)
        HTTP.Target.Origin("https://files.stripe.com")
    }
}

extension StripeContracts4.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/files"
        \.file
        HTTP.Query.form(StripeContracts4.Files.Request.GetQuery.self)
    }
}

extension StripeContracts4.Files {
    public enum Request {}
}

extension StripeContracts4.Files.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts4.Files.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var purpose: StripeContracts4.Files.Request.ListQuery.Purpose?
        public var startingAfter: String?

        public init(
            created: StripeContracts4.Files.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            purpose: StripeContracts4.Files.Request.ListQuery.Purpose? = nil,
            startingAfter: String? = nil
        ) {
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.purpose = purpose
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts4.Files.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Files.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var purpose: StripeContracts4.Files.Request.Create.Values.Purpose
        public var expand: [String]?
        public var fileLinkData: StripeContracts4.Files.Request.Create.Values.FileLinkData?

        public init(
            file: HTTP.Body.Multipart.File,
            purpose: StripeContracts4.Files.Request.Create.Values.Purpose,
            expand: [String]? = nil,
            fileLinkData: StripeContracts4.Files.Request.Create.Values.FileLinkData? = nil
        ) {
            self.file = file
            self.purpose = purpose
            self.expand = expand
            self.fileLinkData = fileLinkData
        }
    }
}

extension StripeContracts4.Files.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.Files {
    public enum Reply {}
}

extension StripeContracts4.Files.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.File]
        public var hasMore: Bool
        public let object: StripeContracts4.Files.Reply.List.Object
        public var url: String

        public init(data: [Stripe.File], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.File], hasMore: Bool, object: StripeContracts4.Files.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts4.Files.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts4.Files.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts4.Files.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts4.Files.Request.ListQuery.Created {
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

extension StripeContracts4.Files.Request.ListQuery.Purpose {
    public var description: String { rawValue }
}

extension StripeContracts4.Files.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts4.Files.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts4.Files.Request.ListQuery {
    public enum Purpose: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accountRequirement = "account_requirement"
        case additionalVerification = "additional_verification"
        case businessIcon = "business_icon"
        case businessLogo = "business_logo"
        case customerSignature = "customer_signature"
        case disputeEvidence = "dispute_evidence"
        case documentProviderIdentityDocument = "document_provider_identity_document"
        case financeReportRun = "finance_report_run"
        case financialAccountStatement = "financial_account_statement"
        case identityDocument = "identity_document"
        case identityDocumentDownloadable = "identity_document_downloadable"
        case issuingRegulatoryReporting = "issuing_regulatory_reporting"
        case pciDocument = "pci_document"
        case platformTermsOfService = "platform_terms_of_service"
        case selfie
        case sigmaScheduledQuery = "sigma_scheduled_query"
        case taxDocumentUserUpload = "tax_document_user_upload"
        case terminalAndroidApk = "terminal_android_apk"
        case terminalReaderSplashscreen = "terminal_reader_splashscreen"
        case terminalWifiCertificate = "terminal_wifi_certificate"
        case terminalWifiPrivateKey = "terminal_wifi_private_key"
    }
}

extension StripeContracts4.Files.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts4.Files.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts4.Files.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Files.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Files.Request.Create.Values.Purpose {
    public var description: String { rawValue }
}

extension StripeContracts4.Files.Request.Create.Values {
    @Form(keys: .snake)
    public struct FileLinkData: Hashable, Sendable, Form.Coded {
        public var create: Bool
        public var expiresAt: Int64?
        public var metadata: Stripe.Change<[String: String]>?

        public init(create: Bool, expiresAt: Int64? = nil, metadata: Stripe.Change<[String: String]>? = nil) {
            self.create = create
            self.expiresAt = expiresAt
            self.metadata = metadata
        }
    }
}

extension StripeContracts4.Files.Request.Create.Values {
    public enum Purpose: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accountRequirement = "account_requirement"
        case additionalVerification = "additional_verification"
        case businessIcon = "business_icon"
        case businessLogo = "business_logo"
        case customerSignature = "customer_signature"
        case disputeEvidence = "dispute_evidence"
        case identityDocument = "identity_document"
        case issuingRegulatoryReporting = "issuing_regulatory_reporting"
        case pciDocument = "pci_document"
        case platformTermsOfService = "platform_terms_of_service"
        case taxDocumentUserUpload = "tax_document_user_upload"
        case terminalAndroidApk = "terminal_android_apk"
        case terminalReaderSplashscreen = "terminal_reader_splashscreen"
        case terminalWifiCertificate = "terminal_wifi_certificate"
        case terminalWifiPrivateKey = "terminal_wifi_private_key"
    }
}

extension StripeContracts4.Files.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, purpose: values.purpose, expand: values.expand, fileLinkData: values.fileLinkData)
    }

    public var values: Values { .init(purpose: purpose, expand: expand, fileLinkData: fileLinkData) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension StripeContracts4.Files.Request.Create {
    @Form(keys: .snake)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var purpose: StripeContracts4.Files.Request.Create.Values.Purpose
        public var expand: [String]?
        public var fileLinkData: StripeContracts4.Files.Request.Create.Values.FileLinkData?

        public init(purpose: StripeContracts4.Files.Request.Create.Values.Purpose, expand: [String]? = nil, fileLinkData: StripeContracts4.Files.Request.Create.Values.FileLinkData? = nil) {
            self.purpose = purpose
            self.expand = expand
            self.fileLinkData = fileLinkData
        }
    }
}
