public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public let object: Stripe.File.Object
        public var purpose: Stripe.File.Purpose
        public var size: Int64
        public var expiresAt: Int64?
        public var filename: String?
        public var links: Stripe.File.Links?
        public var title: String?
        public var type: String?
        public var url: String?

        public init(
            created: Int64,
            id: String,
            purpose: Stripe.File.Purpose,
            size: Int64,
            expiresAt: Int64? = nil,
            filename: String? = nil,
            links: Stripe.File.Links? = nil,
            title: String? = nil,
            type: String? = nil,
            url: String? = nil
        ) {
            self.created = created
            self.id = id
            self.purpose = purpose
            self.size = size
            self.expiresAt = expiresAt
            self.filename = filename
            self.links = links
            self.title = title
            self.type = type
            self.url = url
            self.object = .file
        }

        private init(
            created: Int64,
            id: String,
            object: Stripe.File.Object,
            purpose: Stripe.File.Purpose,
            size: Int64,
            expiresAt: Int64?,
            filename: String?,
            links: Stripe.File.Links?,
            title: String?,
            type: String?,
            url: String?
        ) {
            self.created = created
            self.id = id
            self.object = object
            self.purpose = purpose
            self.size = size
            self.expiresAt = expiresAt
            self.filename = filename
            self.links = links
            self.title = title
            self.type = type
            self.url = url
        }
    }
}

extension Stripe.File.Links.Object {
    public var description: String { rawValue }
}

extension Stripe.File.Links {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.File.Object {
    public var description: String { rawValue }
}

extension Stripe.File.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account_requirement": .accountRequirement
            case "additional_verification": .additionalVerification
            case "business_icon": .businessIcon
            case "business_logo": .businessLogo
            case "customer_signature": .customerSignature
            case "dispute_evidence": .disputeEvidence
            case "document_provider_identity_document": .documentProviderIdentityDocument
            case "finance_report_run": .financeReportRun
            case "financial_account_statement": .financialAccountStatement
            case "identity_document": .identityDocument
            case "identity_document_downloadable": .identityDocumentDownloadable
            case "issuing_regulatory_reporting": .issuingRegulatoryReporting
            case "pci_document": .pciDocument
            case "platform_terms_of_service": .platformTermsOfService
            case "selfie": .selfie
            case "sigma_scheduled_query": .sigmaScheduledQuery
            case "tax_document_user_upload": .taxDocumentUserUpload
            case "terminal_android_apk": .terminalAndroidApk
            case "terminal_reader_splashscreen": .terminalReaderSplashscreen
            case "terminal_wifi_certificate": .terminalWifiCertificate
            case "terminal_wifi_private_key": .terminalWifiPrivateKey
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountRequirement: "account_requirement"
        case .additionalVerification: "additional_verification"
        case .businessIcon: "business_icon"
        case .businessLogo: "business_logo"
        case .customerSignature: "customer_signature"
        case .disputeEvidence: "dispute_evidence"
        case .documentProviderIdentityDocument: "document_provider_identity_document"
        case .financeReportRun: "finance_report_run"
        case .financialAccountStatement: "financial_account_statement"
        case .identityDocument: "identity_document"
        case .identityDocumentDownloadable: "identity_document_downloadable"
        case .issuingRegulatoryReporting: "issuing_regulatory_reporting"
        case .pciDocument: "pci_document"
        case .platformTermsOfService: "platform_terms_of_service"
        case .selfie: "selfie"
        case .sigmaScheduledQuery: "sigma_scheduled_query"
        case .taxDocumentUserUpload: "tax_document_user_upload"
        case .terminalAndroidApk: "terminal_android_apk"
        case .terminalReaderSplashscreen: "terminal_reader_splashscreen"
        case .terminalWifiCertificate: "terminal_wifi_certificate"
        case .terminalWifiPrivateKey: "terminal_wifi_private_key"
        case .other(let value): value
        }
    }
}

extension Stripe.File {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.FileLink]
        public var hasMore: Bool
        public let object: Stripe.File.Links.Object
        public var url: String

        public init(data: [Stripe.FileLink], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.FileLink], hasMore: Bool, object: Stripe.File.Links.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension Stripe.File {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension Stripe.File {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountRequirement
        case additionalVerification
        case businessIcon
        case businessLogo
        case customerSignature
        case disputeEvidence
        case documentProviderIdentityDocument
        case financeReportRun
        case financialAccountStatement
        case identityDocument
        case identityDocumentDownloadable
        case issuingRegulatoryReporting
        case pciDocument
        case platformTermsOfService
        case selfie
        case sigmaScheduledQuery
        case taxDocumentUserUpload
        case terminalAndroidApk
        case terminalReaderSplashscreen
        case terminalWifiCertificate
        case terminalWifiPrivateKey
        case other(String)
    }
}
