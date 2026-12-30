public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2CommerceProductCatalogImport: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var feedType: Stripe.V2CommerceProductCatalogImport.FeedType
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public var mode: Stripe.V2CommerceProductCatalogImport.Mode
        public let object: Stripe.V2CommerceProductCatalogImport.Object
        public var status: Stripe.V2CommerceProductCatalogImport.Status
        public var statusDetails: Stripe.V2CommerceProductCatalogImport.StatusDetails?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            feedType: Stripe.V2CommerceProductCatalogImport.FeedType,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            mode: Stripe.V2CommerceProductCatalogImport.Mode,
            status: Stripe.V2CommerceProductCatalogImport.Status,
            statusDetails: Stripe.V2CommerceProductCatalogImport.StatusDetails? = nil
        ) {
            self.created = created
            self.feedType = feedType
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.mode = mode
            self.status = status
            self.statusDetails = statusDetails
            self.object = .v2CommerceProductCatalogImport
        }

        private init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            feedType: Stripe.V2CommerceProductCatalogImport.FeedType,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            mode: Stripe.V2CommerceProductCatalogImport.Mode,
            object: Stripe.V2CommerceProductCatalogImport.Object,
            status: Stripe.V2CommerceProductCatalogImport.Status,
            statusDetails: Stripe.V2CommerceProductCatalogImport.StatusDetails?
        ) {
            self.created = created
            self.feedType = feedType
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.mode = mode
            self.object = object
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CommerceProductCatalogImport.FeedType {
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

extension Stripe.V2CommerceProductCatalogImport.Mode {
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

extension Stripe.V2CommerceProductCatalogImport.Object {
    public var description: String { rawValue }
}

extension Stripe.V2CommerceProductCatalogImport.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "awaiting_upload": .awaitingUpload
            case "failed": .failed
            case "processing": .processing
            case "succeeded": .succeeded
            case "succeeded_with_errors": .succeededWithErrors
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awaitingUpload: "awaiting_upload"
        case .failed: "failed"
        case .processing: "processing"
        case .succeeded: "succeeded"
        case .succeededWithErrors: "succeeded_with_errors"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CommerceProductCatalogImport.StatusDetails.AwaitingUpload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadUrl: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: String

        public init(expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, url: String) {
            self.expiresAt = expiresAt
            self.url = url
        }
    }
}

extension Stripe.V2CommerceProductCatalogImport.StatusDetails.Failed.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file_not_found": .fileNotFound
            case "internal_error": .internalError
            case "invalid_file": .invalidFile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fileNotFound: "file_not_found"
        case .internalError: "internal_error"
        case .invalidFile: "invalid_file"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CommerceProductCatalogImport.StatusDetails.Failed.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cannot_proceed": .cannotProceed
            case "transient_failure": .transientFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cannotProceed: "cannot_proceed"
        case .transientFailure: "transient_failure"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CommerceProductCatalogImport.StatusDetails.Failed {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fileNotFound
        case internalError
        case invalidFile
        case other(String)
    }
}

extension Stripe.V2CommerceProductCatalogImport.StatusDetails.Failed {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cannotProceed
        case transientFailure
        case other(String)
    }
}

extension Stripe.V2CommerceProductCatalogImport.StatusDetails.SucceededWithErrors.ErrorFile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DownloadUrl: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: String

        public init(expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, url: String) {
            self.expiresAt = expiresAt
            self.url = url
        }
    }
}

extension Stripe.V2CommerceProductCatalogImport.StatusDetails.SucceededWithErrors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorFile: Hashable, Sendable, JSON.Coded {
        public var contentType: String
        public var downloadUrl: Stripe.V2CommerceProductCatalogImport.StatusDetails.SucceededWithErrors.ErrorFile.DownloadUrl
        public var size: Coder::Coder.Text<Int64>

        public init(contentType: String, downloadUrl: Stripe.V2CommerceProductCatalogImport.StatusDetails.SucceededWithErrors.ErrorFile.DownloadUrl, size: Coder::Coder.Text<Int64>) {
            self.contentType = contentType
            self.downloadUrl = downloadUrl
            self.size = size
        }
    }
}

extension Stripe.V2CommerceProductCatalogImport.StatusDetails.SucceededWithErrors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Samples: Hashable, Sendable, JSON.Coded {
        public var errorMessage: String
        public var field: String
        public var id: String
        public var row: Coder::Coder.Text<Int64>

        public init(errorMessage: String, field: String, id: String, row: Coder::Coder.Text<Int64>) {
            self.errorMessage = errorMessage
            self.field = field
            self.id = id
            self.row = row
        }
    }
}

extension Stripe.V2CommerceProductCatalogImport.StatusDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwaitingUpload: Hashable, Sendable, JSON.Coded {
        public var uploadUrl: Stripe.V2CommerceProductCatalogImport.StatusDetails.AwaitingUpload.UploadUrl

        public init(uploadUrl: Stripe.V2CommerceProductCatalogImport.StatusDetails.AwaitingUpload.UploadUrl) {
            self.uploadUrl = uploadUrl
        }
    }
}

extension Stripe.V2CommerceProductCatalogImport.StatusDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Failed: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CommerceProductCatalogImport.StatusDetails.Failed.Code
        public var failureMessage: String
        public var type: Stripe.V2CommerceProductCatalogImport.StatusDetails.Failed.TypeValue

        public init(code: Stripe.V2CommerceProductCatalogImport.StatusDetails.Failed.Code, failureMessage: String, type: Stripe.V2CommerceProductCatalogImport.StatusDetails.Failed.TypeValue) {
            self.code = code
            self.failureMessage = failureMessage
            self.type = type
        }
    }
}

extension Stripe.V2CommerceProductCatalogImport.StatusDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Processing: Hashable, Sendable, JSON.Coded {
        public var errorCount: Coder::Coder.Text<Int64>
        public var successCount: Coder::Coder.Text<Int64>

        public init(errorCount: Coder::Coder.Text<Int64>, successCount: Coder::Coder.Text<Int64>) {
            self.errorCount = errorCount
            self.successCount = successCount
        }
    }
}

extension Stripe.V2CommerceProductCatalogImport.StatusDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Succeeded: Hashable, Sendable, JSON.Coded {
        public var successCount: Coder::Coder.Text<Int64>

        public init(successCount: Coder::Coder.Text<Int64>) {
            self.successCount = successCount
        }
    }
}

extension Stripe.V2CommerceProductCatalogImport.StatusDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SucceededWithErrors: Hashable, Sendable, JSON.Coded {
        public var errorCount: Coder::Coder.Text<Int64>
        public var errorFile: Stripe.V2CommerceProductCatalogImport.StatusDetails.SucceededWithErrors.ErrorFile
        public var samples: [Stripe.V2CommerceProductCatalogImport.StatusDetails.SucceededWithErrors.Samples]
        public var successCount: Coder::Coder.Text<Int64>

        public init(
            errorCount: Coder::Coder.Text<Int64>,
            errorFile: Stripe.V2CommerceProductCatalogImport.StatusDetails.SucceededWithErrors.ErrorFile,
            samples: [Stripe.V2CommerceProductCatalogImport.StatusDetails.SucceededWithErrors.Samples],
            successCount: Coder::Coder.Text<Int64>
        ) {
            self.errorCount = errorCount
            self.errorFile = errorFile
            self.samples = samples
            self.successCount = successCount
        }
    }
}

extension Stripe.V2CommerceProductCatalogImport {
    public enum FeedType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inventory
        case pricing
        case product
        case promotion
        case other(String)
    }
}

extension Stripe.V2CommerceProductCatalogImport {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case replace
        case upsert
        case other(String)
    }
}

extension Stripe.V2CommerceProductCatalogImport {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2CommerceProductCatalogImport = "v2.commerce.product_catalog_import"
    }
}

extension Stripe.V2CommerceProductCatalogImport {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awaitingUpload
        case failed
        case processing
        case succeeded
        case succeededWithErrors
        case other(String)
    }
}

extension Stripe.V2CommerceProductCatalogImport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var awaitingUpload: Stripe.V2CommerceProductCatalogImport.StatusDetails.AwaitingUpload?
        public var failed: Stripe.V2CommerceProductCatalogImport.StatusDetails.Failed?
        public var processing: Stripe.V2CommerceProductCatalogImport.StatusDetails.Processing?
        public var succeeded: Stripe.V2CommerceProductCatalogImport.StatusDetails.Succeeded?
        public var succeededWithErrors: Stripe.V2CommerceProductCatalogImport.StatusDetails.SucceededWithErrors?

        public init(
            awaitingUpload: Stripe.V2CommerceProductCatalogImport.StatusDetails.AwaitingUpload? = nil,
            failed: Stripe.V2CommerceProductCatalogImport.StatusDetails.Failed? = nil,
            processing: Stripe.V2CommerceProductCatalogImport.StatusDetails.Processing? = nil,
            succeeded: Stripe.V2CommerceProductCatalogImport.StatusDetails.Succeeded? = nil,
            succeededWithErrors: Stripe.V2CommerceProductCatalogImport.StatusDetails.SucceededWithErrors? = nil
        ) {
            self.awaitingUpload = awaitingUpload
            self.failed = failed
            self.processing = processing
            self.succeeded = succeeded
            self.succeededWithErrors = succeededWithErrors
        }
    }
}
