public import Coder
public import Decimal
public import IETF_RFC_3339
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2CoreAccount: Hashable, Sendable, JSON.Coded {
        public var appliedConfigurations: [Stripe.V2CoreAccount.AppliedConfigurations]
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2CoreAccount.Object
        public var closed: Bool?
        public var configuration: Stripe.Indirect<Stripe.V2CoreAccount.Configuration>?
        public var contactEmail: String?
        public var contactPhone: String?
        public var dashboard: Stripe.V2CoreAccount.Dashboard?
        public var defaults: Stripe.V2CoreAccount.Defaults?
        public var displayName: String?
        public var futureRequirements: Stripe.V2CoreAccount.FutureRequirements?
        public var identity: Stripe.V2CoreAccount.Identity?
        public var metadata: [String: String]?
        public var rejection: Stripe.V2CoreAccount.Rejection?
        public var requirements: Stripe.V2CoreAccount.Requirements?

        @inline(never)
        public init(
            appliedConfigurations: [Stripe.V2CoreAccount.AppliedConfigurations],
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            closed: Bool? = nil,
            configuration: Stripe.Indirect<Stripe.V2CoreAccount.Configuration>? = nil,
            contactEmail: String? = nil,
            contactPhone: String? = nil,
            dashboard: Stripe.V2CoreAccount.Dashboard? = nil,
            defaults: Stripe.V2CoreAccount.Defaults? = nil,
            displayName: String? = nil,
            futureRequirements: Stripe.V2CoreAccount.FutureRequirements? = nil,
            identity: Stripe.V2CoreAccount.Identity? = nil,
            metadata: [String: String]? = nil,
            rejection: Stripe.V2CoreAccount.Rejection? = nil,
            requirements: Stripe.V2CoreAccount.Requirements? = nil
        ) {
            self.appliedConfigurations = appliedConfigurations
            self.created = created
            self.id = id
            self.livemode = livemode
            self.closed = closed
            self.configuration = configuration
            self.contactEmail = contactEmail
            self.contactPhone = contactPhone
            self.dashboard = dashboard
            self.defaults = defaults
            self.displayName = displayName
            self.futureRequirements = futureRequirements
            self.identity = identity
            self.metadata = metadata
            self.rejection = rejection
            self.requirements = requirements
            self.object = .v2CoreAccount
        }

        private init(
            appliedConfigurations: [Stripe.V2CoreAccount.AppliedConfigurations],
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            object: Stripe.V2CoreAccount.Object,
            closed: Bool?,
            configuration: Stripe.Indirect<Stripe.V2CoreAccount.Configuration>?,
            contactEmail: String?,
            contactPhone: String?,
            dashboard: Stripe.V2CoreAccount.Dashboard?,
            defaults: Stripe.V2CoreAccount.Defaults?,
            displayName: String?,
            futureRequirements: Stripe.V2CoreAccount.FutureRequirements?,
            identity: Stripe.V2CoreAccount.Identity?,
            metadata: [String: String]?,
            rejection: Stripe.V2CoreAccount.Rejection?,
            requirements: Stripe.V2CoreAccount.Requirements?
        ) {
            self.appliedConfigurations = appliedConfigurations
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.closed = closed
            self.configuration = configuration
            self.contactEmail = contactEmail
            self.contactPhone = contactPhone
            self.dashboard = dashboard
            self.defaults = defaults
            self.displayName = displayName
            self.futureRequirements = futureRequirements
            self.identity = identity
            self.metadata = metadata
            self.rejection = rejection
            self.requirements = requirements
        }
    }
}

extension Stripe.V2CoreAccount.AppliedConfigurations {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "customer": .customer
            case "merchant": .merchant
            case "recipient": .recipient
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customer: "customer"
        case .merchant: "merchant"
        case .recipient: "recipient"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer.AutomaticIndirectTax.Exempt {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exempt": .exempt
            case "none": .none
            case "reverse": .reverse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exempt: "exempt"
        case .none: "none"
        case .reverse: "reverse"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer.AutomaticIndirectTax.LocationSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "identity_address": .identityAddress
            case "ip_address": .ipAddress
            case "payment_method": .paymentMethod
            case "shipping_address": .shippingAddress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .identityAddress: "identity_address"
        case .ipAddress: "ip_address"
        case .paymentMethod: "payment_method"
        case .shippingAddress: "shipping_address"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer.AutomaticIndirectTax {
    public enum Exempt: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exempt
        case none
        case reverse
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer.AutomaticIndirectTax {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var state: String?

        public init(country: String? = nil, state: String? = nil) {
            self.country = country
            self.state = state
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer.AutomaticIndirectTax {
    public enum LocationSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case identityAddress
        case ipAddress
        case paymentMethod
        case shippingAddress
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer.Billing.Invoice.Rendering.AmountTaxDisplay {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exclude_tax": .excludeTax
            case "include_inclusive_tax": .includeInclusiveTax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .excludeTax: "exclude_tax"
        case .includeInclusiveTax: "include_inclusive_tax"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer.Billing.Invoice.Rendering {
    public enum AmountTaxDisplay: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case excludeTax
        case includeInclusiveTax
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer.Billing.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFields: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer.Billing.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rendering: Hashable, Sendable, JSON.Coded {
        public var amountTaxDisplay: Stripe.V2CoreAccount.Configuration.Customer.Billing.Invoice.Rendering.AmountTaxDisplay?
        public var template: String?

        public init(amountTaxDisplay: Stripe.V2CoreAccount.Configuration.Customer.Billing.Invoice.Rendering.AmountTaxDisplay? = nil, template: String? = nil) {
            self.amountTaxDisplay = amountTaxDisplay
            self.template = template
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer.Billing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invoice: Hashable, Sendable, JSON.Coded {
        public var customFields: [Stripe.V2CoreAccount.Configuration.Customer.Billing.Invoice.CustomFields]
        public var footer: String?
        public var nextSequence: Int64?
        public var prefix: String?
        public var rendering: Stripe.V2CoreAccount.Configuration.Customer.Billing.Invoice.Rendering?

        public init(
            customFields: [Stripe.V2CoreAccount.Configuration.Customer.Billing.Invoice.CustomFields],
            footer: String? = nil,
            nextSequence: Int64? = nil,
            prefix: String? = nil,
            rendering: Stripe.V2CoreAccount.Configuration.Customer.Billing.Invoice.Rendering? = nil
        ) {
            self.customFields = customFields
            self.footer = footer
            self.nextSequence = nextSequence
            self.prefix = prefix
            self.rendering = rendering
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer.Capabilities.AutomaticIndirectTax.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer.Capabilities.AutomaticIndirectTax.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer.Capabilities.AutomaticIndirectTax.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer.Capabilities.AutomaticIndirectTax.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer.Capabilities.AutomaticIndirectTax.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer.Capabilities.AutomaticIndirectTax {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer.Capabilities.AutomaticIndirectTax {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Customer.Capabilities.AutomaticIndirectTax.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Customer.Capabilities.AutomaticIndirectTax.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Customer.Capabilities.AutomaticIndirectTax.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Customer.Capabilities.AutomaticIndirectTax.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomaticIndirectTax: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Customer.Capabilities.AutomaticIndirectTax.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Customer.Capabilities.AutomaticIndirectTax.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Customer.Capabilities.AutomaticIndirectTax.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Customer.Capabilities.AutomaticIndirectTax.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomaticIndirectTax: Hashable, Sendable, JSON.Coded {
        public var exempt: Stripe.V2CoreAccount.Configuration.Customer.AutomaticIndirectTax.Exempt?
        public var ipAddress: String?
        public var location: Stripe.V2CoreAccount.Configuration.Customer.AutomaticIndirectTax.Location?
        public var locationSource: Stripe.V2CoreAccount.Configuration.Customer.AutomaticIndirectTax.LocationSource?

        public init(
            exempt: Stripe.V2CoreAccount.Configuration.Customer.AutomaticIndirectTax.Exempt? = nil,
            ipAddress: String? = nil,
            location: Stripe.V2CoreAccount.Configuration.Customer.AutomaticIndirectTax.Location? = nil,
            locationSource: Stripe.V2CoreAccount.Configuration.Customer.AutomaticIndirectTax.LocationSource? = nil
        ) {
            self.exempt = exempt
            self.ipAddress = ipAddress
            self.location = location
            self.locationSource = locationSource
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Billing: Hashable, Sendable, JSON.Coded {
        public var defaultPaymentMethod: String?
        public var invoice: Stripe.V2CoreAccount.Configuration.Customer.Billing.Invoice?

        public init(defaultPaymentMethod: String? = nil, invoice: Stripe.V2CoreAccount.Configuration.Customer.Billing.Invoice? = nil) {
            self.defaultPaymentMethod = defaultPaymentMethod
            self.invoice = invoice
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        public var automaticIndirectTax: Stripe.V2CoreAccount.Configuration.Customer.Capabilities.AutomaticIndirectTax?

        public init(automaticIndirectTax: Stripe.V2CoreAccount.Configuration.Customer.Capabilities.AutomaticIndirectTax? = nil) {
            self.automaticIndirectTax = automaticIndirectTax
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipping: Hashable, Sendable, JSON.Coded {
        public var address: Stripe.V2CoreAccount.Configuration.Customer.Shipping.Address?
        public var name: String?
        public var phone: String?

        public init(address: Stripe.V2CoreAccount.Configuration.Customer.Shipping.Address? = nil, name: String? = nil, phone: String? = nil) {
            self.address = address
            self.name = name
            self.phone = phone
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AchDebitPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AchDebitPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AchDebitPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AchDebitPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AchDebitPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AchDebitPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AchDebitPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AchDebitPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AchDebitPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AchDebitPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AchDebitPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AcssDebitPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AcssDebitPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AcssDebitPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AcssDebitPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AcssDebitPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AcssDebitPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AcssDebitPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AcssDebitPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AcssDebitPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AcssDebitPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AcssDebitPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AffirmPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AffirmPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AffirmPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AffirmPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AffirmPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AffirmPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AffirmPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AffirmPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AffirmPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AffirmPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AffirmPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AfterpayClearpayPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AfterpayClearpayPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AfterpayClearpayPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AfterpayClearpayPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AfterpayClearpayPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AfterpayClearpayPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AfterpayClearpayPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AfterpayClearpayPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AfterpayClearpayPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AfterpayClearpayPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AfterpayClearpayPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AlmaPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AlmaPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AlmaPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AlmaPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AlmaPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AlmaPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AlmaPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AlmaPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AlmaPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AlmaPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AlmaPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AmazonPayPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AmazonPayPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AmazonPayPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AmazonPayPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AmazonPayPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AmazonPayPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AmazonPayPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AmazonPayPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AmazonPayPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AmazonPayPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AmazonPayPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AuBecsDebitPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AuBecsDebitPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AuBecsDebitPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AuBecsDebitPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AuBecsDebitPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AuBecsDebitPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AuBecsDebitPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AuBecsDebitPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AuBecsDebitPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AuBecsDebitPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AuBecsDebitPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BacsDebitPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BacsDebitPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BacsDebitPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BacsDebitPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BacsDebitPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BacsDebitPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BacsDebitPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BacsDebitPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BacsDebitPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BacsDebitPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BacsDebitPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BancontactPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BancontactPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BancontactPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BancontactPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BancontactPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BancontactPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BancontactPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BancontactPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BancontactPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BancontactPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BancontactPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BilliePayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BilliePayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BilliePayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BilliePayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BilliePayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BilliePayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BilliePayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BilliePayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BilliePayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BilliePayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BilliePayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikRecurringPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikRecurringPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikRecurringPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikRecurringPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikRecurringPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikRecurringPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikRecurringPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikRecurringPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikRecurringPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikRecurringPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikRecurringPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BoletoPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BoletoPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BoletoPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BoletoPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BoletoPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BoletoPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BoletoPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BoletoPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BoletoPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BoletoPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BoletoPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CardPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CardPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CardPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CardPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CardPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CardPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CardPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CardPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CardPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CardPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CardPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CartesBancairesPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CartesBancairesPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CartesBancairesPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CartesBancairesPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CartesBancairesPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CartesBancairesPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CartesBancairesPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CartesBancairesPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CartesBancairesPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CartesBancairesPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CartesBancairesPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CashappPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CashappPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CashappPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CashappPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CashappPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CashappPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CashappPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CashappPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CashappPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CashappPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CashappPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.EpsPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.EpsPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.EpsPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.EpsPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.EpsPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.EpsPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.EpsPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.EpsPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.EpsPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.EpsPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.EpsPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.FpxPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.FpxPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.FpxPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.FpxPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.FpxPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.FpxPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.FpxPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.FpxPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.FpxPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.FpxPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.FpxPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GbBankTransferPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GbBankTransferPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GbBankTransferPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GbBankTransferPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GbBankTransferPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GbBankTransferPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GbBankTransferPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GbBankTransferPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GbBankTransferPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GbBankTransferPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GbBankTransferPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GrabpayPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GrabpayPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GrabpayPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GrabpayPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GrabpayPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GrabpayPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GrabpayPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GrabpayPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GrabpayPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GrabpayPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GrabpayPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.IdealPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.IdealPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.IdealPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.IdealPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.IdealPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.IdealPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.IdealPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.IdealPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.IdealPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.IdealPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.IdealPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JcbPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JcbPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JcbPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JcbPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JcbPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JcbPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JcbPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JcbPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JcbPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JcbPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JcbPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JpBankTransferPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JpBankTransferPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JpBankTransferPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JpBankTransferPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JpBankTransferPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JpBankTransferPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JpBankTransferPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JpBankTransferPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JpBankTransferPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JpBankTransferPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JpBankTransferPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KakaoPayPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KakaoPayPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KakaoPayPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KakaoPayPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KakaoPayPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KakaoPayPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KakaoPayPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KakaoPayPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KakaoPayPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KakaoPayPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KakaoPayPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KlarnaPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KlarnaPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KlarnaPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KlarnaPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KlarnaPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KlarnaPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KlarnaPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KlarnaPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KlarnaPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KlarnaPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KlarnaPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KonbiniPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KonbiniPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KonbiniPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KonbiniPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KonbiniPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KonbiniPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KonbiniPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KonbiniPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KonbiniPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KonbiniPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KonbiniPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KrCardPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KrCardPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KrCardPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KrCardPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KrCardPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KrCardPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KrCardPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KrCardPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KrCardPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KrCardPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KrCardPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.LinkPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.LinkPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.LinkPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.LinkPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.LinkPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.LinkPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.LinkPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.LinkPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.LinkPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.LinkPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.LinkPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MbWayPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MbWayPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MbWayPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MbWayPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MbWayPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MbWayPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MbWayPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MbWayPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MbWayPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MbWayPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MbWayPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MobilepayPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MobilepayPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MobilepayPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MobilepayPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MobilepayPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MobilepayPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MobilepayPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MobilepayPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MobilepayPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MobilepayPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MobilepayPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MultibancoPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MultibancoPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MultibancoPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MultibancoPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MultibancoPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MultibancoPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MultibancoPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MultibancoPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MultibancoPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MultibancoPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MultibancoPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MxBankTransferPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MxBankTransferPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MxBankTransferPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MxBankTransferPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MxBankTransferPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MxBankTransferPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MxBankTransferPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MxBankTransferPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MxBankTransferPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MxBankTransferPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MxBankTransferPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NaverPayPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NaverPayPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NaverPayPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NaverPayPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NaverPayPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NaverPayPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NaverPayPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NaverPayPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NaverPayPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NaverPayPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NaverPayPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.OxxoPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.OxxoPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.OxxoPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.OxxoPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.OxxoPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.OxxoPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.OxxoPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.OxxoPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.OxxoPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.OxxoPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.OxxoPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.P24Payments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.P24Payments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.P24Payments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.P24Payments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.P24Payments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.P24Payments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.P24Payments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.P24Payments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.P24Payments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.P24Payments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.P24Payments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PayByBankPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PayByBankPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PayByBankPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PayByBankPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PayByBankPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PayByBankPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PayByBankPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PayByBankPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PayByBankPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PayByBankPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PayByBankPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaycoPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaycoPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaycoPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaycoPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaycoPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaycoPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaycoPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaycoPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaycoPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaycoPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaycoPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaynowPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaynowPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaynowPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaynowPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaynowPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaynowPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaynowPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaynowPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaynowPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaynowPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaynowPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaypayPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaypayPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaypayPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaypayPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaypayPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaypayPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaypayPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaypayPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaypayPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaypayPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaypayPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PixPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PixPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PixPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PixPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PixPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PixPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PixPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PixPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PixPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PixPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PixPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PromptpayPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PromptpayPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PromptpayPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PromptpayPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PromptpayPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PromptpayPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PromptpayPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PromptpayPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PromptpayPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PromptpayPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PromptpayPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.RevolutPayPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.RevolutPayPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.RevolutPayPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.RevolutPayPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.RevolutPayPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.RevolutPayPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.RevolutPayPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.RevolutPayPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.RevolutPayPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.RevolutPayPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.RevolutPayPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SamsungPayPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SamsungPayPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SamsungPayPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SamsungPayPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SamsungPayPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SamsungPayPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SamsungPayPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SamsungPayPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SamsungPayPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SamsungPayPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SamsungPayPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SatispayPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SatispayPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SatispayPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SatispayPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SatispayPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SatispayPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SatispayPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SatispayPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SatispayPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SatispayPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SatispayPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaBankTransferPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaBankTransferPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaBankTransferPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaBankTransferPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaBankTransferPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaBankTransferPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaBankTransferPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaBankTransferPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaBankTransferPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaBankTransferPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaBankTransferPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaDebitPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaDebitPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaDebitPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaDebitPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaDebitPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaDebitPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaDebitPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaDebitPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaDebitPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaDebitPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaDebitPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SequraPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SequraPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SequraPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SequraPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SequraPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SequraPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SequraPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SequraPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SequraPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SequraPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SequraPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.StripeBalance.Payouts.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.StripeBalance.Payouts.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.StripeBalance.Payouts.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.StripeBalance.Payouts.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.StripeBalance.Payouts.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.StripeBalance.Payouts {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.StripeBalance.Payouts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.StripeBalance.Payouts.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.StripeBalance.Payouts.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.StripeBalance.Payouts.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.StripeBalance.Payouts.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.StripeBalance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payouts: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.StripeBalance.Payouts.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.StripeBalance.Payouts.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.StripeBalance.Payouts.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.StripeBalance.Payouts.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SunbitPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SunbitPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SunbitPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SunbitPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SunbitPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SunbitPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SunbitPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SunbitPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SunbitPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SunbitPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SunbitPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SwishPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SwishPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SwishPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SwishPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SwishPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SwishPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SwishPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SwishPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SwishPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SwishPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SwishPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.TwintPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.TwintPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.TwintPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.TwintPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.TwintPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.TwintPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.TwintPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.TwintPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.TwintPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.TwintPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.TwintPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.UsBankTransferPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.UsBankTransferPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.UsBankTransferPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.UsBankTransferPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.UsBankTransferPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.UsBankTransferPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.UsBankTransferPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.UsBankTransferPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.UsBankTransferPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.UsBankTransferPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.UsBankTransferPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.WeroPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.WeroPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.WeroPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.WeroPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.WeroPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.WeroPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.WeroPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.WeroPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.WeroPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.WeroPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.WeroPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.ZipPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.ZipPayments.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.ZipPayments.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.ZipPayments.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.ZipPayments.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.ZipPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.ZipPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.ZipPayments.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.ZipPayments.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.ZipPayments.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.ZipPayments.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AchDebitPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AchDebitPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AchDebitPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AchDebitPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AchDebitPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcssDebitPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AcssDebitPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AcssDebitPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AcssDebitPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AcssDebitPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AffirmPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AffirmPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AffirmPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AffirmPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AffirmPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AfterpayClearpayPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AfterpayClearpayPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AfterpayClearpayPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AfterpayClearpayPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AfterpayClearpayPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlmaPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AlmaPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AlmaPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AlmaPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AlmaPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmazonPayPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AmazonPayPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AmazonPayPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AmazonPayPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AmazonPayPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuBecsDebitPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AuBecsDebitPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AuBecsDebitPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AuBecsDebitPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AuBecsDebitPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BacsDebitPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BacsDebitPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BacsDebitPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BacsDebitPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BacsDebitPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BancontactPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BancontactPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BancontactPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BancontactPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BancontactPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BilliePayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BilliePayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BilliePayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BilliePayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BilliePayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlikPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlikRecurringPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikRecurringPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikRecurringPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikRecurringPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikRecurringPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoletoPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BoletoPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BoletoPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BoletoPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BoletoPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CardPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CardPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CardPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CardPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CartesBancairesPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CartesBancairesPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CartesBancairesPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CartesBancairesPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CartesBancairesPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashappPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CashappPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CashappPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CashappPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CashappPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EpsPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.EpsPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.EpsPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.EpsPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.EpsPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FpxPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.FpxPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.FpxPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.FpxPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.FpxPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GbBankTransferPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GbBankTransferPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GbBankTransferPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GbBankTransferPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GbBankTransferPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrabpayPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GrabpayPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GrabpayPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GrabpayPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GrabpayPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdealPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.IdealPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.IdealPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.IdealPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.IdealPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JcbPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JcbPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JcbPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JcbPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JcbPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JpBankTransferPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JpBankTransferPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JpBankTransferPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JpBankTransferPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JpBankTransferPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KakaoPayPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KakaoPayPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KakaoPayPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KakaoPayPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KakaoPayPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KlarnaPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KlarnaPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KlarnaPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KlarnaPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KlarnaPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KonbiniPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KonbiniPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KonbiniPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KonbiniPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KonbiniPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KrCardPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KrCardPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KrCardPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KrCardPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KrCardPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.LinkPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.LinkPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.LinkPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.LinkPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MbWayPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MbWayPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MbWayPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MbWayPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MbWayPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MobilepayPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MobilepayPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MobilepayPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MobilepayPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MobilepayPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultibancoPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MultibancoPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MultibancoPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MultibancoPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MultibancoPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MxBankTransferPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MxBankTransferPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MxBankTransferPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MxBankTransferPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MxBankTransferPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NaverPayPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NaverPayPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NaverPayPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NaverPayPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NaverPayPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NzBankAccountBecsDebitPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OxxoPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.OxxoPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.OxxoPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.OxxoPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.OxxoPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct P24Payments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.P24Payments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.P24Payments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.P24Payments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.P24Payments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayByBankPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PayByBankPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PayByBankPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PayByBankPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PayByBankPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaycoPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaycoPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaycoPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaycoPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaycoPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaynowPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaynowPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaynowPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaynowPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaynowPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaypayPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaypayPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaypayPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaypayPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaypayPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PixPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PixPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PixPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PixPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PixPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptpayPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PromptpayPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PromptpayPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PromptpayPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PromptpayPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevolutPayPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.RevolutPayPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.RevolutPayPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.RevolutPayPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.RevolutPayPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamsungPayPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SamsungPayPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SamsungPayPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SamsungPayPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SamsungPayPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SatispayPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SatispayPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SatispayPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SatispayPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SatispayPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SepaBankTransferPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaBankTransferPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaBankTransferPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaBankTransferPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaBankTransferPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SepaDebitPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaDebitPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaDebitPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaDebitPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaDebitPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SequraPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SequraPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SequraPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SequraPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SequraPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StripeBalance: Hashable, Sendable, JSON.Coded {
        public var payouts: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.StripeBalance.Payouts?

        public init(payouts: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.StripeBalance.Payouts? = nil) {
            self.payouts = payouts
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SunbitPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SunbitPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SunbitPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SunbitPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SunbitPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SwishPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SwishPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SwishPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SwishPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SwishPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwintPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.TwintPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.TwintPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.TwintPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.TwintPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsBankTransferPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.UsBankTransferPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.UsBankTransferPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.UsBankTransferPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.UsBankTransferPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WeroPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.WeroPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.WeroPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.WeroPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.WeroPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZipPayments: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.ZipPayments.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.ZipPayments.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.ZipPayments.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.ZipPayments.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.CardPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeclineOn: Hashable, Sendable, JSON.Coded {
        public var avsFailure: Bool?
        public var cvcFailure: Bool?

        public init(avsFailure: Bool? = nil, cvcFailure: Bool? = nil) {
            self.avsFailure = avsFailure
            self.cvcFailure = cvcFailure
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.KonbiniPayments.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hours: Hashable, Sendable, JSON.Coded {
        public var endTime: String?
        public var startTime: String?

        public init(endTime: String? = nil, startTime: String? = nil) {
            self.endTime = endTime
            self.startTime = startTime
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.KonbiniPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Support: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var hours: Stripe.V2CoreAccount.Configuration.Merchant.KonbiniPayments.Support.Hours?
        public var phone: String?

        public init(email: String? = nil, hours: Stripe.V2CoreAccount.Configuration.Merchant.KonbiniPayments.Support.Hours? = nil, phone: String? = nil) {
            self.email = email
            self.hours = hours
            self.phone = phone
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.PaypayPayments.GoodsType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "digital_content": .digitalContent
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .digitalContent: "digital_content"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.PaypayPayments.Site.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accessible": .accessible
            case "in_development": .inDevelopment
            case "restricted": .restricted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessible: "accessible"
        case .inDevelopment: "in_development"
        case .restricted: "restricted"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.PaypayPayments.Site {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InDevelopment: Hashable, Sendable, JSON.Coded {
        public var passwordProvided: Bool
        public var username: String?

        public init(passwordProvided: Bool, username: String? = nil) {
            self.passwordProvided = passwordProvided
            self.username = username
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.PaypayPayments.Site {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restricted: Hashable, Sendable, JSON.Coded {
        public var paymentFlowFile: String?

        public init(paymentFlowFile: String? = nil) {
            self.paymentFlowFile = paymentFlowFile
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.PaypayPayments.Site {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessible
        case inDevelopment
        case restricted
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.PaypayPayments {
    public enum GoodsType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case digitalContent
        case other
        case otherValue(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.PaypayPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Site: Hashable, Sendable, JSON.Coded {
        public var accessible: JSON?
        public var inDevelopment: Stripe.V2CoreAccount.Configuration.Merchant.PaypayPayments.Site.InDevelopment?
        public var restricted: Stripe.V2CoreAccount.Configuration.Merchant.PaypayPayments.Site.Restricted?
        public var type: Stripe.V2CoreAccount.Configuration.Merchant.PaypayPayments.Site.TypeValue?

        public init(
            accessible: JSON? = nil,
            inDevelopment: Stripe.V2CoreAccount.Configuration.Merchant.PaypayPayments.Site.InDevelopment? = nil,
            restricted: Stripe.V2CoreAccount.Configuration.Merchant.PaypayPayments.Site.Restricted? = nil,
            type: Stripe.V2CoreAccount.Configuration.Merchant.PaypayPayments.Site.TypeValue? = nil
        ) {
            self.accessible = accessible
            self.inDevelopment = inDevelopment
            self.restricted = restricted
            self.type = type
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.ScriptStatementDescriptor {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kana: Hashable, Sendable, JSON.Coded {
        public var descriptor: String?
        public var prefix: String?

        public init(descriptor: String? = nil, prefix: String? = nil) {
            self.descriptor = descriptor
            self.prefix = prefix
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.ScriptStatementDescriptor {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kanji: Hashable, Sendable, JSON.Coded {
        public var descriptor: String?
        public var prefix: String?

        public init(descriptor: String? = nil, prefix: String? = nil) {
            self.descriptor = descriptor
            self.prefix = prefix
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BacsDebitPayments: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var serviceUserNumber: String?

        public init(displayName: String? = nil, serviceUserNumber: String? = nil) {
            self.displayName = displayName
            self.serviceUserNumber = serviceUserNumber
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Branding: Hashable, Sendable, JSON.Coded {
        public var icon: String?
        public var logo: String?
        public var primaryColor: String?
        public var secondaryColor: String?

        public init(icon: String? = nil, logo: String? = nil, primaryColor: String? = nil, secondaryColor: String? = nil) {
            self.icon = icon
            self.logo = logo
            self.primaryColor = primaryColor
            self.secondaryColor = secondaryColor
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        public var achDebitPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AchDebitPayments?
        public var acssDebitPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AcssDebitPayments?
        public var affirmPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AffirmPayments?
        public var afterpayClearpayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AfterpayClearpayPayments?
        public var almaPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AlmaPayments?
        public var amazonPayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AmazonPayPayments?
        public var auBecsDebitPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AuBecsDebitPayments?
        public var bacsDebitPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BacsDebitPayments?
        public var bancontactPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BancontactPayments?
        public var billiePayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BilliePayments?
        public var blikPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikPayments?
        public var blikRecurringPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikRecurringPayments?
        public var boletoPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BoletoPayments?
        public var cardPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CardPayments?
        public var cartesBancairesPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CartesBancairesPayments?
        public var cashappPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CashappPayments?
        public var epsPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.EpsPayments?
        public var fpxPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.FpxPayments?
        public var gbBankTransferPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GbBankTransferPayments?
        public var grabpayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GrabpayPayments?
        public var idealPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.IdealPayments?
        public var jcbPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JcbPayments?
        public var jpBankTransferPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JpBankTransferPayments?
        public var kakaoPayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KakaoPayPayments?
        public var klarnaPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KlarnaPayments?
        public var konbiniPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KonbiniPayments?
        public var krCardPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KrCardPayments?
        public var linkPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.LinkPayments?
        public var mbWayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MbWayPayments?
        public var mobilepayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MobilepayPayments?
        public var multibancoPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MultibancoPayments?
        public var mxBankTransferPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MxBankTransferPayments?
        public var naverPayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NaverPayPayments?
        public var nzBankAccountBecsDebitPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments?
        public var oxxoPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.OxxoPayments?
        public var p24Payments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.P24Payments?
        public var payByBankPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PayByBankPayments?
        public var paycoPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaycoPayments?
        public var paynowPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaynowPayments?
        public var paypayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaypayPayments?
        public var pixPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PixPayments?
        public var promptpayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PromptpayPayments?
        public var revolutPayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.RevolutPayPayments?
        public var samsungPayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SamsungPayPayments?
        public var satispayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SatispayPayments?
        public var sepaBankTransferPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaBankTransferPayments?
        public var sepaDebitPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaDebitPayments?
        public var sequraPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SequraPayments?
        public var stripeBalance: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.StripeBalance?
        public var sunbitPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SunbitPayments?
        public var swishPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SwishPayments?
        public var twintPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.TwintPayments?
        public var usBankTransferPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.UsBankTransferPayments?
        public var weroPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.WeroPayments?
        public var zipPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.ZipPayments?

        @inline(never)
        public init(
            achDebitPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AchDebitPayments? = nil,
            acssDebitPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AcssDebitPayments? = nil,
            affirmPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AffirmPayments? = nil,
            afterpayClearpayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AfterpayClearpayPayments? = nil,
            almaPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AlmaPayments? = nil,
            amazonPayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AmazonPayPayments? = nil,
            auBecsDebitPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.AuBecsDebitPayments? = nil,
            bacsDebitPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BacsDebitPayments? = nil,
            bancontactPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BancontactPayments? = nil,
            billiePayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BilliePayments? = nil,
            blikPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikPayments? = nil,
            blikRecurringPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BlikRecurringPayments? = nil,
            boletoPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.BoletoPayments? = nil,
            cardPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CardPayments? = nil,
            cartesBancairesPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CartesBancairesPayments? = nil,
            cashappPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.CashappPayments? = nil,
            epsPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.EpsPayments? = nil,
            fpxPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.FpxPayments? = nil,
            gbBankTransferPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GbBankTransferPayments? = nil,
            grabpayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.GrabpayPayments? = nil,
            idealPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.IdealPayments? = nil,
            jcbPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JcbPayments? = nil,
            jpBankTransferPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.JpBankTransferPayments? = nil,
            kakaoPayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KakaoPayPayments? = nil,
            klarnaPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KlarnaPayments? = nil,
            konbiniPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KonbiniPayments? = nil,
            krCardPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.KrCardPayments? = nil,
            linkPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.LinkPayments? = nil,
            mbWayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MbWayPayments? = nil,
            mobilepayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MobilepayPayments? = nil,
            multibancoPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MultibancoPayments? = nil,
            mxBankTransferPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.MxBankTransferPayments? = nil,
            naverPayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NaverPayPayments? = nil,
            nzBankAccountBecsDebitPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.NzBankAccountBecsDebitPayments? = nil,
            oxxoPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.OxxoPayments? = nil,
            p24Payments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.P24Payments? = nil,
            payByBankPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PayByBankPayments? = nil,
            paycoPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaycoPayments? = nil,
            paynowPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaynowPayments? = nil,
            paypayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PaypayPayments? = nil,
            pixPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PixPayments? = nil,
            promptpayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.PromptpayPayments? = nil,
            revolutPayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.RevolutPayPayments? = nil,
            samsungPayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SamsungPayPayments? = nil,
            satispayPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SatispayPayments? = nil,
            sepaBankTransferPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaBankTransferPayments? = nil,
            sepaDebitPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SepaDebitPayments? = nil,
            sequraPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SequraPayments? = nil,
            stripeBalance: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.StripeBalance? = nil,
            sunbitPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SunbitPayments? = nil,
            swishPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.SwishPayments? = nil,
            twintPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.TwintPayments? = nil,
            usBankTransferPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.UsBankTransferPayments? = nil,
            weroPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.WeroPayments? = nil,
            zipPayments: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities.ZipPayments? = nil
        ) {
            self.achDebitPayments = achDebitPayments
            self.acssDebitPayments = acssDebitPayments
            self.affirmPayments = affirmPayments
            self.afterpayClearpayPayments = afterpayClearpayPayments
            self.almaPayments = almaPayments
            self.amazonPayPayments = amazonPayPayments
            self.auBecsDebitPayments = auBecsDebitPayments
            self.bacsDebitPayments = bacsDebitPayments
            self.bancontactPayments = bancontactPayments
            self.billiePayments = billiePayments
            self.blikPayments = blikPayments
            self.blikRecurringPayments = blikRecurringPayments
            self.boletoPayments = boletoPayments
            self.cardPayments = cardPayments
            self.cartesBancairesPayments = cartesBancairesPayments
            self.cashappPayments = cashappPayments
            self.epsPayments = epsPayments
            self.fpxPayments = fpxPayments
            self.gbBankTransferPayments = gbBankTransferPayments
            self.grabpayPayments = grabpayPayments
            self.idealPayments = idealPayments
            self.jcbPayments = jcbPayments
            self.jpBankTransferPayments = jpBankTransferPayments
            self.kakaoPayPayments = kakaoPayPayments
            self.klarnaPayments = klarnaPayments
            self.konbiniPayments = konbiniPayments
            self.krCardPayments = krCardPayments
            self.linkPayments = linkPayments
            self.mbWayPayments = mbWayPayments
            self.mobilepayPayments = mobilepayPayments
            self.multibancoPayments = multibancoPayments
            self.mxBankTransferPayments = mxBankTransferPayments
            self.naverPayPayments = naverPayPayments
            self.nzBankAccountBecsDebitPayments = nzBankAccountBecsDebitPayments
            self.oxxoPayments = oxxoPayments
            self.p24Payments = p24Payments
            self.payByBankPayments = payByBankPayments
            self.paycoPayments = paycoPayments
            self.paynowPayments = paynowPayments
            self.paypayPayments = paypayPayments
            self.pixPayments = pixPayments
            self.promptpayPayments = promptpayPayments
            self.revolutPayPayments = revolutPayPayments
            self.samsungPayPayments = samsungPayPayments
            self.satispayPayments = satispayPayments
            self.sepaBankTransferPayments = sepaBankTransferPayments
            self.sepaDebitPayments = sepaDebitPayments
            self.sequraPayments = sequraPayments
            self.stripeBalance = stripeBalance
            self.sunbitPayments = sunbitPayments
            self.swishPayments = swishPayments
            self.twintPayments = twintPayments
            self.usBankTransferPayments = usBankTransferPayments
            self.weroPayments = weroPayments
            self.zipPayments = zipPayments
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardPayments: Hashable, Sendable, JSON.Coded {
        public var declineOn: Stripe.V2CoreAccount.Configuration.Merchant.CardPayments.DeclineOn?

        public init(declineOn: Stripe.V2CoreAccount.Configuration.Merchant.CardPayments.DeclineOn? = nil) {
            self.declineOn = declineOn
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KonbiniPayments: Hashable, Sendable, JSON.Coded {
        public var additionalMaterial: String?
        public var support: Stripe.V2CoreAccount.Configuration.Merchant.KonbiniPayments.Support?

        public init(additionalMaterial: String? = nil, support: Stripe.V2CoreAccount.Configuration.Merchant.KonbiniPayments.Support? = nil) {
            self.additionalMaterial = additionalMaterial
            self.support = support
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaypayPayments: Hashable, Sendable, JSON.Coded {
        public var additionalFiles: [String]
        public var goodsType: Stripe.V2CoreAccount.Configuration.Merchant.PaypayPayments.GoodsType?
        public var site: Stripe.V2CoreAccount.Configuration.Merchant.PaypayPayments.Site?
        public var specifiedCommercialTransactionsActUrl: String?

        public init(
            additionalFiles: [String],
            goodsType: Stripe.V2CoreAccount.Configuration.Merchant.PaypayPayments.GoodsType? = nil,
            site: Stripe.V2CoreAccount.Configuration.Merchant.PaypayPayments.Site? = nil,
            specifiedCommercialTransactionsActUrl: String? = nil
        ) {
            self.additionalFiles = additionalFiles
            self.goodsType = goodsType
            self.site = site
            self.specifiedCommercialTransactionsActUrl = specifiedCommercialTransactionsActUrl
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptStatementDescriptor: Hashable, Sendable, JSON.Coded {
        public var kana: Stripe.V2CoreAccount.Configuration.Merchant.ScriptStatementDescriptor.Kana?
        public var kanji: Stripe.V2CoreAccount.Configuration.Merchant.ScriptStatementDescriptor.Kanji?

        public init(
            kana: Stripe.V2CoreAccount.Configuration.Merchant.ScriptStatementDescriptor.Kana? = nil,
            kanji: Stripe.V2CoreAccount.Configuration.Merchant.ScriptStatementDescriptor.Kanji? = nil
        ) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SepaDebitPayments: Hashable, Sendable, JSON.Coded {
        public var creditorId: String?

        public init(creditorId: String? = nil) {
            self.creditorId = creditorId
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatementDescriptor: Hashable, Sendable, JSON.Coded {
        public var descriptor: String?
        public var prefix: String?

        public init(descriptor: String? = nil, prefix: String? = nil) {
            self.descriptor = descriptor
            self.prefix = prefix
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Merchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Support: Hashable, Sendable, JSON.Coded {
        public var address: Stripe.V2CoreAccount.Configuration.Merchant.Support.Address?
        public var email: String?
        public var phone: String?
        public var url: String?

        public init(address: Stripe.V2CoreAccount.Configuration.Merchant.Support.Address? = nil, email: String? = nil, phone: String? = nil, url: String? = nil) {
            self.address = address
            self.email = email
            self.phone = phone
            self.url = url
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Ach.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Ach.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Ach.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Ach.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Ach.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Ach {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Ach {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Ach.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Ach.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Ach.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Ach.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fedwire.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fedwire.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fedwire.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fedwire.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fedwire.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fedwire {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fedwire {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fedwire.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fedwire.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fedwire.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fedwire.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fps.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fps.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fps.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fps.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fps.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fps {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fps.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fps.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fps.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fps.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Local.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Local.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Local.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Local.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Local.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Local {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Local {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Local.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Local.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Local.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Local.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Rtp.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Rtp.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Rtp.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Rtp.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Rtp.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Rtp {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Rtp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Rtp.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Rtp.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Rtp.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Rtp.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Sepa.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Sepa.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Sepa.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Sepa.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Sepa.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Sepa {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Sepa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Sepa.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Sepa.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Sepa.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Sepa.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ach: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Ach.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Ach.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Ach.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Ach.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fedwire: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fedwire.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fedwire.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fedwire.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fedwire.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fps: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fps.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fps.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fps.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fps.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Local: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Local.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Local.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Local.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Local.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rtp: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Rtp.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Rtp.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Rtp.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Rtp.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sepa: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Sepa.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Sepa.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Sepa.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Sepa.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SepaInstant: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SwiftValue: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.Cards.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.Cards.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.Cards.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.Cards.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.Cards.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.Cards {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.Cards {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.Cards.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.Cards.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.Cards.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.Cards.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.Payouts.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.Payouts.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.Payouts.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.Payouts.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.Payouts.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.Payouts {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.Payouts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.Payouts.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.Payouts.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.Payouts.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.Payouts.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "restricted": .restricted
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .restricted: "restricted"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers.StatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "determining_status": .determiningStatus
            case "rejected_fraud": .rejectedFraud
            case "rejected_incomplete_verification": .rejectedIncompleteVerification
            case "rejected_listed": .rejectedListed
            case "rejected_other": .rejectedOther
            case "rejected_platform_fraud": .rejectedPlatformFraud
            case "rejected_platform_other": .rejectedPlatformOther
            case "rejected_platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected_terms_of_service": .rejectedTermsOfService
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_other": .restrictedOther
            case "unsupported_business": .unsupportedBusiness
            case "unsupported_country": .unsupportedCountry
            case "unsupported_entity_type": .unsupportedEntityType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .determiningStatus: "determining_status"
        case .rejectedFraud: "rejected_fraud"
        case .rejectedIncompleteVerification: "rejected_incomplete_verification"
        case .rejectedListed: "rejected_listed"
        case .rejectedOther: "rejected_other"
        case .rejectedPlatformFraud: "rejected_platform_fraud"
        case .rejectedPlatformOther: "rejected_platform_other"
        case .rejectedPlatformTermsOfService: "rejected_platform_terms_of_service"
        case .rejectedTermsOfService: "rejected_terms_of_service"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedOther: "restricted_other"
        case .unsupportedBusiness: "unsupported_business"
        case .unsupportedCountry: "unsupported_country"
        case .unsupportedEntityType: "unsupported_entity_type"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers.StatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "no_resolution": .noResolution
            case "provide_info": .provideInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .noResolution: "no_resolution"
        case .provideInfo: "provide_info"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers.StatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case determiningStatus
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedOther
        case unsupportedBusiness
        case unsupportedCountry
        case unsupportedEntityType
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers.StatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case noResolution
        case provideInfo
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case restricted
        case unsupported
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers.StatusDetails.Code
        public var resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers.StatusDetails.Resolution

        public init(
            code: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers.StatusDetails.Code,
            resolution: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers.StatusDetails.Resolution
        ) {
            self.code = code
            self.resolution = resolution
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payouts: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.Payouts.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.Payouts.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.Payouts.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.Payouts.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StripeTransfers: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers.StatusDetails]

        public init(
            status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers.Status,
            statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers.StatusDetails]
        ) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccounts: Hashable, Sendable, JSON.Coded {
        public var ach: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Ach?
        public var fedwire: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fedwire?
        public var fps: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fps?
        public var local: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Local?
        public var rtp: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Rtp?
        public var sepa: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Sepa?
        public var sepaInstant: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant?
        public var swift: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue?

        public init(
            ach: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Ach? = nil,
            fedwire: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fedwire? = nil,
            fps: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Fps? = nil,
            local: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Local? = nil,
            rtp: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Rtp? = nil,
            sepa: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.Sepa? = nil,
            sepaInstant: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SepaInstant? = nil,
            swift: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts.SwiftValue? = nil
        ) {
            self.ach = ach
            self.fedwire = fedwire
            self.fps = fps
            self.local = local
            self.rtp = rtp
            self.sepa = sepa
            self.sepaInstant = sepaInstant
            self.swift = swift
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cards: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.Cards.Status
        public var statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.Cards.StatusDetails]

        public init(status: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.Cards.Status, statusDetails: [Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.Cards.StatusDetails]) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient.Capabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StripeBalance: Hashable, Sendable, JSON.Coded {
        public var payouts: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.Payouts?
        public var stripeTransfers: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers?

        public init(
            payouts: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.Payouts? = nil,
            stripeTransfers: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance.StripeTransfers? = nil
        ) {
            self.payouts = payouts
            self.stripeTransfers = stripeTransfers
        }
    }
}

extension Stripe.V2CoreAccount.Configuration.Recipient {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        public var bankAccounts: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts?
        public var cards: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.Cards?
        public var stripeBalance: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance?

        public init(
            bankAccounts: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.BankAccounts? = nil,
            cards: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.Cards? = nil,
            stripeBalance: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities.StripeBalance? = nil
        ) {
            self.bankAccounts = bankAccounts
            self.cards = cards
            self.stripeBalance = stripeBalance
        }
    }
}

extension Stripe.V2CoreAccount.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Customer: Hashable, Sendable, JSON.Coded {
        public var applied: Bool
        public var automaticIndirectTax: Stripe.V2CoreAccount.Configuration.Customer.AutomaticIndirectTax?
        public var billing: Stripe.V2CoreAccount.Configuration.Customer.Billing?
        public var capabilities: Stripe.V2CoreAccount.Configuration.Customer.Capabilities?
        public var shipping: Stripe.V2CoreAccount.Configuration.Customer.Shipping?
        public var testClock: String?

        public init(
            applied: Bool,
            automaticIndirectTax: Stripe.V2CoreAccount.Configuration.Customer.AutomaticIndirectTax? = nil,
            billing: Stripe.V2CoreAccount.Configuration.Customer.Billing? = nil,
            capabilities: Stripe.V2CoreAccount.Configuration.Customer.Capabilities? = nil,
            shipping: Stripe.V2CoreAccount.Configuration.Customer.Shipping? = nil,
            testClock: String? = nil
        ) {
            self.applied = applied
            self.automaticIndirectTax = automaticIndirectTax
            self.billing = billing
            self.capabilities = capabilities
            self.shipping = shipping
            self.testClock = testClock
        }
    }
}

extension Stripe.V2CoreAccount.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Merchant: Hashable, Sendable, JSON.Coded {
        public var applied: Bool
        public var bacsDebitPayments: Stripe.V2CoreAccount.Configuration.Merchant.BacsDebitPayments?
        public var branding: Stripe.V2CoreAccount.Configuration.Merchant.Branding?
        public var capabilities: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities?
        public var cardPayments: Stripe.V2CoreAccount.Configuration.Merchant.CardPayments?
        public var konbiniPayments: Stripe.V2CoreAccount.Configuration.Merchant.KonbiniPayments?
        public var mcc: String?
        public var paypayPayments: Stripe.V2CoreAccount.Configuration.Merchant.PaypayPayments?
        public var scriptStatementDescriptor: Stripe.V2CoreAccount.Configuration.Merchant.ScriptStatementDescriptor?
        public var sepaDebitPayments: Stripe.V2CoreAccount.Configuration.Merchant.SepaDebitPayments?
        public var statementDescriptor: Stripe.V2CoreAccount.Configuration.Merchant.StatementDescriptor?
        public var support: Stripe.V2CoreAccount.Configuration.Merchant.Support?

        @inline(never)
        public init(
            applied: Bool,
            bacsDebitPayments: Stripe.V2CoreAccount.Configuration.Merchant.BacsDebitPayments? = nil,
            branding: Stripe.V2CoreAccount.Configuration.Merchant.Branding? = nil,
            capabilities: Stripe.V2CoreAccount.Configuration.Merchant.Capabilities? = nil,
            cardPayments: Stripe.V2CoreAccount.Configuration.Merchant.CardPayments? = nil,
            konbiniPayments: Stripe.V2CoreAccount.Configuration.Merchant.KonbiniPayments? = nil,
            mcc: String? = nil,
            paypayPayments: Stripe.V2CoreAccount.Configuration.Merchant.PaypayPayments? = nil,
            scriptStatementDescriptor: Stripe.V2CoreAccount.Configuration.Merchant.ScriptStatementDescriptor? = nil,
            sepaDebitPayments: Stripe.V2CoreAccount.Configuration.Merchant.SepaDebitPayments? = nil,
            statementDescriptor: Stripe.V2CoreAccount.Configuration.Merchant.StatementDescriptor? = nil,
            support: Stripe.V2CoreAccount.Configuration.Merchant.Support? = nil
        ) {
            self.applied = applied
            self.bacsDebitPayments = bacsDebitPayments
            self.branding = branding
            self.capabilities = capabilities
            self.cardPayments = cardPayments
            self.konbiniPayments = konbiniPayments
            self.mcc = mcc
            self.paypayPayments = paypayPayments
            self.scriptStatementDescriptor = scriptStatementDescriptor
            self.sepaDebitPayments = sepaDebitPayments
            self.statementDescriptor = statementDescriptor
            self.support = support
        }
    }
}

extension Stripe.V2CoreAccount.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recipient: Hashable, Sendable, JSON.Coded {
        public var applied: Bool
        public var capabilities: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities?

        public init(applied: Bool, capabilities: Stripe.V2CoreAccount.Configuration.Recipient.Capabilities? = nil) {
            self.applied = applied
            self.capabilities = capabilities
        }
    }
}

extension Stripe.V2CoreAccount.Dashboard {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "express": .express
            case "full": .full
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .express: "express"
        case .full: "full"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Defaults.Locales {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ar-SA": .arSa
            case "bg": .bg
            case "bg-BG": .bgBg
            case "cs": .cs
            case "cs-CZ": .csCz
            case "da": .da
            case "da-DK": .daDk
            case "de": .de
            case "de-DE": .deDe
            case "el": .el
            case "el-GR": .elGr
            case "en": .en
            case "en-AU": .enAu
            case "en-CA": .enCa
            case "en-GB": .enGb
            case "en-IE": .enIe
            case "en-IN": .enIn
            case "en-NZ": .enNz
            case "en-SG": .enSg
            case "en-US": .enUs
            case "es": .es
            case "es-419": .es419
            case "es-ES": .esEs
            case "et": .et
            case "et-EE": .etEe
            case "fi": .fi
            case "fil": .fil
            case "fil-PH": .filPh
            case "fi-FI": .fiFi
            case "fr": .fr
            case "fr-CA": .frCa
            case "fr-FR": .frFr
            case "he-IL": .heIl
            case "hr": .hr
            case "hr-HR": .hrHr
            case "hu": .hu
            case "hu-HU": .huHu
            case "id": .id
            case "id-ID": .idId
            case "it": .it
            case "it-IT": .itIt
            case "ja": .ja
            case "ja-JP": .jaJp
            case "ko": .ko
            case "ko-KR": .koKr
            case "lt": .lt
            case "lt-LT": .ltLt
            case "lv": .lv
            case "lv-LV": .lvLv
            case "ms": .ms
            case "ms-MY": .msMy
            case "mt": .mt
            case "mt-MT": .mtMt
            case "nb": .nb
            case "nb-NO": .nbNo
            case "nl": .nl
            case "nl-NL": .nlNl
            case "pl": .pl
            case "pl-PL": .plPl
            case "pt": .pt
            case "pt-BR": .ptBr
            case "pt-PT": .ptPt
            case "ro": .ro
            case "ro-RO": .roRo
            case "ru": .ru
            case "ru-RU": .ruRu
            case "sk": .sk
            case "sk-SK": .skSk
            case "sl": .sl
            case "sl-SI": .slSi
            case "sv": .sv
            case "sv-SE": .svSe
            case "th": .th
            case "th-TH": .thTh
            case "tr": .tr
            case "tr-TR": .trTr
            case "vi": .vi
            case "vi-VN": .viVn
            case "zh": .zh
            case "zh-Hans": .zhHans
            case "zh-Hant-HK": .zhHantHk
            case "zh-Hant-TW": .zhHantTw
            case "zh-HK": .zhHk
            case "zh-TW": .zhTw
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arSa: "ar-SA"
        case .bg: "bg"
        case .bgBg: "bg-BG"
        case .cs: "cs"
        case .csCz: "cs-CZ"
        case .da: "da"
        case .daDk: "da-DK"
        case .de: "de"
        case .deDe: "de-DE"
        case .el: "el"
        case .elGr: "el-GR"
        case .en: "en"
        case .enAu: "en-AU"
        case .enCa: "en-CA"
        case .enGb: "en-GB"
        case .enIe: "en-IE"
        case .enIn: "en-IN"
        case .enNz: "en-NZ"
        case .enSg: "en-SG"
        case .enUs: "en-US"
        case .es: "es"
        case .es419: "es-419"
        case .esEs: "es-ES"
        case .et: "et"
        case .etEe: "et-EE"
        case .fi: "fi"
        case .fil: "fil"
        case .filPh: "fil-PH"
        case .fiFi: "fi-FI"
        case .fr: "fr"
        case .frCa: "fr-CA"
        case .frFr: "fr-FR"
        case .heIl: "he-IL"
        case .hr: "hr"
        case .hrHr: "hr-HR"
        case .hu: "hu"
        case .huHu: "hu-HU"
        case .id: "id"
        case .idId: "id-ID"
        case .it: "it"
        case .itIt: "it-IT"
        case .ja: "ja"
        case .jaJp: "ja-JP"
        case .ko: "ko"
        case .koKr: "ko-KR"
        case .lt: "lt"
        case .ltLt: "lt-LT"
        case .lv: "lv"
        case .lvLv: "lv-LV"
        case .ms: "ms"
        case .msMy: "ms-MY"
        case .mt: "mt"
        case .mtMt: "mt-MT"
        case .nb: "nb"
        case .nbNo: "nb-NO"
        case .nl: "nl"
        case .nlNl: "nl-NL"
        case .pl: "pl"
        case .plPl: "pl-PL"
        case .pt: "pt"
        case .ptBr: "pt-BR"
        case .ptPt: "pt-PT"
        case .ro: "ro"
        case .roRo: "ro-RO"
        case .ru: "ru"
        case .ruRu: "ru-RU"
        case .sk: "sk"
        case .skSk: "sk-SK"
        case .sl: "sl"
        case .slSi: "sl-SI"
        case .sv: "sv"
        case .svSe: "sv-SE"
        case .th: "th"
        case .thTh: "th-TH"
        case .tr: "tr"
        case .trTr: "tr-TR"
        case .vi: "vi"
        case .viVn: "vi-VN"
        case .zh: "zh"
        case .zhHans: "zh-Hans"
        case .zhHantHk: "zh-Hant-HK"
        case .zhHantTw: "zh-Hant-TW"
        case .zhHk: "zh-HK"
        case .zhTw: "zh-TW"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Defaults.Responsibilities.ApplicationController {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "other": .other
            case "self": .`self`
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .other: "other"
        case .`self`: "self"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Defaults.Responsibilities.FeesCollector {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "application": .application
            case "application_custom": .applicationCustom
            case "application_express": .applicationExpress
            case "stripe": .stripe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .application: "application"
        case .applicationCustom: "application_custom"
        case .applicationExpress: "application_express"
        case .stripe: "stripe"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Defaults.Responsibilities.LossesCollector {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "application": .application
            case "stripe": .stripe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .application: "application"
        case .stripe: "stripe"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Defaults.Responsibilities.RequirementsCollector {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "application": .application
            case "stripe": .stripe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .application: "application"
        case .stripe: "stripe"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Defaults.Responsibilities {
    public enum ApplicationController: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case other
        case `self`
        case otherValue(String)
    }
}

extension Stripe.V2CoreAccount.Defaults.Responsibilities {
    public enum FeesCollector: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case application
        case applicationCustom
        case applicationExpress
        case stripe
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Defaults.Responsibilities {
    public enum LossesCollector: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case application
        case stripe
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Defaults.Responsibilities {
    public enum RequirementsCollector: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case application
        case stripe
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Defaults {
    public enum Locales: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arSa
        case bg
        case bgBg
        case cs
        case csCz
        case da
        case daDk
        case de
        case deDe
        case el
        case elGr
        case en
        case enAu
        case enCa
        case enGb
        case enIe
        case enIn
        case enNz
        case enSg
        case enUs
        case es
        case es419
        case esEs
        case et
        case etEe
        case fi
        case fil
        case filPh
        case fiFi
        case fr
        case frCa
        case frFr
        case heIl
        case hr
        case hrHr
        case hu
        case huHu
        case id
        case idId
        case it
        case itIt
        case ja
        case jaJp
        case ko
        case koKr
        case lt
        case ltLt
        case lv
        case lvLv
        case ms
        case msMy
        case mt
        case mtMt
        case nb
        case nbNo
        case nl
        case nlNl
        case pl
        case plPl
        case pt
        case ptBr
        case ptPt
        case ro
        case roRo
        case ru
        case ruRu
        case sk
        case skSk
        case sl
        case slSi
        case sv
        case svSe
        case th
        case thTh
        case tr
        case trTr
        case vi
        case viVn
        case zh
        case zhHans
        case zhHantHk
        case zhHantTw
        case zhHk
        case zhTw
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Defaults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profile: Hashable, Sendable, JSON.Coded {
        public var businessUrl: String?
        public var doingBusinessAs: String?
        public var productDescription: String?

        public init(businessUrl: String? = nil, doingBusinessAs: String? = nil, productDescription: String? = nil) {
            self.businessUrl = businessUrl
            self.doingBusinessAs = doingBusinessAs
            self.productDescription = productDescription
        }
    }
}

extension Stripe.V2CoreAccount.Defaults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Responsibilities: Hashable, Sendable, JSON.Coded {
        public var requirementsCollector: Stripe.V2CoreAccount.Defaults.Responsibilities.RequirementsCollector
        public var applicationController: Stripe.V2CoreAccount.Defaults.Responsibilities.ApplicationController?
        public var feesCollector: Stripe.V2CoreAccount.Defaults.Responsibilities.FeesCollector?
        public var lossesCollector: Stripe.V2CoreAccount.Defaults.Responsibilities.LossesCollector?

        public init(
            requirementsCollector: Stripe.V2CoreAccount.Defaults.Responsibilities.RequirementsCollector,
            applicationController: Stripe.V2CoreAccount.Defaults.Responsibilities.ApplicationController? = nil,
            feesCollector: Stripe.V2CoreAccount.Defaults.Responsibilities.FeesCollector? = nil,
            lossesCollector: Stripe.V2CoreAccount.Defaults.Responsibilities.LossesCollector? = nil
        ) {
            self.requirementsCollector = requirementsCollector
            self.applicationController = applicationController
            self.feesCollector = feesCollector
            self.lossesCollector = lossesCollector
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options.Entries.AwaitingActionFrom {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stripe": .stripe
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stripe: "stripe"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options.Entries.Errors.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invalid_address_city_state_postal_code": .invalidAddressCityStatePostalCode
            case "invalid_address_cmra_address": .invalidAddressCmraAddress
            case "invalid_address_highway_contract_box": .invalidAddressHighwayContractBox
            case "invalid_address_private_mailbox": .invalidAddressPrivateMailbox
            case "invalid_address_registered_agent_address": .invalidAddressRegisteredAgentAddress
            case "invalid_business_profile_name": .invalidBusinessProfileName
            case "invalid_business_profile_name_denylisted": .invalidBusinessProfileNameDenylisted
            case "invalid_company_name_denylisted": .invalidCompanyNameDenylisted
            case "invalid_dob_age_over_maximum": .invalidDobAgeOverMaximum
            case "invalid_dob_age_under_18": .invalidDobAgeUnder18
            case "invalid_dob_age_under_minimum": .invalidDobAgeUnderMinimum
            case "invalid_product_description_length": .invalidProductDescriptionLength
            case "invalid_product_description_url_match": .invalidProductDescriptionUrlMatch
            case "invalid_representative_country": .invalidRepresentativeCountry
            case "invalid_statement_descriptor_business_mismatch": .invalidStatementDescriptorBusinessMismatch
            case "invalid_statement_descriptor_denylisted": .invalidStatementDescriptorDenylisted
            case "invalid_statement_descriptor_length": .invalidStatementDescriptorLength
            case "invalid_statement_descriptor_prefix_denylisted": .invalidStatementDescriptorPrefixDenylisted
            case "invalid_statement_descriptor_prefix_mismatch": .invalidStatementDescriptorPrefixMismatch
            case "invalid_street_address": .invalidStreetAddress
            case "invalid_tax_id": .invalidTaxId
            case "invalid_tax_id_format": .invalidTaxIdFormat
            case "invalid_tos_acceptance": .invalidTosAcceptance
            case "invalid_url_denylisted": .invalidUrlDenylisted
            case "invalid_url_format": .invalidUrlFormat
            case "invalid_url_website_business_information_mismatch": .invalidUrlWebsiteBusinessInformationMismatch
            case "invalid_url_website_empty": .invalidUrlWebsiteEmpty
            case "invalid_url_website_inaccessible": .invalidUrlWebsiteInaccessible
            case "invalid_url_website_inaccessible_geoblocked": .invalidUrlWebsiteInaccessibleGeoblocked
            case "invalid_url_website_inaccessible_password_protected": .invalidUrlWebsiteInaccessiblePasswordProtected
            case "invalid_url_website_incomplete": .invalidUrlWebsiteIncomplete
            case "invalid_url_website_incomplete_cancellation_policy": .invalidUrlWebsiteIncompleteCancellationPolicy
            case "invalid_url_website_incomplete_customer_service_details": .invalidUrlWebsiteIncompleteCustomerServiceDetails
            case "invalid_url_website_incomplete_legal_restrictions": .invalidUrlWebsiteIncompleteLegalRestrictions
            case "invalid_url_website_incomplete_refund_policy": .invalidUrlWebsiteIncompleteRefundPolicy
            case "invalid_url_website_incomplete_return_policy": .invalidUrlWebsiteIncompleteReturnPolicy
            case "invalid_url_website_incomplete_terms_and_conditions": .invalidUrlWebsiteIncompleteTermsAndConditions
            case "invalid_url_website_incomplete_under_construction": .invalidUrlWebsiteIncompleteUnderConstruction
            case "invalid_url_website_other": .invalidUrlWebsiteOther
            case "invalid_url_web_presence_detected": .invalidUrlWebPresenceDetected
            case "invalid_value_other": .invalidValueOther
            case "unresolvable_ip_address": .unresolvableIpAddress
            case "unresolvable_postal_code": .unresolvablePostalCode
            case "verification_directors_mismatch": .verificationDirectorsMismatch
            case "verification_document_address_mismatch": .verificationDocumentAddressMismatch
            case "verification_document_address_missing": .verificationDocumentAddressMissing
            case "verification_document_corrupt": .verificationDocumentCorrupt
            case "verification_document_country_not_supported": .verificationDocumentCountryNotSupported
            case "verification_document_directors_mismatch": .verificationDocumentDirectorsMismatch
            case "verification_document_dob_mismatch": .verificationDocumentDobMismatch
            case "verification_document_duplicate_type": .verificationDocumentDuplicateType
            case "verification_document_expired": .verificationDocumentExpired
            case "verification_document_failed_copy": .verificationDocumentFailedCopy
            case "verification_document_failed_greyscale": .verificationDocumentFailedGreyscale
            case "verification_document_failed_other": .verificationDocumentFailedOther
            case "verification_document_failed_test_mode": .verificationDocumentFailedTestMode
            case "verification_document_fraudulent": .verificationDocumentFraudulent
            case "verification_document_id_number_mismatch": .verificationDocumentIdNumberMismatch
            case "verification_document_id_number_missing": .verificationDocumentIdNumberMissing
            case "verification_document_incomplete": .verificationDocumentIncomplete
            case "verification_document_invalid": .verificationDocumentInvalid
            case "verification_document_issue_or_expiry_date_missing": .verificationDocumentIssueOrExpiryDateMissing
            case "verification_document_manipulated": .verificationDocumentManipulated
            case "verification_document_missing_back": .verificationDocumentMissingBack
            case "verification_document_missing_front": .verificationDocumentMissingFront
            case "verification_document_name_mismatch": .verificationDocumentNameMismatch
            case "verification_document_name_missing": .verificationDocumentNameMissing
            case "verification_document_nationality_mismatch": .verificationDocumentNationalityMismatch
            case "verification_document_not_readable": .verificationDocumentNotReadable
            case "verification_document_not_signed": .verificationDocumentNotSigned
            case "verification_document_not_uploaded": .verificationDocumentNotUploaded
            case "verification_document_photo_mismatch": .verificationDocumentPhotoMismatch
            case "verification_document_too_large": .verificationDocumentTooLarge
            case "verification_document_type_not_supported": .verificationDocumentTypeNotSupported
            case "verification_extraneous_directors": .verificationExtraneousDirectors
            case "verification_failed_address_match": .verificationFailedAddressMatch
            case "verification_failed_business_iec_number": .verificationFailedBusinessIecNumber
            case "verification_failed_document_match": .verificationFailedDocumentMatch
            case "verification_failed_id_number_match": .verificationFailedIdNumberMatch
            case "verification_failed_keyed_identity": .verificationFailedKeyedIdentity
            case "verification_failed_keyed_match": .verificationFailedKeyedMatch
            case "verification_failed_name_match": .verificationFailedNameMatch
            case "verification_failed_other": .verificationFailedOther
            case "verification_failed_representative_authority": .verificationFailedRepresentativeAuthority
            case "verification_failed_residential_address": .verificationFailedResidentialAddress
            case "verification_failed_tax_id_match": .verificationFailedTaxIdMatch
            case "verification_failed_tax_id_not_issued": .verificationFailedTaxIdNotIssued
            case "verification_missing_directors": .verificationMissingDirectors
            case "verification_missing_executives": .verificationMissingExecutives
            case "verification_missing_owners": .verificationMissingOwners
            case "verification_requires_additional_memorandum_of_associations": .verificationRequiresAdditionalMemorandumOfAssociations
            case "verification_requires_additional_proof_of_registration": .verificationRequiresAdditionalProofOfRegistration
            case "verification_selfie_document_missing_photo": .verificationSelfieDocumentMissingPhoto
            case "verification_selfie_face_mismatch": .verificationSelfieFaceMismatch
            case "verification_selfie_manipulated": .verificationSelfieManipulated
            case "verification_selfie_unverified_other": .verificationSelfieUnverifiedOther
            case "verification_supportability": .verificationSupportability
            case "verification_token_stale": .verificationTokenStale
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalidAddressCityStatePostalCode: "invalid_address_city_state_postal_code"
        case .invalidAddressCmraAddress: "invalid_address_cmra_address"
        case .invalidAddressHighwayContractBox: "invalid_address_highway_contract_box"
        case .invalidAddressPrivateMailbox: "invalid_address_private_mailbox"
        case .invalidAddressRegisteredAgentAddress: "invalid_address_registered_agent_address"
        case .invalidBusinessProfileName: "invalid_business_profile_name"
        case .invalidBusinessProfileNameDenylisted: "invalid_business_profile_name_denylisted"
        case .invalidCompanyNameDenylisted: "invalid_company_name_denylisted"
        case .invalidDobAgeOverMaximum: "invalid_dob_age_over_maximum"
        case .invalidDobAgeUnder18: "invalid_dob_age_under_18"
        case .invalidDobAgeUnderMinimum: "invalid_dob_age_under_minimum"
        case .invalidProductDescriptionLength: "invalid_product_description_length"
        case .invalidProductDescriptionUrlMatch: "invalid_product_description_url_match"
        case .invalidRepresentativeCountry: "invalid_representative_country"
        case .invalidStatementDescriptorBusinessMismatch: "invalid_statement_descriptor_business_mismatch"
        case .invalidStatementDescriptorDenylisted: "invalid_statement_descriptor_denylisted"
        case .invalidStatementDescriptorLength: "invalid_statement_descriptor_length"
        case .invalidStatementDescriptorPrefixDenylisted: "invalid_statement_descriptor_prefix_denylisted"
        case .invalidStatementDescriptorPrefixMismatch: "invalid_statement_descriptor_prefix_mismatch"
        case .invalidStreetAddress: "invalid_street_address"
        case .invalidTaxId: "invalid_tax_id"
        case .invalidTaxIdFormat: "invalid_tax_id_format"
        case .invalidTosAcceptance: "invalid_tos_acceptance"
        case .invalidUrlDenylisted: "invalid_url_denylisted"
        case .invalidUrlFormat: "invalid_url_format"
        case .invalidUrlWebsiteBusinessInformationMismatch: "invalid_url_website_business_information_mismatch"
        case .invalidUrlWebsiteEmpty: "invalid_url_website_empty"
        case .invalidUrlWebsiteInaccessible: "invalid_url_website_inaccessible"
        case .invalidUrlWebsiteInaccessibleGeoblocked: "invalid_url_website_inaccessible_geoblocked"
        case .invalidUrlWebsiteInaccessiblePasswordProtected: "invalid_url_website_inaccessible_password_protected"
        case .invalidUrlWebsiteIncomplete: "invalid_url_website_incomplete"
        case .invalidUrlWebsiteIncompleteCancellationPolicy: "invalid_url_website_incomplete_cancellation_policy"
        case .invalidUrlWebsiteIncompleteCustomerServiceDetails: "invalid_url_website_incomplete_customer_service_details"
        case .invalidUrlWebsiteIncompleteLegalRestrictions: "invalid_url_website_incomplete_legal_restrictions"
        case .invalidUrlWebsiteIncompleteRefundPolicy: "invalid_url_website_incomplete_refund_policy"
        case .invalidUrlWebsiteIncompleteReturnPolicy: "invalid_url_website_incomplete_return_policy"
        case .invalidUrlWebsiteIncompleteTermsAndConditions: "invalid_url_website_incomplete_terms_and_conditions"
        case .invalidUrlWebsiteIncompleteUnderConstruction: "invalid_url_website_incomplete_under_construction"
        case .invalidUrlWebsiteOther: "invalid_url_website_other"
        case .invalidUrlWebPresenceDetected: "invalid_url_web_presence_detected"
        case .invalidValueOther: "invalid_value_other"
        case .unresolvableIpAddress: "unresolvable_ip_address"
        case .unresolvablePostalCode: "unresolvable_postal_code"
        case .verificationDirectorsMismatch: "verification_directors_mismatch"
        case .verificationDocumentAddressMismatch: "verification_document_address_mismatch"
        case .verificationDocumentAddressMissing: "verification_document_address_missing"
        case .verificationDocumentCorrupt: "verification_document_corrupt"
        case .verificationDocumentCountryNotSupported: "verification_document_country_not_supported"
        case .verificationDocumentDirectorsMismatch: "verification_document_directors_mismatch"
        case .verificationDocumentDobMismatch: "verification_document_dob_mismatch"
        case .verificationDocumentDuplicateType: "verification_document_duplicate_type"
        case .verificationDocumentExpired: "verification_document_expired"
        case .verificationDocumentFailedCopy: "verification_document_failed_copy"
        case .verificationDocumentFailedGreyscale: "verification_document_failed_greyscale"
        case .verificationDocumentFailedOther: "verification_document_failed_other"
        case .verificationDocumentFailedTestMode: "verification_document_failed_test_mode"
        case .verificationDocumentFraudulent: "verification_document_fraudulent"
        case .verificationDocumentIdNumberMismatch: "verification_document_id_number_mismatch"
        case .verificationDocumentIdNumberMissing: "verification_document_id_number_missing"
        case .verificationDocumentIncomplete: "verification_document_incomplete"
        case .verificationDocumentInvalid: "verification_document_invalid"
        case .verificationDocumentIssueOrExpiryDateMissing: "verification_document_issue_or_expiry_date_missing"
        case .verificationDocumentManipulated: "verification_document_manipulated"
        case .verificationDocumentMissingBack: "verification_document_missing_back"
        case .verificationDocumentMissingFront: "verification_document_missing_front"
        case .verificationDocumentNameMismatch: "verification_document_name_mismatch"
        case .verificationDocumentNameMissing: "verification_document_name_missing"
        case .verificationDocumentNationalityMismatch: "verification_document_nationality_mismatch"
        case .verificationDocumentNotReadable: "verification_document_not_readable"
        case .verificationDocumentNotSigned: "verification_document_not_signed"
        case .verificationDocumentNotUploaded: "verification_document_not_uploaded"
        case .verificationDocumentPhotoMismatch: "verification_document_photo_mismatch"
        case .verificationDocumentTooLarge: "verification_document_too_large"
        case .verificationDocumentTypeNotSupported: "verification_document_type_not_supported"
        case .verificationExtraneousDirectors: "verification_extraneous_directors"
        case .verificationFailedAddressMatch: "verification_failed_address_match"
        case .verificationFailedBusinessIecNumber: "verification_failed_business_iec_number"
        case .verificationFailedDocumentMatch: "verification_failed_document_match"
        case .verificationFailedIdNumberMatch: "verification_failed_id_number_match"
        case .verificationFailedKeyedIdentity: "verification_failed_keyed_identity"
        case .verificationFailedKeyedMatch: "verification_failed_keyed_match"
        case .verificationFailedNameMatch: "verification_failed_name_match"
        case .verificationFailedOther: "verification_failed_other"
        case .verificationFailedRepresentativeAuthority: "verification_failed_representative_authority"
        case .verificationFailedResidentialAddress: "verification_failed_residential_address"
        case .verificationFailedTaxIdMatch: "verification_failed_tax_id_match"
        case .verificationFailedTaxIdNotIssued: "verification_failed_tax_id_not_issued"
        case .verificationMissingDirectors: "verification_missing_directors"
        case .verificationMissingExecutives: "verification_missing_executives"
        case .verificationMissingOwners: "verification_missing_owners"
        case .verificationRequiresAdditionalMemorandumOfAssociations: "verification_requires_additional_memorandum_of_associations"
        case .verificationRequiresAdditionalProofOfRegistration: "verification_requires_additional_proof_of_registration"
        case .verificationSelfieDocumentMissingPhoto: "verification_selfie_document_missing_photo"
        case .verificationSelfieFaceMismatch: "verification_selfie_face_mismatch"
        case .verificationSelfieManipulated: "verification_selfie_manipulated"
        case .verificationSelfieUnverifiedOther: "verification_selfie_unverified_other"
        case .verificationSupportability: "verification_supportability"
        case .verificationTokenStale: "verification_token_stale"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options.Entries.Errors {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalidAddressCityStatePostalCode
        case invalidAddressCmraAddress
        case invalidAddressHighwayContractBox
        case invalidAddressPrivateMailbox
        case invalidAddressRegisteredAgentAddress
        case invalidBusinessProfileName
        case invalidBusinessProfileNameDenylisted
        case invalidCompanyNameDenylisted
        case invalidDobAgeOverMaximum
        case invalidDobAgeUnder18
        case invalidDobAgeUnderMinimum
        case invalidProductDescriptionLength
        case invalidProductDescriptionUrlMatch
        case invalidRepresentativeCountry
        case invalidStatementDescriptorBusinessMismatch
        case invalidStatementDescriptorDenylisted
        case invalidStatementDescriptorLength
        case invalidStatementDescriptorPrefixDenylisted
        case invalidStatementDescriptorPrefixMismatch
        case invalidStreetAddress
        case invalidTaxId
        case invalidTaxIdFormat
        case invalidTosAcceptance
        case invalidUrlDenylisted
        case invalidUrlFormat
        case invalidUrlWebsiteBusinessInformationMismatch
        case invalidUrlWebsiteEmpty
        case invalidUrlWebsiteInaccessible
        case invalidUrlWebsiteInaccessibleGeoblocked
        case invalidUrlWebsiteInaccessiblePasswordProtected
        case invalidUrlWebsiteIncomplete
        case invalidUrlWebsiteIncompleteCancellationPolicy
        case invalidUrlWebsiteIncompleteCustomerServiceDetails
        case invalidUrlWebsiteIncompleteLegalRestrictions
        case invalidUrlWebsiteIncompleteRefundPolicy
        case invalidUrlWebsiteIncompleteReturnPolicy
        case invalidUrlWebsiteIncompleteTermsAndConditions
        case invalidUrlWebsiteIncompleteUnderConstruction
        case invalidUrlWebsiteOther
        case invalidUrlWebPresenceDetected
        case invalidValueOther
        case unresolvableIpAddress
        case unresolvablePostalCode
        case verificationDirectorsMismatch
        case verificationDocumentAddressMismatch
        case verificationDocumentAddressMissing
        case verificationDocumentCorrupt
        case verificationDocumentCountryNotSupported
        case verificationDocumentDirectorsMismatch
        case verificationDocumentDobMismatch
        case verificationDocumentDuplicateType
        case verificationDocumentExpired
        case verificationDocumentFailedCopy
        case verificationDocumentFailedGreyscale
        case verificationDocumentFailedOther
        case verificationDocumentFailedTestMode
        case verificationDocumentFraudulent
        case verificationDocumentIdNumberMismatch
        case verificationDocumentIdNumberMissing
        case verificationDocumentIncomplete
        case verificationDocumentInvalid
        case verificationDocumentIssueOrExpiryDateMissing
        case verificationDocumentManipulated
        case verificationDocumentMissingBack
        case verificationDocumentMissingFront
        case verificationDocumentNameMismatch
        case verificationDocumentNameMissing
        case verificationDocumentNationalityMismatch
        case verificationDocumentNotReadable
        case verificationDocumentNotSigned
        case verificationDocumentNotUploaded
        case verificationDocumentPhotoMismatch
        case verificationDocumentTooLarge
        case verificationDocumentTypeNotSupported
        case verificationExtraneousDirectors
        case verificationFailedAddressMatch
        case verificationFailedBusinessIecNumber
        case verificationFailedDocumentMatch
        case verificationFailedIdNumberMatch
        case verificationFailedKeyedIdentity
        case verificationFailedKeyedMatch
        case verificationFailedNameMatch
        case verificationFailedOther
        case verificationFailedRepresentativeAuthority
        case verificationFailedResidentialAddress
        case verificationFailedTaxIdMatch
        case verificationFailedTaxIdNotIssued
        case verificationMissingDirectors
        case verificationMissingExecutives
        case verificationMissingOwners
        case verificationRequiresAdditionalMemorandumOfAssociations
        case verificationRequiresAdditionalProofOfRegistration
        case verificationSelfieDocumentMissingPhoto
        case verificationSelfieFaceMismatch
        case verificationSelfieManipulated
        case verificationSelfieUnverifiedOther
        case verificationSupportability
        case verificationTokenStale
        case other(String)
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options.Entries.Reference.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inquiry": .inquiry
            case "payment_method": .paymentMethod
            case "person": .person
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inquiry: "inquiry"
        case .paymentMethod: "payment_method"
        case .person: "person"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options.Entries.Reference {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inquiry
        case paymentMethod
        case person
        case other(String)
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options.Entries {
    public enum AwaitingActionFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stripe
        case user
        case other(String)
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options.Entries.Errors.Code
        public var description: String

        public init(code: Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options.Entries.Errors.Code, description: String) {
            self.code = code
            self.description = description
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reference: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options.Entries.Reference.TypeValue
        public var inquiry: String?
        public var resource: String?

        public init(type: Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options.Entries.Reference.TypeValue, inquiry: String? = nil, resource: String? = nil) {
            self.type = type
            self.inquiry = inquiry
            self.resource = resource
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entries: Hashable, Sendable, JSON.Coded {
        public var awaitingActionFrom: Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options.Entries.AwaitingActionFrom
        public var description: String
        public var errors: [Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options.Entries.Errors]
        public var reference: Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options.Entries.Reference?

        public init(
            awaitingActionFrom: Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options.Entries.AwaitingActionFrom,
            description: String,
            errors: [Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options.Entries.Errors],
            reference: Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options.Entries.Reference? = nil
        ) {
            self.awaitingActionFrom = awaitingActionFrom
            self.description = description
            self.errors = errors
            self.reference = reference
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Alternatives.OriginalEntries.Reference.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inquiry": .inquiry
            case "payment_method": .paymentMethod
            case "person": .person
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inquiry: "inquiry"
        case .paymentMethod: "payment_method"
        case .person: "person"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Alternatives.OriginalEntries.Reference {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inquiry
        case paymentMethod
        case person
        case other(String)
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Alternatives.OriginalEntries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reference: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.V2CoreAccount.FutureRequirements.Alternatives.OriginalEntries.Reference.TypeValue
        public var inquiry: String?
        public var resource: String?

        public init(type: Stripe.V2CoreAccount.FutureRequirements.Alternatives.OriginalEntries.Reference.TypeValue, inquiry: String? = nil, resource: String? = nil) {
            self.type = type
            self.inquiry = inquiry
            self.resource = resource
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Alternatives {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var entries: [Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options.Entries]

        public init(entries: [Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options.Entries]) {
            self.entries = entries
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Alternatives {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OriginalEntries: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var reference: Stripe.V2CoreAccount.FutureRequirements.Alternatives.OriginalEntries.Reference?

        public init(description: String, reference: Stripe.V2CoreAccount.FutureRequirements.Alternatives.OriginalEntries.Reference? = nil) {
            self.description = description
            self.reference = reference
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries.AwaitingActionFrom {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stripe": .stripe
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stripe: "stripe"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries.Errors.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invalid_address_city_state_postal_code": .invalidAddressCityStatePostalCode
            case "invalid_address_cmra_address": .invalidAddressCmraAddress
            case "invalid_address_highway_contract_box": .invalidAddressHighwayContractBox
            case "invalid_address_private_mailbox": .invalidAddressPrivateMailbox
            case "invalid_address_registered_agent_address": .invalidAddressRegisteredAgentAddress
            case "invalid_business_profile_name": .invalidBusinessProfileName
            case "invalid_business_profile_name_denylisted": .invalidBusinessProfileNameDenylisted
            case "invalid_company_name_denylisted": .invalidCompanyNameDenylisted
            case "invalid_dob_age_over_maximum": .invalidDobAgeOverMaximum
            case "invalid_dob_age_under_18": .invalidDobAgeUnder18
            case "invalid_dob_age_under_minimum": .invalidDobAgeUnderMinimum
            case "invalid_product_description_length": .invalidProductDescriptionLength
            case "invalid_product_description_url_match": .invalidProductDescriptionUrlMatch
            case "invalid_representative_country": .invalidRepresentativeCountry
            case "invalid_statement_descriptor_business_mismatch": .invalidStatementDescriptorBusinessMismatch
            case "invalid_statement_descriptor_denylisted": .invalidStatementDescriptorDenylisted
            case "invalid_statement_descriptor_length": .invalidStatementDescriptorLength
            case "invalid_statement_descriptor_prefix_denylisted": .invalidStatementDescriptorPrefixDenylisted
            case "invalid_statement_descriptor_prefix_mismatch": .invalidStatementDescriptorPrefixMismatch
            case "invalid_street_address": .invalidStreetAddress
            case "invalid_tax_id": .invalidTaxId
            case "invalid_tax_id_format": .invalidTaxIdFormat
            case "invalid_tos_acceptance": .invalidTosAcceptance
            case "invalid_url_denylisted": .invalidUrlDenylisted
            case "invalid_url_format": .invalidUrlFormat
            case "invalid_url_website_business_information_mismatch": .invalidUrlWebsiteBusinessInformationMismatch
            case "invalid_url_website_empty": .invalidUrlWebsiteEmpty
            case "invalid_url_website_inaccessible": .invalidUrlWebsiteInaccessible
            case "invalid_url_website_inaccessible_geoblocked": .invalidUrlWebsiteInaccessibleGeoblocked
            case "invalid_url_website_inaccessible_password_protected": .invalidUrlWebsiteInaccessiblePasswordProtected
            case "invalid_url_website_incomplete": .invalidUrlWebsiteIncomplete
            case "invalid_url_website_incomplete_cancellation_policy": .invalidUrlWebsiteIncompleteCancellationPolicy
            case "invalid_url_website_incomplete_customer_service_details": .invalidUrlWebsiteIncompleteCustomerServiceDetails
            case "invalid_url_website_incomplete_legal_restrictions": .invalidUrlWebsiteIncompleteLegalRestrictions
            case "invalid_url_website_incomplete_refund_policy": .invalidUrlWebsiteIncompleteRefundPolicy
            case "invalid_url_website_incomplete_return_policy": .invalidUrlWebsiteIncompleteReturnPolicy
            case "invalid_url_website_incomplete_terms_and_conditions": .invalidUrlWebsiteIncompleteTermsAndConditions
            case "invalid_url_website_incomplete_under_construction": .invalidUrlWebsiteIncompleteUnderConstruction
            case "invalid_url_website_other": .invalidUrlWebsiteOther
            case "invalid_url_web_presence_detected": .invalidUrlWebPresenceDetected
            case "invalid_value_other": .invalidValueOther
            case "unresolvable_ip_address": .unresolvableIpAddress
            case "unresolvable_postal_code": .unresolvablePostalCode
            case "verification_directors_mismatch": .verificationDirectorsMismatch
            case "verification_document_address_mismatch": .verificationDocumentAddressMismatch
            case "verification_document_address_missing": .verificationDocumentAddressMissing
            case "verification_document_corrupt": .verificationDocumentCorrupt
            case "verification_document_country_not_supported": .verificationDocumentCountryNotSupported
            case "verification_document_directors_mismatch": .verificationDocumentDirectorsMismatch
            case "verification_document_dob_mismatch": .verificationDocumentDobMismatch
            case "verification_document_duplicate_type": .verificationDocumentDuplicateType
            case "verification_document_expired": .verificationDocumentExpired
            case "verification_document_failed_copy": .verificationDocumentFailedCopy
            case "verification_document_failed_greyscale": .verificationDocumentFailedGreyscale
            case "verification_document_failed_other": .verificationDocumentFailedOther
            case "verification_document_failed_test_mode": .verificationDocumentFailedTestMode
            case "verification_document_fraudulent": .verificationDocumentFraudulent
            case "verification_document_id_number_mismatch": .verificationDocumentIdNumberMismatch
            case "verification_document_id_number_missing": .verificationDocumentIdNumberMissing
            case "verification_document_incomplete": .verificationDocumentIncomplete
            case "verification_document_invalid": .verificationDocumentInvalid
            case "verification_document_issue_or_expiry_date_missing": .verificationDocumentIssueOrExpiryDateMissing
            case "verification_document_manipulated": .verificationDocumentManipulated
            case "verification_document_missing_back": .verificationDocumentMissingBack
            case "verification_document_missing_front": .verificationDocumentMissingFront
            case "verification_document_name_mismatch": .verificationDocumentNameMismatch
            case "verification_document_name_missing": .verificationDocumentNameMissing
            case "verification_document_nationality_mismatch": .verificationDocumentNationalityMismatch
            case "verification_document_not_readable": .verificationDocumentNotReadable
            case "verification_document_not_signed": .verificationDocumentNotSigned
            case "verification_document_not_uploaded": .verificationDocumentNotUploaded
            case "verification_document_photo_mismatch": .verificationDocumentPhotoMismatch
            case "verification_document_too_large": .verificationDocumentTooLarge
            case "verification_document_type_not_supported": .verificationDocumentTypeNotSupported
            case "verification_extraneous_directors": .verificationExtraneousDirectors
            case "verification_failed_address_match": .verificationFailedAddressMatch
            case "verification_failed_business_iec_number": .verificationFailedBusinessIecNumber
            case "verification_failed_document_match": .verificationFailedDocumentMatch
            case "verification_failed_id_number_match": .verificationFailedIdNumberMatch
            case "verification_failed_keyed_identity": .verificationFailedKeyedIdentity
            case "verification_failed_keyed_match": .verificationFailedKeyedMatch
            case "verification_failed_name_match": .verificationFailedNameMatch
            case "verification_failed_other": .verificationFailedOther
            case "verification_failed_representative_authority": .verificationFailedRepresentativeAuthority
            case "verification_failed_residential_address": .verificationFailedResidentialAddress
            case "verification_failed_tax_id_match": .verificationFailedTaxIdMatch
            case "verification_failed_tax_id_not_issued": .verificationFailedTaxIdNotIssued
            case "verification_missing_directors": .verificationMissingDirectors
            case "verification_missing_executives": .verificationMissingExecutives
            case "verification_missing_owners": .verificationMissingOwners
            case "verification_requires_additional_memorandum_of_associations": .verificationRequiresAdditionalMemorandumOfAssociations
            case "verification_requires_additional_proof_of_registration": .verificationRequiresAdditionalProofOfRegistration
            case "verification_selfie_document_missing_photo": .verificationSelfieDocumentMissingPhoto
            case "verification_selfie_face_mismatch": .verificationSelfieFaceMismatch
            case "verification_selfie_manipulated": .verificationSelfieManipulated
            case "verification_selfie_unverified_other": .verificationSelfieUnverifiedOther
            case "verification_supportability": .verificationSupportability
            case "verification_token_stale": .verificationTokenStale
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalidAddressCityStatePostalCode: "invalid_address_city_state_postal_code"
        case .invalidAddressCmraAddress: "invalid_address_cmra_address"
        case .invalidAddressHighwayContractBox: "invalid_address_highway_contract_box"
        case .invalidAddressPrivateMailbox: "invalid_address_private_mailbox"
        case .invalidAddressRegisteredAgentAddress: "invalid_address_registered_agent_address"
        case .invalidBusinessProfileName: "invalid_business_profile_name"
        case .invalidBusinessProfileNameDenylisted: "invalid_business_profile_name_denylisted"
        case .invalidCompanyNameDenylisted: "invalid_company_name_denylisted"
        case .invalidDobAgeOverMaximum: "invalid_dob_age_over_maximum"
        case .invalidDobAgeUnder18: "invalid_dob_age_under_18"
        case .invalidDobAgeUnderMinimum: "invalid_dob_age_under_minimum"
        case .invalidProductDescriptionLength: "invalid_product_description_length"
        case .invalidProductDescriptionUrlMatch: "invalid_product_description_url_match"
        case .invalidRepresentativeCountry: "invalid_representative_country"
        case .invalidStatementDescriptorBusinessMismatch: "invalid_statement_descriptor_business_mismatch"
        case .invalidStatementDescriptorDenylisted: "invalid_statement_descriptor_denylisted"
        case .invalidStatementDescriptorLength: "invalid_statement_descriptor_length"
        case .invalidStatementDescriptorPrefixDenylisted: "invalid_statement_descriptor_prefix_denylisted"
        case .invalidStatementDescriptorPrefixMismatch: "invalid_statement_descriptor_prefix_mismatch"
        case .invalidStreetAddress: "invalid_street_address"
        case .invalidTaxId: "invalid_tax_id"
        case .invalidTaxIdFormat: "invalid_tax_id_format"
        case .invalidTosAcceptance: "invalid_tos_acceptance"
        case .invalidUrlDenylisted: "invalid_url_denylisted"
        case .invalidUrlFormat: "invalid_url_format"
        case .invalidUrlWebsiteBusinessInformationMismatch: "invalid_url_website_business_information_mismatch"
        case .invalidUrlWebsiteEmpty: "invalid_url_website_empty"
        case .invalidUrlWebsiteInaccessible: "invalid_url_website_inaccessible"
        case .invalidUrlWebsiteInaccessibleGeoblocked: "invalid_url_website_inaccessible_geoblocked"
        case .invalidUrlWebsiteInaccessiblePasswordProtected: "invalid_url_website_inaccessible_password_protected"
        case .invalidUrlWebsiteIncomplete: "invalid_url_website_incomplete"
        case .invalidUrlWebsiteIncompleteCancellationPolicy: "invalid_url_website_incomplete_cancellation_policy"
        case .invalidUrlWebsiteIncompleteCustomerServiceDetails: "invalid_url_website_incomplete_customer_service_details"
        case .invalidUrlWebsiteIncompleteLegalRestrictions: "invalid_url_website_incomplete_legal_restrictions"
        case .invalidUrlWebsiteIncompleteRefundPolicy: "invalid_url_website_incomplete_refund_policy"
        case .invalidUrlWebsiteIncompleteReturnPolicy: "invalid_url_website_incomplete_return_policy"
        case .invalidUrlWebsiteIncompleteTermsAndConditions: "invalid_url_website_incomplete_terms_and_conditions"
        case .invalidUrlWebsiteIncompleteUnderConstruction: "invalid_url_website_incomplete_under_construction"
        case .invalidUrlWebsiteOther: "invalid_url_website_other"
        case .invalidUrlWebPresenceDetected: "invalid_url_web_presence_detected"
        case .invalidValueOther: "invalid_value_other"
        case .unresolvableIpAddress: "unresolvable_ip_address"
        case .unresolvablePostalCode: "unresolvable_postal_code"
        case .verificationDirectorsMismatch: "verification_directors_mismatch"
        case .verificationDocumentAddressMismatch: "verification_document_address_mismatch"
        case .verificationDocumentAddressMissing: "verification_document_address_missing"
        case .verificationDocumentCorrupt: "verification_document_corrupt"
        case .verificationDocumentCountryNotSupported: "verification_document_country_not_supported"
        case .verificationDocumentDirectorsMismatch: "verification_document_directors_mismatch"
        case .verificationDocumentDobMismatch: "verification_document_dob_mismatch"
        case .verificationDocumentDuplicateType: "verification_document_duplicate_type"
        case .verificationDocumentExpired: "verification_document_expired"
        case .verificationDocumentFailedCopy: "verification_document_failed_copy"
        case .verificationDocumentFailedGreyscale: "verification_document_failed_greyscale"
        case .verificationDocumentFailedOther: "verification_document_failed_other"
        case .verificationDocumentFailedTestMode: "verification_document_failed_test_mode"
        case .verificationDocumentFraudulent: "verification_document_fraudulent"
        case .verificationDocumentIdNumberMismatch: "verification_document_id_number_mismatch"
        case .verificationDocumentIdNumberMissing: "verification_document_id_number_missing"
        case .verificationDocumentIncomplete: "verification_document_incomplete"
        case .verificationDocumentInvalid: "verification_document_invalid"
        case .verificationDocumentIssueOrExpiryDateMissing: "verification_document_issue_or_expiry_date_missing"
        case .verificationDocumentManipulated: "verification_document_manipulated"
        case .verificationDocumentMissingBack: "verification_document_missing_back"
        case .verificationDocumentMissingFront: "verification_document_missing_front"
        case .verificationDocumentNameMismatch: "verification_document_name_mismatch"
        case .verificationDocumentNameMissing: "verification_document_name_missing"
        case .verificationDocumentNationalityMismatch: "verification_document_nationality_mismatch"
        case .verificationDocumentNotReadable: "verification_document_not_readable"
        case .verificationDocumentNotSigned: "verification_document_not_signed"
        case .verificationDocumentNotUploaded: "verification_document_not_uploaded"
        case .verificationDocumentPhotoMismatch: "verification_document_photo_mismatch"
        case .verificationDocumentTooLarge: "verification_document_too_large"
        case .verificationDocumentTypeNotSupported: "verification_document_type_not_supported"
        case .verificationExtraneousDirectors: "verification_extraneous_directors"
        case .verificationFailedAddressMatch: "verification_failed_address_match"
        case .verificationFailedBusinessIecNumber: "verification_failed_business_iec_number"
        case .verificationFailedDocumentMatch: "verification_failed_document_match"
        case .verificationFailedIdNumberMatch: "verification_failed_id_number_match"
        case .verificationFailedKeyedIdentity: "verification_failed_keyed_identity"
        case .verificationFailedKeyedMatch: "verification_failed_keyed_match"
        case .verificationFailedNameMatch: "verification_failed_name_match"
        case .verificationFailedOther: "verification_failed_other"
        case .verificationFailedRepresentativeAuthority: "verification_failed_representative_authority"
        case .verificationFailedResidentialAddress: "verification_failed_residential_address"
        case .verificationFailedTaxIdMatch: "verification_failed_tax_id_match"
        case .verificationFailedTaxIdNotIssued: "verification_failed_tax_id_not_issued"
        case .verificationMissingDirectors: "verification_missing_directors"
        case .verificationMissingExecutives: "verification_missing_executives"
        case .verificationMissingOwners: "verification_missing_owners"
        case .verificationRequiresAdditionalMemorandumOfAssociations: "verification_requires_additional_memorandum_of_associations"
        case .verificationRequiresAdditionalProofOfRegistration: "verification_requires_additional_proof_of_registration"
        case .verificationSelfieDocumentMissingPhoto: "verification_selfie_document_missing_photo"
        case .verificationSelfieFaceMismatch: "verification_selfie_face_mismatch"
        case .verificationSelfieManipulated: "verification_selfie_manipulated"
        case .verificationSelfieUnverifiedOther: "verification_selfie_unverified_other"
        case .verificationSupportability: "verification_supportability"
        case .verificationTokenStale: "verification_token_stale"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries.Errors {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalidAddressCityStatePostalCode
        case invalidAddressCmraAddress
        case invalidAddressHighwayContractBox
        case invalidAddressPrivateMailbox
        case invalidAddressRegisteredAgentAddress
        case invalidBusinessProfileName
        case invalidBusinessProfileNameDenylisted
        case invalidCompanyNameDenylisted
        case invalidDobAgeOverMaximum
        case invalidDobAgeUnder18
        case invalidDobAgeUnderMinimum
        case invalidProductDescriptionLength
        case invalidProductDescriptionUrlMatch
        case invalidRepresentativeCountry
        case invalidStatementDescriptorBusinessMismatch
        case invalidStatementDescriptorDenylisted
        case invalidStatementDescriptorLength
        case invalidStatementDescriptorPrefixDenylisted
        case invalidStatementDescriptorPrefixMismatch
        case invalidStreetAddress
        case invalidTaxId
        case invalidTaxIdFormat
        case invalidTosAcceptance
        case invalidUrlDenylisted
        case invalidUrlFormat
        case invalidUrlWebsiteBusinessInformationMismatch
        case invalidUrlWebsiteEmpty
        case invalidUrlWebsiteInaccessible
        case invalidUrlWebsiteInaccessibleGeoblocked
        case invalidUrlWebsiteInaccessiblePasswordProtected
        case invalidUrlWebsiteIncomplete
        case invalidUrlWebsiteIncompleteCancellationPolicy
        case invalidUrlWebsiteIncompleteCustomerServiceDetails
        case invalidUrlWebsiteIncompleteLegalRestrictions
        case invalidUrlWebsiteIncompleteRefundPolicy
        case invalidUrlWebsiteIncompleteReturnPolicy
        case invalidUrlWebsiteIncompleteTermsAndConditions
        case invalidUrlWebsiteIncompleteUnderConstruction
        case invalidUrlWebsiteOther
        case invalidUrlWebPresenceDetected
        case invalidValueOther
        case unresolvableIpAddress
        case unresolvablePostalCode
        case verificationDirectorsMismatch
        case verificationDocumentAddressMismatch
        case verificationDocumentAddressMissing
        case verificationDocumentCorrupt
        case verificationDocumentCountryNotSupported
        case verificationDocumentDirectorsMismatch
        case verificationDocumentDobMismatch
        case verificationDocumentDuplicateType
        case verificationDocumentExpired
        case verificationDocumentFailedCopy
        case verificationDocumentFailedGreyscale
        case verificationDocumentFailedOther
        case verificationDocumentFailedTestMode
        case verificationDocumentFraudulent
        case verificationDocumentIdNumberMismatch
        case verificationDocumentIdNumberMissing
        case verificationDocumentIncomplete
        case verificationDocumentInvalid
        case verificationDocumentIssueOrExpiryDateMissing
        case verificationDocumentManipulated
        case verificationDocumentMissingBack
        case verificationDocumentMissingFront
        case verificationDocumentNameMismatch
        case verificationDocumentNameMissing
        case verificationDocumentNationalityMismatch
        case verificationDocumentNotReadable
        case verificationDocumentNotSigned
        case verificationDocumentNotUploaded
        case verificationDocumentPhotoMismatch
        case verificationDocumentTooLarge
        case verificationDocumentTypeNotSupported
        case verificationExtraneousDirectors
        case verificationFailedAddressMatch
        case verificationFailedBusinessIecNumber
        case verificationFailedDocumentMatch
        case verificationFailedIdNumberMatch
        case verificationFailedKeyedIdentity
        case verificationFailedKeyedMatch
        case verificationFailedNameMatch
        case verificationFailedOther
        case verificationFailedRepresentativeAuthority
        case verificationFailedResidentialAddress
        case verificationFailedTaxIdMatch
        case verificationFailedTaxIdNotIssued
        case verificationMissingDirectors
        case verificationMissingExecutives
        case verificationMissingOwners
        case verificationRequiresAdditionalMemorandumOfAssociations
        case verificationRequiresAdditionalProofOfRegistration
        case verificationSelfieDocumentMissingPhoto
        case verificationSelfieFaceMismatch
        case verificationSelfieManipulated
        case verificationSelfieUnverifiedOther
        case verificationSupportability
        case verificationTokenStale
        case other(String)
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries.Impact.RestrictsCapabilities.Capability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach_debit_payments": .achDebitPayments
            case "acss_debit_payments": .acssDebitPayments
            case "affirm_payments": .affirmPayments
            case "afterpay_clearpay_payments": .afterpayClearpayPayments
            case "alma_payments": .almaPayments
            case "amazon_pay_payments": .amazonPayPayments
            case "automatic_indirect_tax": .automaticIndirectTax
            case "au_becs_debit_payments": .auBecsDebitPayments
            case "bacs_debit_payments": .bacsDebitPayments
            case "bancontact_payments": .bancontactPayments
            case "bank_accounts.ach": .bankAccountsAch
            case "bank_accounts.fedwire": .bankAccountsFedwire
            case "bank_accounts.fps": .bankAccountsFps
            case "bank_accounts.local": .bankAccountsLocal
            case "bank_accounts.rtp": .bankAccountsRtp
            case "bank_accounts.sepa": .bankAccountsSepa
            case "bank_accounts.sepa_instant": .bankAccountsSepaInstant
            case "bank_accounts.swift": .bankAccountsSwift
            case "bank_accounts.wire": .bankAccountsWire
            case "billie_payments": .billiePayments
            case "blik_payments": .blikPayments
            case "blik_recurring_payments": .blikRecurringPayments
            case "boleto_payments": .boletoPayments
            case "cards": .cards
            case "card_payments": .cardPayments
            case "cartes_bancaires_payments": .cartesBancairesPayments
            case "cashapp_payments": .cashappPayments
            case "eps_payments": .epsPayments
            case "fpx_payments": .fpxPayments
            case "gb_bank_transfer_payments": .gbBankTransferPayments
            case "grabpay_payments": .grabpayPayments
            case "ideal_payments": .idealPayments
            case "jcb_payments": .jcbPayments
            case "jp_bank_transfer_payments": .jpBankTransferPayments
            case "kakao_pay_payments": .kakaoPayPayments
            case "klarna_payments": .klarnaPayments
            case "konbini_payments": .konbiniPayments
            case "kr_card_payments": .krCardPayments
            case "link_payments": .linkPayments
            case "mb_way_payments": .mbWayPayments
            case "mobilepay_payments": .mobilepayPayments
            case "multibanco_payments": .multibancoPayments
            case "mx_bank_transfer_payments": .mxBankTransferPayments
            case "naver_pay_payments": .naverPayPayments
            case "nz_bank_account_becs_debit_payments": .nzBankAccountBecsDebitPayments
            case "oxxo_payments": .oxxoPayments
            case "p24_payments": .p24Payments
            case "payco_payments": .paycoPayments
            case "paynow_payments": .paynowPayments
            case "paypay_payments": .paypayPayments
            case "pay_by_bank_payments": .payByBankPayments
            case "pix_payments": .pixPayments
            case "promptpay_payments": .promptpayPayments
            case "revolut_pay_payments": .revolutPayPayments
            case "samsung_pay_payments": .samsungPayPayments
            case "satispay_payments": .satispayPayments
            case "sepa_bank_transfer_payments": .sepaBankTransferPayments
            case "sepa_debit_payments": .sepaDebitPayments
            case "stripe_balance.payouts": .stripeBalancePayouts
            case "stripe_balance.stripe_transfers": .stripeBalanceStripeTransfers
            case "swish_payments": .swishPayments
            case "twint_payments": .twintPayments
            case "us_bank_transfer_payments": .usBankTransferPayments
            case "wero_payments": .weroPayments
            case "zip_payments": .zipPayments
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .achDebitPayments: "ach_debit_payments"
        case .acssDebitPayments: "acss_debit_payments"
        case .affirmPayments: "affirm_payments"
        case .afterpayClearpayPayments: "afterpay_clearpay_payments"
        case .almaPayments: "alma_payments"
        case .amazonPayPayments: "amazon_pay_payments"
        case .automaticIndirectTax: "automatic_indirect_tax"
        case .auBecsDebitPayments: "au_becs_debit_payments"
        case .bacsDebitPayments: "bacs_debit_payments"
        case .bancontactPayments: "bancontact_payments"
        case .bankAccountsAch: "bank_accounts.ach"
        case .bankAccountsFedwire: "bank_accounts.fedwire"
        case .bankAccountsFps: "bank_accounts.fps"
        case .bankAccountsLocal: "bank_accounts.local"
        case .bankAccountsRtp: "bank_accounts.rtp"
        case .bankAccountsSepa: "bank_accounts.sepa"
        case .bankAccountsSepaInstant: "bank_accounts.sepa_instant"
        case .bankAccountsSwift: "bank_accounts.swift"
        case .bankAccountsWire: "bank_accounts.wire"
        case .billiePayments: "billie_payments"
        case .blikPayments: "blik_payments"
        case .blikRecurringPayments: "blik_recurring_payments"
        case .boletoPayments: "boleto_payments"
        case .cards: "cards"
        case .cardPayments: "card_payments"
        case .cartesBancairesPayments: "cartes_bancaires_payments"
        case .cashappPayments: "cashapp_payments"
        case .epsPayments: "eps_payments"
        case .fpxPayments: "fpx_payments"
        case .gbBankTransferPayments: "gb_bank_transfer_payments"
        case .grabpayPayments: "grabpay_payments"
        case .idealPayments: "ideal_payments"
        case .jcbPayments: "jcb_payments"
        case .jpBankTransferPayments: "jp_bank_transfer_payments"
        case .kakaoPayPayments: "kakao_pay_payments"
        case .klarnaPayments: "klarna_payments"
        case .konbiniPayments: "konbini_payments"
        case .krCardPayments: "kr_card_payments"
        case .linkPayments: "link_payments"
        case .mbWayPayments: "mb_way_payments"
        case .mobilepayPayments: "mobilepay_payments"
        case .multibancoPayments: "multibanco_payments"
        case .mxBankTransferPayments: "mx_bank_transfer_payments"
        case .naverPayPayments: "naver_pay_payments"
        case .nzBankAccountBecsDebitPayments: "nz_bank_account_becs_debit_payments"
        case .oxxoPayments: "oxxo_payments"
        case .p24Payments: "p24_payments"
        case .paycoPayments: "payco_payments"
        case .paynowPayments: "paynow_payments"
        case .paypayPayments: "paypay_payments"
        case .payByBankPayments: "pay_by_bank_payments"
        case .pixPayments: "pix_payments"
        case .promptpayPayments: "promptpay_payments"
        case .revolutPayPayments: "revolut_pay_payments"
        case .samsungPayPayments: "samsung_pay_payments"
        case .satispayPayments: "satispay_payments"
        case .sepaBankTransferPayments: "sepa_bank_transfer_payments"
        case .sepaDebitPayments: "sepa_debit_payments"
        case .stripeBalancePayouts: "stripe_balance.payouts"
        case .stripeBalanceStripeTransfers: "stripe_balance.stripe_transfers"
        case .swishPayments: "swish_payments"
        case .twintPayments: "twint_payments"
        case .usBankTransferPayments: "us_bank_transfer_payments"
        case .weroPayments: "wero_payments"
        case .zipPayments: "zip_payments"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries.Impact.RestrictsCapabilities.Configuration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "customer": .customer
            case "merchant": .merchant
            case "recipient": .recipient
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customer: "customer"
        case .merchant: "merchant"
        case .recipient: "recipient"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries.Impact.RestrictsCapabilities.Deadline.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "currently_due": .currentlyDue
            case "eventually_due": .eventuallyDue
            case "past_due": .pastDue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .currentlyDue: "currently_due"
        case .eventuallyDue: "eventually_due"
        case .pastDue: "past_due"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries.Impact.RestrictsCapabilities.Deadline {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case currentlyDue
        case eventuallyDue
        case pastDue
        case other(String)
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries.Impact.RestrictsCapabilities {
    public enum Capability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case achDebitPayments
        case acssDebitPayments
        case affirmPayments
        case afterpayClearpayPayments
        case almaPayments
        case amazonPayPayments
        case automaticIndirectTax
        case auBecsDebitPayments
        case bacsDebitPayments
        case bancontactPayments
        case bankAccountsAch
        case bankAccountsFedwire
        case bankAccountsFps
        case bankAccountsLocal
        case bankAccountsRtp
        case bankAccountsSepa
        case bankAccountsSepaInstant
        case bankAccountsSwift
        case bankAccountsWire
        case billiePayments
        case blikPayments
        case blikRecurringPayments
        case boletoPayments
        case cards
        case cardPayments
        case cartesBancairesPayments
        case cashappPayments
        case epsPayments
        case fpxPayments
        case gbBankTransferPayments
        case grabpayPayments
        case idealPayments
        case jcbPayments
        case jpBankTransferPayments
        case kakaoPayPayments
        case klarnaPayments
        case konbiniPayments
        case krCardPayments
        case linkPayments
        case mbWayPayments
        case mobilepayPayments
        case multibancoPayments
        case mxBankTransferPayments
        case naverPayPayments
        case nzBankAccountBecsDebitPayments
        case oxxoPayments
        case p24Payments
        case paycoPayments
        case paynowPayments
        case paypayPayments
        case payByBankPayments
        case pixPayments
        case promptpayPayments
        case revolutPayPayments
        case samsungPayPayments
        case satispayPayments
        case sepaBankTransferPayments
        case sepaDebitPayments
        case stripeBalancePayouts
        case stripeBalanceStripeTransfers
        case swishPayments
        case twintPayments
        case usBankTransferPayments
        case weroPayments
        case zipPayments
        case other(String)
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries.Impact.RestrictsCapabilities {
    public enum Configuration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customer
        case merchant
        case recipient
        case other(String)
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries.Impact.RestrictsCapabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deadline: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.FutureRequirements.Entries.Impact.RestrictsCapabilities.Deadline.Status

        public init(status: Stripe.V2CoreAccount.FutureRequirements.Entries.Impact.RestrictsCapabilities.Deadline.Status) {
            self.status = status
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries.Impact {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictsCapabilities: Hashable, Sendable, JSON.Coded {
        public var capability: Stripe.V2CoreAccount.FutureRequirements.Entries.Impact.RestrictsCapabilities.Capability
        public var configuration: Stripe.V2CoreAccount.FutureRequirements.Entries.Impact.RestrictsCapabilities.Configuration
        public var deadline: Stripe.V2CoreAccount.FutureRequirements.Entries.Impact.RestrictsCapabilities.Deadline

        public init(
            capability: Stripe.V2CoreAccount.FutureRequirements.Entries.Impact.RestrictsCapabilities.Capability,
            configuration: Stripe.V2CoreAccount.FutureRequirements.Entries.Impact.RestrictsCapabilities.Configuration,
            deadline: Stripe.V2CoreAccount.FutureRequirements.Entries.Impact.RestrictsCapabilities.Deadline
        ) {
            self.capability = capability
            self.configuration = configuration
            self.deadline = deadline
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries.MinimumDeadline.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "currently_due": .currentlyDue
            case "eventually_due": .eventuallyDue
            case "past_due": .pastDue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .currentlyDue: "currently_due"
        case .eventuallyDue: "eventually_due"
        case .pastDue: "past_due"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries.MinimumDeadline {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case currentlyDue
        case eventuallyDue
        case pastDue
        case other(String)
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries.Reference.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inquiry": .inquiry
            case "payment_method": .paymentMethod
            case "person": .person
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inquiry: "inquiry"
        case .paymentMethod: "payment_method"
        case .person: "person"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries.Reference {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inquiry
        case paymentMethod
        case person
        case other(String)
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries.RequestedReasons.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "routine_onboarding": .routineOnboarding
            case "routine_verification": .routineVerification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .routineOnboarding: "routine_onboarding"
        case .routineVerification: "routine_verification"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries.RequestedReasons {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case routineOnboarding
        case routineVerification
        case other(String)
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries {
    public enum AwaitingActionFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stripe
        case user
        case other(String)
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.FutureRequirements.Entries.Errors.Code
        public var description: String

        public init(code: Stripe.V2CoreAccount.FutureRequirements.Entries.Errors.Code, description: String) {
            self.code = code
            self.description = description
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Impact: Hashable, Sendable, JSON.Coded {
        public var restrictsCapabilities: [Stripe.V2CoreAccount.FutureRequirements.Entries.Impact.RestrictsCapabilities]?

        public init(restrictsCapabilities: [Stripe.V2CoreAccount.FutureRequirements.Entries.Impact.RestrictsCapabilities]? = nil) {
            self.restrictsCapabilities = restrictsCapabilities
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MinimumDeadline: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.FutureRequirements.Entries.MinimumDeadline.Status

        public init(status: Stripe.V2CoreAccount.FutureRequirements.Entries.MinimumDeadline.Status) {
            self.status = status
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reference: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.V2CoreAccount.FutureRequirements.Entries.Reference.TypeValue
        public var inquiry: String?
        public var resource: String?

        public init(type: Stripe.V2CoreAccount.FutureRequirements.Entries.Reference.TypeValue, inquiry: String? = nil, resource: String? = nil) {
            self.type = type
            self.inquiry = inquiry
            self.resource = resource
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestedReasons: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.FutureRequirements.Entries.RequestedReasons.Code

        public init(code: Stripe.V2CoreAccount.FutureRequirements.Entries.RequestedReasons.Code) {
            self.code = code
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Summary.MinimumDeadline.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "currently_due": .currentlyDue
            case "eventually_due": .eventuallyDue
            case "past_due": .pastDue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .currentlyDue: "currently_due"
        case .eventuallyDue: "eventually_due"
        case .pastDue: "past_due"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Summary.MinimumDeadline {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case currentlyDue
        case eventuallyDue
        case pastDue
        case other(String)
    }
}

extension Stripe.V2CoreAccount.FutureRequirements.Summary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MinimumDeadline: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.FutureRequirements.Summary.MinimumDeadline.Status
        public var time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(status: Stripe.V2CoreAccount.FutureRequirements.Summary.MinimumDeadline.Status, time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.status = status
            self.time = time
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alternatives: Hashable, Sendable, JSON.Coded {
        public var options: [Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options]
        public var originalEntries: [Stripe.V2CoreAccount.FutureRequirements.Alternatives.OriginalEntries]

        public init(options: [Stripe.V2CoreAccount.FutureRequirements.Alternatives.Options], originalEntries: [Stripe.V2CoreAccount.FutureRequirements.Alternatives.OriginalEntries]) {
            self.options = options
            self.originalEntries = originalEntries
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entries: Hashable, Sendable, JSON.Coded {
        public var awaitingActionFrom: Stripe.V2CoreAccount.FutureRequirements.Entries.AwaitingActionFrom
        public var description: String
        public var errors: [Stripe.V2CoreAccount.FutureRequirements.Entries.Errors]
        public var impact: Stripe.V2CoreAccount.FutureRequirements.Entries.Impact
        public var minimumDeadline: Stripe.V2CoreAccount.FutureRequirements.Entries.MinimumDeadline
        public var requestedReasons: [Stripe.V2CoreAccount.FutureRequirements.Entries.RequestedReasons]
        public var reference: Stripe.V2CoreAccount.FutureRequirements.Entries.Reference?

        public init(
            awaitingActionFrom: Stripe.V2CoreAccount.FutureRequirements.Entries.AwaitingActionFrom,
            description: String,
            errors: [Stripe.V2CoreAccount.FutureRequirements.Entries.Errors],
            impact: Stripe.V2CoreAccount.FutureRequirements.Entries.Impact,
            minimumDeadline: Stripe.V2CoreAccount.FutureRequirements.Entries.MinimumDeadline,
            requestedReasons: [Stripe.V2CoreAccount.FutureRequirements.Entries.RequestedReasons],
            reference: Stripe.V2CoreAccount.FutureRequirements.Entries.Reference? = nil
        ) {
            self.awaitingActionFrom = awaitingActionFrom
            self.description = description
            self.errors = errors
            self.impact = impact
            self.minimumDeadline = minimumDeadline
            self.requestedReasons = requestedReasons
            self.reference = reference
        }
    }
}

extension Stripe.V2CoreAccount.FutureRequirements {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary: Hashable, Sendable, JSON.Coded {
        public var minimumDeadline: Stripe.V2CoreAccount.FutureRequirements.Summary.MinimumDeadline?

        public init(minimumDeadline: Stripe.V2CoreAccount.FutureRequirements.Summary.MinimumDeadline? = nil) {
            self.minimumDeadline = minimumDeadline
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Attestations.PersonsProvided.OwnershipExemptionReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "qualified_entity_exceeds_ownership_threshold": .qualifiedEntityExceedsOwnershipThreshold
            case "qualifies_as_financial_institution": .qualifiesAsFinancialInstitution
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .qualifiedEntityExceedsOwnershipThreshold: "qualified_entity_exceeds_ownership_threshold"
        case .qualifiesAsFinancialInstitution: "qualifies_as_financial_institution"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Attestations.PersonsProvided {
    public enum OwnershipExemptionReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case qualifiedEntityExceedsOwnershipThreshold
        case qualifiesAsFinancialInstitution
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Identity.Attestations.TermsOfService {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Account: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ip: String?
        public var userAgent: String?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectorshipDeclaration: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ip: String?
        public var userAgent: String?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipDeclaration: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ip: String?
        public var userAgent: String?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonsProvided: Hashable, Sendable, JSON.Coded {
        public var directors: Bool?
        public var executives: Bool?
        public var owners: Bool?
        public var ownershipExemptionReason: Stripe.V2CoreAccount.Identity.Attestations.PersonsProvided.OwnershipExemptionReason?

        public init(
            directors: Bool? = nil,
            executives: Bool? = nil,
            owners: Bool? = nil,
            ownershipExemptionReason: Stripe.V2CoreAccount.Identity.Attestations.PersonsProvided.OwnershipExemptionReason? = nil
        ) {
            self.directors = directors
            self.executives = executives
            self.owners = owners
            self.ownershipExemptionReason = ownershipExemptionReason
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepresentativeDeclaration: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ip: String?
        public var userAgent: String?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TermsOfService: Hashable, Sendable, JSON.Coded {
        public var account: Stripe.V2CoreAccount.Identity.Attestations.TermsOfService.Account?

        public init(account: Stripe.V2CoreAccount.Identity.Attestations.TermsOfService.Account? = nil) {
            self.account = account
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.AdditionalAddresses.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "administrative": .administrative
            case "principal_place_of_business": .principalPlaceOfBusiness
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .administrative: "administrative"
        case .principalPlaceOfBusiness: "principal_place_of_business"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.AdditionalAddresses {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case administrative
        case principalPlaceOfBusiness
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.AnnualRevenue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyLicense.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyLicense {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyMinisterialDecree.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyMinisterialDecree {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyRegistrationVerification.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyRegistrationVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyTaxIdVerification.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyTaxIdVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.PrimaryVerification.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.PrimaryVerification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FrontBack: Hashable, Sendable, JSON.Coded {
        public var front: String
        public var back: String?

        public init(front: String, back: String? = nil) {
            self.front = front
            self.back = back
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.PrimaryVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case frontBack = "front_back"
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfAddress.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfAddress {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfRegistration.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfRegistration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Signer: Hashable, Sendable, JSON.Coded {
        public var person: String

        public init(person: String) {
            self.person = person
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfRegistration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Signer: Hashable, Sendable, JSON.Coded {
        public var person: String

        public init(person: String) {
            self.person = person
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccountOwnershipVerification: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyLicense: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyLicense.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyLicense.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyMemorandumOfAssociation: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyMinisterialDecree: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyMinisterialDecree.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyMinisterialDecree.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyRegistrationVerification: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyRegistrationVerification.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyRegistrationVerification.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyTaxIdVerification: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyTaxIdVerification.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyTaxIdVerification.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrimaryVerification: Hashable, Sendable, JSON.Coded {
        public var frontBack: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.PrimaryVerification.FrontBack
        public let type: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.PrimaryVerification.TypeValue

        public init(frontBack: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.PrimaryVerification.FrontBack) {
            self.frontBack = frontBack
            self.type = .frontBack
        }

        private init(
            frontBack: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.PrimaryVerification.FrontBack,
            type: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.PrimaryVerification.TypeValue
        ) {
            self.frontBack = frontBack
            self.type = type
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProofOfAddress: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfAddress.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfAddress.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProofOfRegistration: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfRegistration.TypeValue
        public var signer: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfRegistration.Signer?

        public init(files: [String], signer: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfRegistration.Signer? = nil) {
            self.files = files
            self.signer = signer
            self.type = .files
        }

        private init(
            files: [String],
            type: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfRegistration.TypeValue,
            signer: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfRegistration.Signer?
        ) {
            self.files = files
            self.type = type
            self.signer = signer
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProofOfUltimateBeneficialOwnership: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.TypeValue
        public var signer: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.Signer?

        public init(files: [String], signer: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.Signer? = nil) {
            self.files = files
            self.signer = signer
            self.type = .files
        }

        private init(
            files: [String],
            type: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.TypeValue,
            signer: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.Signer?
        ) {
            self.files = files
            self.type = type
            self.signer = signer
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.IdNumbers.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ae_crn": .aeCrn
            case "ae_vat": .aeVat
            case "ao_nif": .aoNif
            case "ar_cuit": .arCuit
            case "at_fn": .atFn
            case "at_stn": .atStn
            case "at_vat": .atVat
            case "au_abn": .auAbn
            case "au_acn": .auAcn
            case "au_in": .auIn
            case "az_tin": .azTin
            case "bd_etin": .bdEtin
            case "be_cbe": .beCbe
            case "be_vat": .beVat
            case "bg_uic": .bgUic
            case "bg_vat": .bgVat
            case "br_cnpj": .brCnpj
            case "ca_cn": .caCn
            case "ca_crarr": .caCrarr
            case "ca_gst_hst": .caGstHst
            case "ca_neq": .caNeq
            case "ca_rid": .caRid
            case "ch_chid": .chChid
            case "ch_uid": .chUid
            case "cr_cpj": .crCpj
            case "cr_nite": .crNite
            case "cy_he": .cyHe
            case "cy_tic": .cyTic
            case "cy_vat": .cyVat
            case "cz_ico": .czIco
            case "cz_vat": .czVat
            case "de_hrn": .deHrn
            case "de_stn": .deStn
            case "de_vat": .deVat
            case "dk_cvr": .dkCvr
            case "dk_vat": .dkVat
            case "do_rcn": .doRcn
            case "ee_rk": .eeRk
            case "ee_vat": .eeVat
            case "es_cif": .esCif
            case "es_vat": .esVat
            case "fi_vat": .fiVat
            case "fi_yt": .fiYt
            case "fr_rna": .frRna
            case "fr_siren": .frSiren
            case "fr_vat": .frVat
            case "gb_crn": .gbCrn
            case "gb_vat": .gbVat
            case "gi_crn": .giCrn
            case "gr_afm": .grAfm
            case "gr_gemi": .grGemi
            case "gr_vat": .grVat
            case "gt_nit": .gtNit
            case "hk_br": .hkBr
            case "hk_cr": .hkCr
            case "hr_mbs": .hrMbs
            case "hr_oib": .hrOib
            case "hr_vat": .hrVat
            case "hu_cjs": .huCjs
            case "hu_tin": .huTin
            case "hu_vat": .huVat
            case "ie_crn": .ieCrn
            case "ie_trn": .ieTrn
            case "ie_vat": .ieVat
            case "it_rea": .itRea
            case "it_vat": .itVat
            case "jp_cn": .jpCn
            case "kz_bin": .kzBin
            case "li_uid": .liUid
            case "lt_ccrn": .ltCcrn
            case "lt_vat": .ltVat
            case "lu_nif": .luNif
            case "lu_rcs": .luRcs
            case "lu_vat": .luVat
            case "lv_urn": .lvUrn
            case "lv_vat": .lvVat
            case "mt_crn": .mtCrn
            case "mt_tin": .mtTin
            case "mt_vat": .mtVat
            case "mx_rfc": .mxRfc
            case "my_brn": .myBrn
            case "my_coid": .myCoid
            case "my_itn": .myItn
            case "my_sst": .mySst
            case "mz_nuit": .mzNuit
            case "nl_kvk": .nlKvk
            case "nl_rsin": .nlRsin
            case "nl_vat": .nlVat
            case "no_orgnr": .noOrgnr
            case "nz_bn": .nzBn
            case "nz_ird": .nzIrd
            case "pe_ruc": .peRuc
            case "pk_ntn": .pkNtn
            case "pl_nip": .plNip
            case "pl_regon": .plRegon
            case "pl_vat": .plVat
            case "pt_vat": .ptVat
            case "ro_cui": .roCui
            case "ro_orc": .roOrc
            case "ro_vat": .roVat
            case "sa_crn": .saCrn
            case "sa_tin": .saTin
            case "se_orgnr": .seOrgnr
            case "se_vat": .seVat
            case "sg_uen": .sgUen
            case "si_msp": .siMsp
            case "si_tin": .siTin
            case "si_vat": .siVat
            case "sk_dic": .skDic
            case "sk_ico": .skIco
            case "sk_vat": .skVat
            case "th_crn": .thCrn
            case "th_prn": .thPrn
            case "th_tin": .thTin
            case "us_ein": .usEin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aeCrn: "ae_crn"
        case .aeVat: "ae_vat"
        case .aoNif: "ao_nif"
        case .arCuit: "ar_cuit"
        case .atFn: "at_fn"
        case .atStn: "at_stn"
        case .atVat: "at_vat"
        case .auAbn: "au_abn"
        case .auAcn: "au_acn"
        case .auIn: "au_in"
        case .azTin: "az_tin"
        case .bdEtin: "bd_etin"
        case .beCbe: "be_cbe"
        case .beVat: "be_vat"
        case .bgUic: "bg_uic"
        case .bgVat: "bg_vat"
        case .brCnpj: "br_cnpj"
        case .caCn: "ca_cn"
        case .caCrarr: "ca_crarr"
        case .caGstHst: "ca_gst_hst"
        case .caNeq: "ca_neq"
        case .caRid: "ca_rid"
        case .chChid: "ch_chid"
        case .chUid: "ch_uid"
        case .crCpj: "cr_cpj"
        case .crNite: "cr_nite"
        case .cyHe: "cy_he"
        case .cyTic: "cy_tic"
        case .cyVat: "cy_vat"
        case .czIco: "cz_ico"
        case .czVat: "cz_vat"
        case .deHrn: "de_hrn"
        case .deStn: "de_stn"
        case .deVat: "de_vat"
        case .dkCvr: "dk_cvr"
        case .dkVat: "dk_vat"
        case .doRcn: "do_rcn"
        case .eeRk: "ee_rk"
        case .eeVat: "ee_vat"
        case .esCif: "es_cif"
        case .esVat: "es_vat"
        case .fiVat: "fi_vat"
        case .fiYt: "fi_yt"
        case .frRna: "fr_rna"
        case .frSiren: "fr_siren"
        case .frVat: "fr_vat"
        case .gbCrn: "gb_crn"
        case .gbVat: "gb_vat"
        case .giCrn: "gi_crn"
        case .grAfm: "gr_afm"
        case .grGemi: "gr_gemi"
        case .grVat: "gr_vat"
        case .gtNit: "gt_nit"
        case .hkBr: "hk_br"
        case .hkCr: "hk_cr"
        case .hrMbs: "hr_mbs"
        case .hrOib: "hr_oib"
        case .hrVat: "hr_vat"
        case .huCjs: "hu_cjs"
        case .huTin: "hu_tin"
        case .huVat: "hu_vat"
        case .ieCrn: "ie_crn"
        case .ieTrn: "ie_trn"
        case .ieVat: "ie_vat"
        case .itRea: "it_rea"
        case .itVat: "it_vat"
        case .jpCn: "jp_cn"
        case .kzBin: "kz_bin"
        case .liUid: "li_uid"
        case .ltCcrn: "lt_ccrn"
        case .ltVat: "lt_vat"
        case .luNif: "lu_nif"
        case .luRcs: "lu_rcs"
        case .luVat: "lu_vat"
        case .lvUrn: "lv_urn"
        case .lvVat: "lv_vat"
        case .mtCrn: "mt_crn"
        case .mtTin: "mt_tin"
        case .mtVat: "mt_vat"
        case .mxRfc: "mx_rfc"
        case .myBrn: "my_brn"
        case .myCoid: "my_coid"
        case .myItn: "my_itn"
        case .mySst: "my_sst"
        case .mzNuit: "mz_nuit"
        case .nlKvk: "nl_kvk"
        case .nlRsin: "nl_rsin"
        case .nlVat: "nl_vat"
        case .noOrgnr: "no_orgnr"
        case .nzBn: "nz_bn"
        case .nzIrd: "nz_ird"
        case .peRuc: "pe_ruc"
        case .pkNtn: "pk_ntn"
        case .plNip: "pl_nip"
        case .plRegon: "pl_regon"
        case .plVat: "pl_vat"
        case .ptVat: "pt_vat"
        case .roCui: "ro_cui"
        case .roOrc: "ro_orc"
        case .roVat: "ro_vat"
        case .saCrn: "sa_crn"
        case .saTin: "sa_tin"
        case .seOrgnr: "se_orgnr"
        case .seVat: "se_vat"
        case .sgUen: "sg_uen"
        case .siMsp: "si_msp"
        case .siTin: "si_tin"
        case .siVat: "si_vat"
        case .skDic: "sk_dic"
        case .skIco: "sk_ico"
        case .skVat: "sk_vat"
        case .thCrn: "th_crn"
        case .thPrn: "th_prn"
        case .thTin: "th_tin"
        case .usEin: "us_ein"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.IdNumbers {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aeCrn
        case aeVat
        case aoNif
        case arCuit
        case atFn
        case atStn
        case atVat
        case auAbn
        case auAcn
        case auIn
        case azTin
        case bdEtin
        case beCbe
        case beVat
        case bgUic
        case bgVat
        case brCnpj
        case caCn
        case caCrarr
        case caGstHst
        case caNeq
        case caRid
        case chChid
        case chUid
        case crCpj
        case crNite
        case cyHe
        case cyTic
        case cyVat
        case czIco
        case czVat
        case deHrn
        case deStn
        case deVat
        case dkCvr
        case dkVat
        case doRcn
        case eeRk
        case eeVat
        case esCif
        case esVat
        case fiVat
        case fiYt
        case frRna
        case frSiren
        case frVat
        case gbCrn
        case gbVat
        case giCrn
        case grAfm
        case grGemi
        case grVat
        case gtNit
        case hkBr
        case hkCr
        case hrMbs
        case hrOib
        case hrVat
        case huCjs
        case huTin
        case huVat
        case ieCrn
        case ieTrn
        case ieVat
        case itRea
        case itVat
        case jpCn
        case kzBin
        case liUid
        case ltCcrn
        case ltVat
        case luNif
        case luRcs
        case luVat
        case lvUrn
        case lvVat
        case mtCrn
        case mtTin
        case mtVat
        case mxRfc
        case myBrn
        case myCoid
        case myItn
        case mySst
        case mzNuit
        case nlKvk
        case nlRsin
        case nlVat
        case noOrgnr
        case nzBn
        case nzIrd
        case peRuc
        case pkNtn
        case plNip
        case plRegon
        case plVat
        case ptVat
        case roCui
        case roOrc
        case roVat
        case saCrn
        case saTin
        case seOrgnr
        case seVat
        case sgUen
        case siMsp
        case siTin
        case siVat
        case skDic
        case skIco
        case skVat
        case thCrn
        case thPrn
        case thTin
        case usEin
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.MonthlyEstimatedRevenue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.ScriptAddresses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kana: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.ScriptAddresses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kanji: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.ScriptNames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kana: Hashable, Sendable, JSON.Coded {
        public var registeredName: String?

        public init(registeredName: String? = nil) {
            self.registeredName = registeredName
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.ScriptNames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kanji: Hashable, Sendable, JSON.Coded {
        public var registeredName: String?

        public init(registeredName: String? = nil) {
            self.registeredName = registeredName
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails.Structure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cooperative": .cooperative
            case "free_zone_establishment": .freeZoneEstablishment
            case "free_zone_llc": .freeZoneLlc
            case "governmental_unit": .governmentalUnit
            case "government_instrumentality": .governmentInstrumentality
            case "incorporated_association": .incorporatedAssociation
            case "incorporated_non_profit": .incorporatedNonProfit
            case "incorporated_partnership": .incorporatedPartnership
            case "limited_liability_partnership": .limitedLiabilityPartnership
            case "llc": .llc
            case "multi_member_llc": .multiMemberLlc
            case "private_company": .privateCompany
            case "private_corporation": .privateCorporation
            case "private_partnership": .privatePartnership
            case "public_company": .publicCompany
            case "public_corporation": .publicCorporation
            case "public_listed_corporation": .publicListedCorporation
            case "public_partnership": .publicPartnership
            case "registered_charity": .registeredCharity
            case "single_member_llc": .singleMemberLlc
            case "sole_establishment": .soleEstablishment
            case "sole_proprietorship": .soleProprietorship
            case "tax_exempt_government_instrumentality": .taxExemptGovernmentInstrumentality
            case "trust": .trust
            case "unincorporated_association": .unincorporatedAssociation
            case "unincorporated_non_profit": .unincorporatedNonProfit
            case "unincorporated_partnership": .unincorporatedPartnership
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cooperative: "cooperative"
        case .freeZoneEstablishment: "free_zone_establishment"
        case .freeZoneLlc: "free_zone_llc"
        case .governmentalUnit: "governmental_unit"
        case .governmentInstrumentality: "government_instrumentality"
        case .incorporatedAssociation: "incorporated_association"
        case .incorporatedNonProfit: "incorporated_non_profit"
        case .incorporatedPartnership: "incorporated_partnership"
        case .limitedLiabilityPartnership: "limited_liability_partnership"
        case .llc: "llc"
        case .multiMemberLlc: "multi_member_llc"
        case .privateCompany: "private_company"
        case .privateCorporation: "private_corporation"
        case .privatePartnership: "private_partnership"
        case .publicCompany: "public_company"
        case .publicCorporation: "public_corporation"
        case .publicListedCorporation: "public_listed_corporation"
        case .publicPartnership: "public_partnership"
        case .registeredCharity: "registered_charity"
        case .singleMemberLlc: "single_member_llc"
        case .soleEstablishment: "sole_establishment"
        case .soleProprietorship: "sole_proprietorship"
        case .taxExemptGovernmentInstrumentality: "tax_exempt_government_instrumentality"
        case .trust: "trust"
        case .unincorporatedAssociation: "unincorporated_association"
        case .unincorporatedNonProfit: "unincorporated_non_profit"
        case .unincorporatedPartnership: "unincorporated_partnership"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalAddresses: Hashable, Sendable, JSON.Coded {
        public var purpose: Stripe.V2CoreAccount.Identity.BusinessDetails.AdditionalAddresses.Purpose
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(
            purpose: Stripe.V2CoreAccount.Identity.BusinessDetails.AdditionalAddresses.Purpose,
            city: String? = nil,
            country: String? = nil,
            line1: String? = nil,
            line2: String? = nil,
            postalCode: String? = nil,
            state: String? = nil,
            town: String? = nil
        ) {
            self.purpose = purpose
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnualRevenue: Hashable, Sendable, JSON.Coded {
        public var amount: Stripe.V2CoreAccount.Identity.BusinessDetails.AnnualRevenue.Amount?
        public var fiscalYearEnd: String?

        public init(amount: Stripe.V2CoreAccount.Identity.BusinessDetails.AnnualRevenue.Amount? = nil, fiscalYearEnd: String? = nil) {
            self.amount = amount
            self.fiscalYearEnd = fiscalYearEnd
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Documents: Hashable, Sendable, JSON.Coded {
        public var bankAccountOwnershipVerification: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification?
        public var companyLicense: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyLicense?
        public var companyMemorandumOfAssociation: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation?
        public var companyMinisterialDecree: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyMinisterialDecree?
        public var companyRegistrationVerification: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyRegistrationVerification?
        public var companyTaxIdVerification: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyTaxIdVerification?
        public var primaryVerification: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.PrimaryVerification?
        public var proofOfAddress: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfAddress?
        public var proofOfRegistration: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfRegistration?
        public var proofOfUltimateBeneficialOwnership: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership?

        public init(
            bankAccountOwnershipVerification: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification? = nil,
            companyLicense: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyLicense? = nil,
            companyMemorandumOfAssociation: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation? = nil,
            companyMinisterialDecree: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyMinisterialDecree? = nil,
            companyRegistrationVerification: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyRegistrationVerification? = nil,
            companyTaxIdVerification: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.CompanyTaxIdVerification? = nil,
            primaryVerification: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.PrimaryVerification? = nil,
            proofOfAddress: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfAddress? = nil,
            proofOfRegistration: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfRegistration? = nil,
            proofOfUltimateBeneficialOwnership: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership? = nil
        ) {
            self.bankAccountOwnershipVerification = bankAccountOwnershipVerification
            self.companyLicense = companyLicense
            self.companyMemorandumOfAssociation = companyMemorandumOfAssociation
            self.companyMinisterialDecree = companyMinisterialDecree
            self.companyRegistrationVerification = companyRegistrationVerification
            self.companyTaxIdVerification = companyTaxIdVerification
            self.primaryVerification = primaryVerification
            self.proofOfAddress = proofOfAddress
            self.proofOfRegistration = proofOfRegistration
            self.proofOfUltimateBeneficialOwnership = proofOfUltimateBeneficialOwnership
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdNumbers: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.V2CoreAccount.Identity.BusinessDetails.IdNumbers.TypeValue
        public var registrar: String?

        public init(type: Stripe.V2CoreAccount.Identity.BusinessDetails.IdNumbers.TypeValue, registrar: String? = nil) {
            self.type = type
            self.registrar = registrar
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonthlyEstimatedRevenue: Hashable, Sendable, JSON.Coded {
        public var amount: Stripe.V2CoreAccount.Identity.BusinessDetails.MonthlyEstimatedRevenue.Amount?

        public init(amount: Stripe.V2CoreAccount.Identity.BusinessDetails.MonthlyEstimatedRevenue.Amount? = nil) {
            self.amount = amount
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrationDate: Hashable, Sendable, JSON.Coded {
        public var day: Int64
        public var month: Int64
        public var year: Int64

        public init(day: Int64, month: Int64, year: Int64) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptAddresses: Hashable, Sendable, JSON.Coded {
        public var kana: Stripe.V2CoreAccount.Identity.BusinessDetails.ScriptAddresses.Kana?
        public var kanji: Stripe.V2CoreAccount.Identity.BusinessDetails.ScriptAddresses.Kanji?

        public init(kana: Stripe.V2CoreAccount.Identity.BusinessDetails.ScriptAddresses.Kana? = nil, kanji: Stripe.V2CoreAccount.Identity.BusinessDetails.ScriptAddresses.Kanji? = nil) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptNames: Hashable, Sendable, JSON.Coded {
        public var kana: Stripe.V2CoreAccount.Identity.BusinessDetails.ScriptNames.Kana?
        public var kanji: Stripe.V2CoreAccount.Identity.BusinessDetails.ScriptNames.Kanji?

        public init(kana: Stripe.V2CoreAccount.Identity.BusinessDetails.ScriptNames.Kana? = nil, kanji: Stripe.V2CoreAccount.Identity.BusinessDetails.ScriptNames.Kanji? = nil) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}

extension Stripe.V2CoreAccount.Identity.BusinessDetails {
    public enum Structure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cooperative
        case freeZoneEstablishment
        case freeZoneLlc
        case governmentalUnit
        case governmentInstrumentality
        case incorporatedAssociation
        case incorporatedNonProfit
        case incorporatedPartnership
        case limitedLiabilityPartnership
        case llc
        case multiMemberLlc
        case privateCompany
        case privateCorporation
        case privatePartnership
        case publicCompany
        case publicCorporation
        case publicListedCorporation
        case publicPartnership
        case registeredCharity
        case singleMemberLlc
        case soleEstablishment
        case soleProprietorship
        case taxExemptGovernmentInstrumentality
        case trust
        case unincorporatedAssociation
        case unincorporatedNonProfit
        case unincorporatedPartnership
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Identity.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "company": .company
            case "government_entity": .governmentEntity
            case "individual": .individual
            case "non_profit": .nonProfit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .company: "company"
        case .governmentEntity: "government_entity"
        case .individual: "individual"
        case .nonProfit: "non_profit"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.AdditionalAddresses.Purpose {
    public var description: String { rawValue }
}

extension Stripe.V2CoreAccount.Identity.Individual.AdditionalAddresses {
    public enum Purpose: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case registered
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.AdditionalNames.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "alias": .alias
            case "maiden": .maiden
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alias: "alias"
        case .maiden: "maiden"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.AdditionalNames {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alias
        case maiden
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.AdditionalTermsOfService {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Account: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ip: String?
        public var userAgent: String?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.Documents.CompanyAuthorization.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2CoreAccount.Identity.Individual.Documents.CompanyAuthorization {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.Documents.Passport.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2CoreAccount.Identity.Individual.Documents.Passport {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.Documents.PrimaryVerification.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2CoreAccount.Identity.Individual.Documents.PrimaryVerification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FrontBack: Hashable, Sendable, JSON.Coded {
        public var front: String
        public var back: String?

        public init(front: String, back: String? = nil) {
            self.front = front
            self.back = back
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.Documents.PrimaryVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case frontBack = "front_back"
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.Documents.SecondaryVerification.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2CoreAccount.Identity.Individual.Documents.SecondaryVerification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FrontBack: Hashable, Sendable, JSON.Coded {
        public var front: String
        public var back: String?

        public init(front: String, back: String? = nil) {
            self.front = front
            self.back = back
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.Documents.SecondaryVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case frontBack = "front_back"
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.Documents.Visa.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2CoreAccount.Identity.Individual.Documents.Visa {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyAuthorization: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: Stripe.V2CoreAccount.Identity.Individual.Documents.CompanyAuthorization.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: Stripe.V2CoreAccount.Identity.Individual.Documents.CompanyAuthorization.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Passport: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: Stripe.V2CoreAccount.Identity.Individual.Documents.Passport.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: Stripe.V2CoreAccount.Identity.Individual.Documents.Passport.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrimaryVerification: Hashable, Sendable, JSON.Coded {
        public var frontBack: Stripe.V2CoreAccount.Identity.Individual.Documents.PrimaryVerification.FrontBack
        public let type: Stripe.V2CoreAccount.Identity.Individual.Documents.PrimaryVerification.TypeValue

        public init(frontBack: Stripe.V2CoreAccount.Identity.Individual.Documents.PrimaryVerification.FrontBack) {
            self.frontBack = frontBack
            self.type = .frontBack
        }

        private init(
            frontBack: Stripe.V2CoreAccount.Identity.Individual.Documents.PrimaryVerification.FrontBack,
            type: Stripe.V2CoreAccount.Identity.Individual.Documents.PrimaryVerification.TypeValue
        ) {
            self.frontBack = frontBack
            self.type = type
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecondaryVerification: Hashable, Sendable, JSON.Coded {
        public var frontBack: Stripe.V2CoreAccount.Identity.Individual.Documents.SecondaryVerification.FrontBack
        public let type: Stripe.V2CoreAccount.Identity.Individual.Documents.SecondaryVerification.TypeValue

        public init(frontBack: Stripe.V2CoreAccount.Identity.Individual.Documents.SecondaryVerification.FrontBack) {
            self.frontBack = frontBack
            self.type = .frontBack
        }

        private init(
            frontBack: Stripe.V2CoreAccount.Identity.Individual.Documents.SecondaryVerification.FrontBack,
            type: Stripe.V2CoreAccount.Identity.Individual.Documents.SecondaryVerification.TypeValue
        ) {
            self.frontBack = frontBack
            self.type = type
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Visa: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: Stripe.V2CoreAccount.Identity.Individual.Documents.Visa.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: Stripe.V2CoreAccount.Identity.Individual.Documents.Visa.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.IdNumbers.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ae_eid": .aeEid
            case "ao_nif": .aoNif
            case "ar_cuil": .arCuil
            case "ar_dni": .arDni
            case "at_stn": .atStn
            case "az_tin": .azTin
            case "bd_brc": .bdBrc
            case "bd_etin": .bdEtin
            case "bd_nid": .bdNid
            case "be_nrn": .beNrn
            case "bg_ucn": .bgUcn
            case "bn_nric": .bnNric
            case "br_cpf": .brCpf
            case "ca_sin": .caSin
            case "ch_oasi": .chOasi
            case "cl_rut": .clRut
            case "cn_pp": .cnPp
            case "co_nuip": .coNuip
            case "cr_ci": .crCi
            case "cr_cpf": .crCpf
            case "cr_dimex": .crDimex
            case "cr_nite": .crNite
            case "cy_tic": .cyTic
            case "cz_rc": .czRc
            case "de_stn": .deStn
            case "dk_cpr": .dkCpr
            case "do_cie": .doCie
            case "do_rcn": .doRcn
            case "ec_ci": .ecCi
            case "ee_ik": .eeIk
            case "es_nif": .esNif
            case "fi_hetu": .fiHetu
            case "fr_nir": .frNir
            case "gb_nino": .gbNino
            case "gr_afm": .grAfm
            case "gt_nit": .gtNit
            case "hk_id": .hkId
            case "hr_oib": .hrOib
            case "hu_ad": .huAd
            case "id_nik": .idNik
            case "ie_ppsn": .iePpsn
            case "is_kt": .isKt
            case "it_cf": .itCf
            case "jp_inc": .jpInc
            case "ke_pin": .kePin
            case "kz_iin": .kzIin
            case "li_peid": .liPeid
            case "lt_ak": .ltAk
            case "lu_nif": .luNif
            case "lv_pk": .lvPk
            case "mx_rfc": .mxRfc
            case "my_nric": .myNric
            case "mz_nuit": .mzNuit
            case "ng_nin": .ngNin
            case "nl_bsn": .nlBsn
            case "no_nin": .noNin
            case "nz_ird": .nzIrd
            case "pe_dni": .peDni
            case "pk_cnic": .pkCnic
            case "pk_snic": .pkSnic
            case "pl_pesel": .plPesel
            case "pt_nif": .ptNif
            case "ro_cnp": .roCnp
            case "rs_jmbg": .rsJmbg
            case "sa_tin": .saTin
            case "se_pin": .sePin
            case "sg_fin": .sgFin
            case "sg_nric": .sgNric
            case "sk_dic": .skDic
            case "th_lc": .thLc
            case "th_pin": .thPin
            case "tr_tin": .trTin
            case "us_itin": .usItin
            case "us_itin_last_4": .usItinLast4
            case "us_ssn": .usSsn
            case "us_ssn_last_4": .usSsnLast4
            case "uy_dni": .uyDni
            case "za_id": .zaId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aeEid: "ae_eid"
        case .aoNif: "ao_nif"
        case .arCuil: "ar_cuil"
        case .arDni: "ar_dni"
        case .atStn: "at_stn"
        case .azTin: "az_tin"
        case .bdBrc: "bd_brc"
        case .bdEtin: "bd_etin"
        case .bdNid: "bd_nid"
        case .beNrn: "be_nrn"
        case .bgUcn: "bg_ucn"
        case .bnNric: "bn_nric"
        case .brCpf: "br_cpf"
        case .caSin: "ca_sin"
        case .chOasi: "ch_oasi"
        case .clRut: "cl_rut"
        case .cnPp: "cn_pp"
        case .coNuip: "co_nuip"
        case .crCi: "cr_ci"
        case .crCpf: "cr_cpf"
        case .crDimex: "cr_dimex"
        case .crNite: "cr_nite"
        case .cyTic: "cy_tic"
        case .czRc: "cz_rc"
        case .deStn: "de_stn"
        case .dkCpr: "dk_cpr"
        case .doCie: "do_cie"
        case .doRcn: "do_rcn"
        case .ecCi: "ec_ci"
        case .eeIk: "ee_ik"
        case .esNif: "es_nif"
        case .fiHetu: "fi_hetu"
        case .frNir: "fr_nir"
        case .gbNino: "gb_nino"
        case .grAfm: "gr_afm"
        case .gtNit: "gt_nit"
        case .hkId: "hk_id"
        case .hrOib: "hr_oib"
        case .huAd: "hu_ad"
        case .idNik: "id_nik"
        case .iePpsn: "ie_ppsn"
        case .isKt: "is_kt"
        case .itCf: "it_cf"
        case .jpInc: "jp_inc"
        case .kePin: "ke_pin"
        case .kzIin: "kz_iin"
        case .liPeid: "li_peid"
        case .ltAk: "lt_ak"
        case .luNif: "lu_nif"
        case .lvPk: "lv_pk"
        case .mxRfc: "mx_rfc"
        case .myNric: "my_nric"
        case .mzNuit: "mz_nuit"
        case .ngNin: "ng_nin"
        case .nlBsn: "nl_bsn"
        case .noNin: "no_nin"
        case .nzIrd: "nz_ird"
        case .peDni: "pe_dni"
        case .pkCnic: "pk_cnic"
        case .pkSnic: "pk_snic"
        case .plPesel: "pl_pesel"
        case .ptNif: "pt_nif"
        case .roCnp: "ro_cnp"
        case .rsJmbg: "rs_jmbg"
        case .saTin: "sa_tin"
        case .sePin: "se_pin"
        case .sgFin: "sg_fin"
        case .sgNric: "sg_nric"
        case .skDic: "sk_dic"
        case .thLc: "th_lc"
        case .thPin: "th_pin"
        case .trTin: "tr_tin"
        case .usItin: "us_itin"
        case .usItinLast4: "us_itin_last_4"
        case .usSsn: "us_ssn"
        case .usSsnLast4: "us_ssn_last_4"
        case .uyDni: "uy_dni"
        case .zaId: "za_id"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.IdNumbers {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aeEid
        case aoNif
        case arCuil
        case arDni
        case atStn
        case azTin
        case bdBrc
        case bdEtin
        case bdNid
        case beNrn
        case bgUcn
        case bnNric
        case brCpf
        case caSin
        case chOasi
        case clRut
        case cnPp
        case coNuip
        case crCi
        case crCpf
        case crDimex
        case crNite
        case cyTic
        case czRc
        case deStn
        case dkCpr
        case doCie
        case doRcn
        case ecCi
        case eeIk
        case esNif
        case fiHetu
        case frNir
        case gbNino
        case grAfm
        case gtNit
        case hkId
        case hrOib
        case huAd
        case idNik
        case iePpsn
        case isKt
        case itCf
        case jpInc
        case kePin
        case kzIin
        case liPeid
        case ltAk
        case luNif
        case lvPk
        case mxRfc
        case myNric
        case mzNuit
        case ngNin
        case nlBsn
        case noNin
        case nzIrd
        case peDni
        case pkCnic
        case pkSnic
        case plPesel
        case ptNif
        case roCnp
        case rsJmbg
        case saTin
        case sePin
        case sgFin
        case sgNric
        case skDic
        case thLc
        case thPin
        case trTin
        case usItin
        case usItinLast4
        case usSsn
        case usSsnLast4
        case uyDni
        case zaId
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.LegalGender {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "female": .female
            case "male": .male
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .female: "female"
        case .male: "male"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.PoliticalExposure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "existing": .existing
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .existing: "existing"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.ScriptAddresses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kana: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.ScriptAddresses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kanji: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.ScriptNames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kana: Hashable, Sendable, JSON.Coded {
        public var givenName: String?
        public var surname: String?

        public init(givenName: String? = nil, surname: String? = nil) {
            self.givenName = givenName
            self.surname = surname
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual.ScriptNames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kanji: Hashable, Sendable, JSON.Coded {
        public var givenName: String?
        public var surname: String?

        public init(givenName: String? = nil, surname: String? = nil) {
            self.givenName = givenName
            self.surname = surname
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalAddresses: Hashable, Sendable, JSON.Coded {
        public let purpose: Stripe.V2CoreAccount.Identity.Individual.AdditionalAddresses.Purpose
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
            self.purpose = .registered
        }

        private init(
            purpose: Stripe.V2CoreAccount.Identity.Individual.AdditionalAddresses.Purpose,
            city: String?,
            country: String?,
            line1: String?,
            line2: String?,
            postalCode: String?,
            state: String?,
            town: String?
        ) {
            self.purpose = purpose
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalNames: Hashable, Sendable, JSON.Coded {
        public var purpose: Stripe.V2CoreAccount.Identity.Individual.AdditionalNames.Purpose
        public var fullName: String?
        public var givenName: String?
        public var surname: String?

        public init(purpose: Stripe.V2CoreAccount.Identity.Individual.AdditionalNames.Purpose, fullName: String? = nil, givenName: String? = nil, surname: String? = nil) {
            self.purpose = purpose
            self.fullName = fullName
            self.givenName = givenName
            self.surname = surname
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalTermsOfService: Hashable, Sendable, JSON.Coded {
        public var account: Stripe.V2CoreAccount.Identity.Individual.AdditionalTermsOfService.Account?

        public init(account: Stripe.V2CoreAccount.Identity.Individual.AdditionalTermsOfService.Account? = nil) {
            self.account = account
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateOfBirth: Hashable, Sendable, JSON.Coded {
        public var day: Int64
        public var month: Int64
        public var year: Int64

        public init(day: Int64, month: Int64, year: Int64) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Documents: Hashable, Sendable, JSON.Coded {
        public var companyAuthorization: Stripe.V2CoreAccount.Identity.Individual.Documents.CompanyAuthorization?
        public var passport: Stripe.V2CoreAccount.Identity.Individual.Documents.Passport?
        public var primaryVerification: Stripe.V2CoreAccount.Identity.Individual.Documents.PrimaryVerification?
        public var secondaryVerification: Stripe.V2CoreAccount.Identity.Individual.Documents.SecondaryVerification?
        public var visa: Stripe.V2CoreAccount.Identity.Individual.Documents.Visa?

        public init(
            companyAuthorization: Stripe.V2CoreAccount.Identity.Individual.Documents.CompanyAuthorization? = nil,
            passport: Stripe.V2CoreAccount.Identity.Individual.Documents.Passport? = nil,
            primaryVerification: Stripe.V2CoreAccount.Identity.Individual.Documents.PrimaryVerification? = nil,
            secondaryVerification: Stripe.V2CoreAccount.Identity.Individual.Documents.SecondaryVerification? = nil,
            visa: Stripe.V2CoreAccount.Identity.Individual.Documents.Visa? = nil
        ) {
            self.companyAuthorization = companyAuthorization
            self.passport = passport
            self.primaryVerification = primaryVerification
            self.secondaryVerification = secondaryVerification
            self.visa = visa
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdNumbers: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.V2CoreAccount.Identity.Individual.IdNumbers.TypeValue

        public init(type: Stripe.V2CoreAccount.Identity.Individual.IdNumbers.TypeValue) {
            self.type = type
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual {
    public enum LegalGender: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case female
        case male
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Identity.Individual {
    public enum PoliticalExposure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case existing
        case none
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Relationship: Hashable, Sendable, JSON.Coded {
        public var authorizer: Bool?
        public var director: Bool?
        public var executive: Bool?
        public var legalGuardian: Bool?
        public var owner: Bool?
        public var percentOwnership: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var representative: Bool?
        public var title: String?

        public init(
            authorizer: Bool? = nil,
            director: Bool? = nil,
            executive: Bool? = nil,
            legalGuardian: Bool? = nil,
            owner: Bool? = nil,
            percentOwnership: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            representative: Bool? = nil,
            title: String? = nil
        ) {
            self.authorizer = authorizer
            self.director = director
            self.executive = executive
            self.legalGuardian = legalGuardian
            self.owner = owner
            self.percentOwnership = percentOwnership
            self.representative = representative
            self.title = title
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptAddresses: Hashable, Sendable, JSON.Coded {
        public var kana: Stripe.V2CoreAccount.Identity.Individual.ScriptAddresses.Kana?
        public var kanji: Stripe.V2CoreAccount.Identity.Individual.ScriptAddresses.Kanji?

        public init(kana: Stripe.V2CoreAccount.Identity.Individual.ScriptAddresses.Kana? = nil, kanji: Stripe.V2CoreAccount.Identity.Individual.ScriptAddresses.Kanji? = nil) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}

extension Stripe.V2CoreAccount.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptNames: Hashable, Sendable, JSON.Coded {
        public var kana: Stripe.V2CoreAccount.Identity.Individual.ScriptNames.Kana?
        public var kanji: Stripe.V2CoreAccount.Identity.Individual.ScriptNames.Kanji?

        public init(kana: Stripe.V2CoreAccount.Identity.Individual.ScriptNames.Kana? = nil, kanji: Stripe.V2CoreAccount.Identity.Individual.ScriptNames.Kanji? = nil) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}

extension Stripe.V2CoreAccount.Identity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attestations: Hashable, Sendable, JSON.Coded {
        public var directorshipDeclaration: Stripe.V2CoreAccount.Identity.Attestations.DirectorshipDeclaration?
        public var ownershipDeclaration: Stripe.V2CoreAccount.Identity.Attestations.OwnershipDeclaration?
        public var personsProvided: Stripe.V2CoreAccount.Identity.Attestations.PersonsProvided?
        public var representativeDeclaration: Stripe.V2CoreAccount.Identity.Attestations.RepresentativeDeclaration?
        public var termsOfService: Stripe.V2CoreAccount.Identity.Attestations.TermsOfService?

        public init(
            directorshipDeclaration: Stripe.V2CoreAccount.Identity.Attestations.DirectorshipDeclaration? = nil,
            ownershipDeclaration: Stripe.V2CoreAccount.Identity.Attestations.OwnershipDeclaration? = nil,
            personsProvided: Stripe.V2CoreAccount.Identity.Attestations.PersonsProvided? = nil,
            representativeDeclaration: Stripe.V2CoreAccount.Identity.Attestations.RepresentativeDeclaration? = nil,
            termsOfService: Stripe.V2CoreAccount.Identity.Attestations.TermsOfService? = nil
        ) {
            self.directorshipDeclaration = directorshipDeclaration
            self.ownershipDeclaration = ownershipDeclaration
            self.personsProvided = personsProvided
            self.representativeDeclaration = representativeDeclaration
            self.termsOfService = termsOfService
        }
    }
}

extension Stripe.V2CoreAccount.Identity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessDetails: Hashable, Sendable, JSON.Coded {
        public var additionalAddresses: [Stripe.V2CoreAccount.Identity.BusinessDetails.AdditionalAddresses]?
        public var address: Stripe.V2CoreAccount.Identity.BusinessDetails.Address?
        public var annualRevenue: Stripe.V2CoreAccount.Identity.BusinessDetails.AnnualRevenue?
        public var documents: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents?
        public var estimatedWorkerCount: Int64?
        public var idNumbers: [Stripe.V2CoreAccount.Identity.BusinessDetails.IdNumbers]?
        public var monthlyEstimatedRevenue: Stripe.V2CoreAccount.Identity.BusinessDetails.MonthlyEstimatedRevenue?
        public var phone: String?
        public var registeredName: String?
        public var registrationDate: Stripe.V2CoreAccount.Identity.BusinessDetails.RegistrationDate?
        public var scriptAddresses: Stripe.V2CoreAccount.Identity.BusinessDetails.ScriptAddresses?
        public var scriptNames: Stripe.V2CoreAccount.Identity.BusinessDetails.ScriptNames?
        public var structure: Stripe.V2CoreAccount.Identity.BusinessDetails.Structure?

        @inline(never)
        public init(
            additionalAddresses: [Stripe.V2CoreAccount.Identity.BusinessDetails.AdditionalAddresses]? = nil,
            address: Stripe.V2CoreAccount.Identity.BusinessDetails.Address? = nil,
            annualRevenue: Stripe.V2CoreAccount.Identity.BusinessDetails.AnnualRevenue? = nil,
            documents: Stripe.V2CoreAccount.Identity.BusinessDetails.Documents? = nil,
            estimatedWorkerCount: Int64? = nil,
            idNumbers: [Stripe.V2CoreAccount.Identity.BusinessDetails.IdNumbers]? = nil,
            monthlyEstimatedRevenue: Stripe.V2CoreAccount.Identity.BusinessDetails.MonthlyEstimatedRevenue? = nil,
            phone: String? = nil,
            registeredName: String? = nil,
            registrationDate: Stripe.V2CoreAccount.Identity.BusinessDetails.RegistrationDate? = nil,
            scriptAddresses: Stripe.V2CoreAccount.Identity.BusinessDetails.ScriptAddresses? = nil,
            scriptNames: Stripe.V2CoreAccount.Identity.BusinessDetails.ScriptNames? = nil,
            structure: Stripe.V2CoreAccount.Identity.BusinessDetails.Structure? = nil
        ) {
            self.additionalAddresses = additionalAddresses
            self.address = address
            self.annualRevenue = annualRevenue
            self.documents = documents
            self.estimatedWorkerCount = estimatedWorkerCount
            self.idNumbers = idNumbers
            self.monthlyEstimatedRevenue = monthlyEstimatedRevenue
            self.phone = phone
            self.registeredName = registeredName
            self.registrationDate = registrationDate
            self.scriptAddresses = scriptAddresses
            self.scriptNames = scriptNames
            self.structure = structure
        }
    }
}

extension Stripe.V2CoreAccount.Identity {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case company
        case governmentEntity
        case individual
        case nonProfit
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Identity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Individual: Hashable, Sendable, JSON.Coded {
        public var account: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var object: String
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var additionalAddresses: [Stripe.V2CoreAccount.Identity.Individual.AdditionalAddresses]?
        public var additionalNames: [Stripe.V2CoreAccount.Identity.Individual.AdditionalNames]?
        public var additionalTermsOfService: Stripe.V2CoreAccount.Identity.Individual.AdditionalTermsOfService?
        public var address: Stripe.V2CoreAccount.Identity.Individual.Address?
        public var dateOfBirth: Stripe.V2CoreAccount.Identity.Individual.DateOfBirth?
        public var documents: Stripe.V2CoreAccount.Identity.Individual.Documents?
        public var email: String?
        public var givenName: String?
        public var idNumbers: [Stripe.V2CoreAccount.Identity.Individual.IdNumbers]?
        public var legalGender: Stripe.V2CoreAccount.Identity.Individual.LegalGender?
        public var metadata: [String: String]?
        public var nationalities: [String]?
        public var phone: String?
        public var politicalExposure: Stripe.V2CoreAccount.Identity.Individual.PoliticalExposure?
        public var relationship: Stripe.V2CoreAccount.Identity.Individual.Relationship?
        public var scriptAddresses: Stripe.V2CoreAccount.Identity.Individual.ScriptAddresses?
        public var scriptNames: Stripe.V2CoreAccount.Identity.Individual.ScriptNames?
        public var surname: String?

        @inline(never)
        public init(
            account: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            object: String,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            additionalAddresses: [Stripe.V2CoreAccount.Identity.Individual.AdditionalAddresses]? = nil,
            additionalNames: [Stripe.V2CoreAccount.Identity.Individual.AdditionalNames]? = nil,
            additionalTermsOfService: Stripe.V2CoreAccount.Identity.Individual.AdditionalTermsOfService? = nil,
            address: Stripe.V2CoreAccount.Identity.Individual.Address? = nil,
            dateOfBirth: Stripe.V2CoreAccount.Identity.Individual.DateOfBirth? = nil,
            documents: Stripe.V2CoreAccount.Identity.Individual.Documents? = nil,
            email: String? = nil,
            givenName: String? = nil,
            idNumbers: [Stripe.V2CoreAccount.Identity.Individual.IdNumbers]? = nil,
            legalGender: Stripe.V2CoreAccount.Identity.Individual.LegalGender? = nil,
            metadata: [String: String]? = nil,
            nationalities: [String]? = nil,
            phone: String? = nil,
            politicalExposure: Stripe.V2CoreAccount.Identity.Individual.PoliticalExposure? = nil,
            relationship: Stripe.V2CoreAccount.Identity.Individual.Relationship? = nil,
            scriptAddresses: Stripe.V2CoreAccount.Identity.Individual.ScriptAddresses? = nil,
            scriptNames: Stripe.V2CoreAccount.Identity.Individual.ScriptNames? = nil,
            surname: String? = nil
        ) {
            self.account = account
            self.created = created
            self.id = id
            self.object = object
            self.updated = updated
            self.additionalAddresses = additionalAddresses
            self.additionalNames = additionalNames
            self.additionalTermsOfService = additionalTermsOfService
            self.address = address
            self.dateOfBirth = dateOfBirth
            self.documents = documents
            self.email = email
            self.givenName = givenName
            self.idNumbers = idNumbers
            self.legalGender = legalGender
            self.metadata = metadata
            self.nationalities = nationalities
            self.phone = phone
            self.politicalExposure = politicalExposure
            self.relationship = relationship
            self.scriptAddresses = scriptAddresses
            self.scriptNames = scriptNames
            self.surname = surname
        }
    }
}

extension Stripe.V2CoreAccount.Object {
    public var description: String { rawValue }
}

extension Stripe.V2CoreAccount.Rejection.PlatformRejection.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credit": .credit
            case "fraud": .fraud
            case "fraud_no_intent_to_fulfill": .fraudNoIntentToFulfill
            case "fraud_other": .fraudOther
            case "fraud_payment_method_casher": .fraudPaymentMethodCasher
            case "fraud_payment_method_tester": .fraudPaymentMethodTester
            case "other": .other
            case "terms_of_service": .termsOfService
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "credit"
        case .fraud: "fraud"
        case .fraudNoIntentToFulfill: "fraud_no_intent_to_fulfill"
        case .fraudOther: "fraud_other"
        case .fraudPaymentMethodCasher: "fraud_payment_method_casher"
        case .fraudPaymentMethodTester: "fraud_payment_method_tester"
        case .other: "other"
        case .termsOfService: "terms_of_service"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Rejection.PlatformRejection {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case fraud
        case fraudNoIntentToFulfill
        case fraudOther
        case fraudPaymentMethodCasher
        case fraudPaymentMethodTester
        case other
        case termsOfService
        case otherValue(String)
    }
}

extension Stripe.V2CoreAccount.Rejection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformRejection: Hashable, Sendable, JSON.Coded {
        public var reason: Stripe.V2CoreAccount.Rejection.PlatformRejection.Reason

        public init(reason: Stripe.V2CoreAccount.Rejection.PlatformRejection.Reason) {
            self.reason = reason
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Alternatives.Options.Entries.AwaitingActionFrom {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stripe": .stripe
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stripe: "stripe"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Alternatives.Options.Entries.Errors.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invalid_address_city_state_postal_code": .invalidAddressCityStatePostalCode
            case "invalid_address_cmra_address": .invalidAddressCmraAddress
            case "invalid_address_highway_contract_box": .invalidAddressHighwayContractBox
            case "invalid_address_private_mailbox": .invalidAddressPrivateMailbox
            case "invalid_address_registered_agent_address": .invalidAddressRegisteredAgentAddress
            case "invalid_business_profile_name": .invalidBusinessProfileName
            case "invalid_business_profile_name_denylisted": .invalidBusinessProfileNameDenylisted
            case "invalid_company_name_denylisted": .invalidCompanyNameDenylisted
            case "invalid_dob_age_over_maximum": .invalidDobAgeOverMaximum
            case "invalid_dob_age_under_18": .invalidDobAgeUnder18
            case "invalid_dob_age_under_minimum": .invalidDobAgeUnderMinimum
            case "invalid_product_description_length": .invalidProductDescriptionLength
            case "invalid_product_description_url_match": .invalidProductDescriptionUrlMatch
            case "invalid_representative_country": .invalidRepresentativeCountry
            case "invalid_statement_descriptor_business_mismatch": .invalidStatementDescriptorBusinessMismatch
            case "invalid_statement_descriptor_denylisted": .invalidStatementDescriptorDenylisted
            case "invalid_statement_descriptor_length": .invalidStatementDescriptorLength
            case "invalid_statement_descriptor_prefix_denylisted": .invalidStatementDescriptorPrefixDenylisted
            case "invalid_statement_descriptor_prefix_mismatch": .invalidStatementDescriptorPrefixMismatch
            case "invalid_street_address": .invalidStreetAddress
            case "invalid_tax_id": .invalidTaxId
            case "invalid_tax_id_format": .invalidTaxIdFormat
            case "invalid_tos_acceptance": .invalidTosAcceptance
            case "invalid_url_denylisted": .invalidUrlDenylisted
            case "invalid_url_format": .invalidUrlFormat
            case "invalid_url_website_business_information_mismatch": .invalidUrlWebsiteBusinessInformationMismatch
            case "invalid_url_website_empty": .invalidUrlWebsiteEmpty
            case "invalid_url_website_inaccessible": .invalidUrlWebsiteInaccessible
            case "invalid_url_website_inaccessible_geoblocked": .invalidUrlWebsiteInaccessibleGeoblocked
            case "invalid_url_website_inaccessible_password_protected": .invalidUrlWebsiteInaccessiblePasswordProtected
            case "invalid_url_website_incomplete": .invalidUrlWebsiteIncomplete
            case "invalid_url_website_incomplete_cancellation_policy": .invalidUrlWebsiteIncompleteCancellationPolicy
            case "invalid_url_website_incomplete_customer_service_details": .invalidUrlWebsiteIncompleteCustomerServiceDetails
            case "invalid_url_website_incomplete_legal_restrictions": .invalidUrlWebsiteIncompleteLegalRestrictions
            case "invalid_url_website_incomplete_refund_policy": .invalidUrlWebsiteIncompleteRefundPolicy
            case "invalid_url_website_incomplete_return_policy": .invalidUrlWebsiteIncompleteReturnPolicy
            case "invalid_url_website_incomplete_terms_and_conditions": .invalidUrlWebsiteIncompleteTermsAndConditions
            case "invalid_url_website_incomplete_under_construction": .invalidUrlWebsiteIncompleteUnderConstruction
            case "invalid_url_website_other": .invalidUrlWebsiteOther
            case "invalid_url_web_presence_detected": .invalidUrlWebPresenceDetected
            case "invalid_value_other": .invalidValueOther
            case "unresolvable_ip_address": .unresolvableIpAddress
            case "unresolvable_postal_code": .unresolvablePostalCode
            case "verification_directors_mismatch": .verificationDirectorsMismatch
            case "verification_document_address_mismatch": .verificationDocumentAddressMismatch
            case "verification_document_address_missing": .verificationDocumentAddressMissing
            case "verification_document_corrupt": .verificationDocumentCorrupt
            case "verification_document_country_not_supported": .verificationDocumentCountryNotSupported
            case "verification_document_directors_mismatch": .verificationDocumentDirectorsMismatch
            case "verification_document_dob_mismatch": .verificationDocumentDobMismatch
            case "verification_document_duplicate_type": .verificationDocumentDuplicateType
            case "verification_document_expired": .verificationDocumentExpired
            case "verification_document_failed_copy": .verificationDocumentFailedCopy
            case "verification_document_failed_greyscale": .verificationDocumentFailedGreyscale
            case "verification_document_failed_other": .verificationDocumentFailedOther
            case "verification_document_failed_test_mode": .verificationDocumentFailedTestMode
            case "verification_document_fraudulent": .verificationDocumentFraudulent
            case "verification_document_id_number_mismatch": .verificationDocumentIdNumberMismatch
            case "verification_document_id_number_missing": .verificationDocumentIdNumberMissing
            case "verification_document_incomplete": .verificationDocumentIncomplete
            case "verification_document_invalid": .verificationDocumentInvalid
            case "verification_document_issue_or_expiry_date_missing": .verificationDocumentIssueOrExpiryDateMissing
            case "verification_document_manipulated": .verificationDocumentManipulated
            case "verification_document_missing_back": .verificationDocumentMissingBack
            case "verification_document_missing_front": .verificationDocumentMissingFront
            case "verification_document_name_mismatch": .verificationDocumentNameMismatch
            case "verification_document_name_missing": .verificationDocumentNameMissing
            case "verification_document_nationality_mismatch": .verificationDocumentNationalityMismatch
            case "verification_document_not_readable": .verificationDocumentNotReadable
            case "verification_document_not_signed": .verificationDocumentNotSigned
            case "verification_document_not_uploaded": .verificationDocumentNotUploaded
            case "verification_document_photo_mismatch": .verificationDocumentPhotoMismatch
            case "verification_document_too_large": .verificationDocumentTooLarge
            case "verification_document_type_not_supported": .verificationDocumentTypeNotSupported
            case "verification_extraneous_directors": .verificationExtraneousDirectors
            case "verification_failed_address_match": .verificationFailedAddressMatch
            case "verification_failed_business_iec_number": .verificationFailedBusinessIecNumber
            case "verification_failed_document_match": .verificationFailedDocumentMatch
            case "verification_failed_id_number_match": .verificationFailedIdNumberMatch
            case "verification_failed_keyed_identity": .verificationFailedKeyedIdentity
            case "verification_failed_keyed_match": .verificationFailedKeyedMatch
            case "verification_failed_name_match": .verificationFailedNameMatch
            case "verification_failed_other": .verificationFailedOther
            case "verification_failed_representative_authority": .verificationFailedRepresentativeAuthority
            case "verification_failed_residential_address": .verificationFailedResidentialAddress
            case "verification_failed_tax_id_match": .verificationFailedTaxIdMatch
            case "verification_failed_tax_id_not_issued": .verificationFailedTaxIdNotIssued
            case "verification_missing_directors": .verificationMissingDirectors
            case "verification_missing_executives": .verificationMissingExecutives
            case "verification_missing_owners": .verificationMissingOwners
            case "verification_requires_additional_memorandum_of_associations": .verificationRequiresAdditionalMemorandumOfAssociations
            case "verification_requires_additional_proof_of_registration": .verificationRequiresAdditionalProofOfRegistration
            case "verification_selfie_document_missing_photo": .verificationSelfieDocumentMissingPhoto
            case "verification_selfie_face_mismatch": .verificationSelfieFaceMismatch
            case "verification_selfie_manipulated": .verificationSelfieManipulated
            case "verification_selfie_unverified_other": .verificationSelfieUnverifiedOther
            case "verification_supportability": .verificationSupportability
            case "verification_token_stale": .verificationTokenStale
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalidAddressCityStatePostalCode: "invalid_address_city_state_postal_code"
        case .invalidAddressCmraAddress: "invalid_address_cmra_address"
        case .invalidAddressHighwayContractBox: "invalid_address_highway_contract_box"
        case .invalidAddressPrivateMailbox: "invalid_address_private_mailbox"
        case .invalidAddressRegisteredAgentAddress: "invalid_address_registered_agent_address"
        case .invalidBusinessProfileName: "invalid_business_profile_name"
        case .invalidBusinessProfileNameDenylisted: "invalid_business_profile_name_denylisted"
        case .invalidCompanyNameDenylisted: "invalid_company_name_denylisted"
        case .invalidDobAgeOverMaximum: "invalid_dob_age_over_maximum"
        case .invalidDobAgeUnder18: "invalid_dob_age_under_18"
        case .invalidDobAgeUnderMinimum: "invalid_dob_age_under_minimum"
        case .invalidProductDescriptionLength: "invalid_product_description_length"
        case .invalidProductDescriptionUrlMatch: "invalid_product_description_url_match"
        case .invalidRepresentativeCountry: "invalid_representative_country"
        case .invalidStatementDescriptorBusinessMismatch: "invalid_statement_descriptor_business_mismatch"
        case .invalidStatementDescriptorDenylisted: "invalid_statement_descriptor_denylisted"
        case .invalidStatementDescriptorLength: "invalid_statement_descriptor_length"
        case .invalidStatementDescriptorPrefixDenylisted: "invalid_statement_descriptor_prefix_denylisted"
        case .invalidStatementDescriptorPrefixMismatch: "invalid_statement_descriptor_prefix_mismatch"
        case .invalidStreetAddress: "invalid_street_address"
        case .invalidTaxId: "invalid_tax_id"
        case .invalidTaxIdFormat: "invalid_tax_id_format"
        case .invalidTosAcceptance: "invalid_tos_acceptance"
        case .invalidUrlDenylisted: "invalid_url_denylisted"
        case .invalidUrlFormat: "invalid_url_format"
        case .invalidUrlWebsiteBusinessInformationMismatch: "invalid_url_website_business_information_mismatch"
        case .invalidUrlWebsiteEmpty: "invalid_url_website_empty"
        case .invalidUrlWebsiteInaccessible: "invalid_url_website_inaccessible"
        case .invalidUrlWebsiteInaccessibleGeoblocked: "invalid_url_website_inaccessible_geoblocked"
        case .invalidUrlWebsiteInaccessiblePasswordProtected: "invalid_url_website_inaccessible_password_protected"
        case .invalidUrlWebsiteIncomplete: "invalid_url_website_incomplete"
        case .invalidUrlWebsiteIncompleteCancellationPolicy: "invalid_url_website_incomplete_cancellation_policy"
        case .invalidUrlWebsiteIncompleteCustomerServiceDetails: "invalid_url_website_incomplete_customer_service_details"
        case .invalidUrlWebsiteIncompleteLegalRestrictions: "invalid_url_website_incomplete_legal_restrictions"
        case .invalidUrlWebsiteIncompleteRefundPolicy: "invalid_url_website_incomplete_refund_policy"
        case .invalidUrlWebsiteIncompleteReturnPolicy: "invalid_url_website_incomplete_return_policy"
        case .invalidUrlWebsiteIncompleteTermsAndConditions: "invalid_url_website_incomplete_terms_and_conditions"
        case .invalidUrlWebsiteIncompleteUnderConstruction: "invalid_url_website_incomplete_under_construction"
        case .invalidUrlWebsiteOther: "invalid_url_website_other"
        case .invalidUrlWebPresenceDetected: "invalid_url_web_presence_detected"
        case .invalidValueOther: "invalid_value_other"
        case .unresolvableIpAddress: "unresolvable_ip_address"
        case .unresolvablePostalCode: "unresolvable_postal_code"
        case .verificationDirectorsMismatch: "verification_directors_mismatch"
        case .verificationDocumentAddressMismatch: "verification_document_address_mismatch"
        case .verificationDocumentAddressMissing: "verification_document_address_missing"
        case .verificationDocumentCorrupt: "verification_document_corrupt"
        case .verificationDocumentCountryNotSupported: "verification_document_country_not_supported"
        case .verificationDocumentDirectorsMismatch: "verification_document_directors_mismatch"
        case .verificationDocumentDobMismatch: "verification_document_dob_mismatch"
        case .verificationDocumentDuplicateType: "verification_document_duplicate_type"
        case .verificationDocumentExpired: "verification_document_expired"
        case .verificationDocumentFailedCopy: "verification_document_failed_copy"
        case .verificationDocumentFailedGreyscale: "verification_document_failed_greyscale"
        case .verificationDocumentFailedOther: "verification_document_failed_other"
        case .verificationDocumentFailedTestMode: "verification_document_failed_test_mode"
        case .verificationDocumentFraudulent: "verification_document_fraudulent"
        case .verificationDocumentIdNumberMismatch: "verification_document_id_number_mismatch"
        case .verificationDocumentIdNumberMissing: "verification_document_id_number_missing"
        case .verificationDocumentIncomplete: "verification_document_incomplete"
        case .verificationDocumentInvalid: "verification_document_invalid"
        case .verificationDocumentIssueOrExpiryDateMissing: "verification_document_issue_or_expiry_date_missing"
        case .verificationDocumentManipulated: "verification_document_manipulated"
        case .verificationDocumentMissingBack: "verification_document_missing_back"
        case .verificationDocumentMissingFront: "verification_document_missing_front"
        case .verificationDocumentNameMismatch: "verification_document_name_mismatch"
        case .verificationDocumentNameMissing: "verification_document_name_missing"
        case .verificationDocumentNationalityMismatch: "verification_document_nationality_mismatch"
        case .verificationDocumentNotReadable: "verification_document_not_readable"
        case .verificationDocumentNotSigned: "verification_document_not_signed"
        case .verificationDocumentNotUploaded: "verification_document_not_uploaded"
        case .verificationDocumentPhotoMismatch: "verification_document_photo_mismatch"
        case .verificationDocumentTooLarge: "verification_document_too_large"
        case .verificationDocumentTypeNotSupported: "verification_document_type_not_supported"
        case .verificationExtraneousDirectors: "verification_extraneous_directors"
        case .verificationFailedAddressMatch: "verification_failed_address_match"
        case .verificationFailedBusinessIecNumber: "verification_failed_business_iec_number"
        case .verificationFailedDocumentMatch: "verification_failed_document_match"
        case .verificationFailedIdNumberMatch: "verification_failed_id_number_match"
        case .verificationFailedKeyedIdentity: "verification_failed_keyed_identity"
        case .verificationFailedKeyedMatch: "verification_failed_keyed_match"
        case .verificationFailedNameMatch: "verification_failed_name_match"
        case .verificationFailedOther: "verification_failed_other"
        case .verificationFailedRepresentativeAuthority: "verification_failed_representative_authority"
        case .verificationFailedResidentialAddress: "verification_failed_residential_address"
        case .verificationFailedTaxIdMatch: "verification_failed_tax_id_match"
        case .verificationFailedTaxIdNotIssued: "verification_failed_tax_id_not_issued"
        case .verificationMissingDirectors: "verification_missing_directors"
        case .verificationMissingExecutives: "verification_missing_executives"
        case .verificationMissingOwners: "verification_missing_owners"
        case .verificationRequiresAdditionalMemorandumOfAssociations: "verification_requires_additional_memorandum_of_associations"
        case .verificationRequiresAdditionalProofOfRegistration: "verification_requires_additional_proof_of_registration"
        case .verificationSelfieDocumentMissingPhoto: "verification_selfie_document_missing_photo"
        case .verificationSelfieFaceMismatch: "verification_selfie_face_mismatch"
        case .verificationSelfieManipulated: "verification_selfie_manipulated"
        case .verificationSelfieUnverifiedOther: "verification_selfie_unverified_other"
        case .verificationSupportability: "verification_supportability"
        case .verificationTokenStale: "verification_token_stale"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Alternatives.Options.Entries.Errors {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalidAddressCityStatePostalCode
        case invalidAddressCmraAddress
        case invalidAddressHighwayContractBox
        case invalidAddressPrivateMailbox
        case invalidAddressRegisteredAgentAddress
        case invalidBusinessProfileName
        case invalidBusinessProfileNameDenylisted
        case invalidCompanyNameDenylisted
        case invalidDobAgeOverMaximum
        case invalidDobAgeUnder18
        case invalidDobAgeUnderMinimum
        case invalidProductDescriptionLength
        case invalidProductDescriptionUrlMatch
        case invalidRepresentativeCountry
        case invalidStatementDescriptorBusinessMismatch
        case invalidStatementDescriptorDenylisted
        case invalidStatementDescriptorLength
        case invalidStatementDescriptorPrefixDenylisted
        case invalidStatementDescriptorPrefixMismatch
        case invalidStreetAddress
        case invalidTaxId
        case invalidTaxIdFormat
        case invalidTosAcceptance
        case invalidUrlDenylisted
        case invalidUrlFormat
        case invalidUrlWebsiteBusinessInformationMismatch
        case invalidUrlWebsiteEmpty
        case invalidUrlWebsiteInaccessible
        case invalidUrlWebsiteInaccessibleGeoblocked
        case invalidUrlWebsiteInaccessiblePasswordProtected
        case invalidUrlWebsiteIncomplete
        case invalidUrlWebsiteIncompleteCancellationPolicy
        case invalidUrlWebsiteIncompleteCustomerServiceDetails
        case invalidUrlWebsiteIncompleteLegalRestrictions
        case invalidUrlWebsiteIncompleteRefundPolicy
        case invalidUrlWebsiteIncompleteReturnPolicy
        case invalidUrlWebsiteIncompleteTermsAndConditions
        case invalidUrlWebsiteIncompleteUnderConstruction
        case invalidUrlWebsiteOther
        case invalidUrlWebPresenceDetected
        case invalidValueOther
        case unresolvableIpAddress
        case unresolvablePostalCode
        case verificationDirectorsMismatch
        case verificationDocumentAddressMismatch
        case verificationDocumentAddressMissing
        case verificationDocumentCorrupt
        case verificationDocumentCountryNotSupported
        case verificationDocumentDirectorsMismatch
        case verificationDocumentDobMismatch
        case verificationDocumentDuplicateType
        case verificationDocumentExpired
        case verificationDocumentFailedCopy
        case verificationDocumentFailedGreyscale
        case verificationDocumentFailedOther
        case verificationDocumentFailedTestMode
        case verificationDocumentFraudulent
        case verificationDocumentIdNumberMismatch
        case verificationDocumentIdNumberMissing
        case verificationDocumentIncomplete
        case verificationDocumentInvalid
        case verificationDocumentIssueOrExpiryDateMissing
        case verificationDocumentManipulated
        case verificationDocumentMissingBack
        case verificationDocumentMissingFront
        case verificationDocumentNameMismatch
        case verificationDocumentNameMissing
        case verificationDocumentNationalityMismatch
        case verificationDocumentNotReadable
        case verificationDocumentNotSigned
        case verificationDocumentNotUploaded
        case verificationDocumentPhotoMismatch
        case verificationDocumentTooLarge
        case verificationDocumentTypeNotSupported
        case verificationExtraneousDirectors
        case verificationFailedAddressMatch
        case verificationFailedBusinessIecNumber
        case verificationFailedDocumentMatch
        case verificationFailedIdNumberMatch
        case verificationFailedKeyedIdentity
        case verificationFailedKeyedMatch
        case verificationFailedNameMatch
        case verificationFailedOther
        case verificationFailedRepresentativeAuthority
        case verificationFailedResidentialAddress
        case verificationFailedTaxIdMatch
        case verificationFailedTaxIdNotIssued
        case verificationMissingDirectors
        case verificationMissingExecutives
        case verificationMissingOwners
        case verificationRequiresAdditionalMemorandumOfAssociations
        case verificationRequiresAdditionalProofOfRegistration
        case verificationSelfieDocumentMissingPhoto
        case verificationSelfieFaceMismatch
        case verificationSelfieManipulated
        case verificationSelfieUnverifiedOther
        case verificationSupportability
        case verificationTokenStale
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Requirements.Alternatives.Options.Entries.Reference.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inquiry": .inquiry
            case "payment_method": .paymentMethod
            case "person": .person
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inquiry: "inquiry"
        case .paymentMethod: "payment_method"
        case .person: "person"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Alternatives.Options.Entries.Reference {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inquiry
        case paymentMethod
        case person
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Requirements.Alternatives.Options.Entries {
    public enum AwaitingActionFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stripe
        case user
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Requirements.Alternatives.Options.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Requirements.Alternatives.Options.Entries.Errors.Code
        public var description: String

        public init(code: Stripe.V2CoreAccount.Requirements.Alternatives.Options.Entries.Errors.Code, description: String) {
            self.code = code
            self.description = description
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Alternatives.Options.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reference: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.V2CoreAccount.Requirements.Alternatives.Options.Entries.Reference.TypeValue
        public var inquiry: String?
        public var resource: String?

        public init(type: Stripe.V2CoreAccount.Requirements.Alternatives.Options.Entries.Reference.TypeValue, inquiry: String? = nil, resource: String? = nil) {
            self.type = type
            self.inquiry = inquiry
            self.resource = resource
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Alternatives.Options {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entries: Hashable, Sendable, JSON.Coded {
        public var awaitingActionFrom: Stripe.V2CoreAccount.Requirements.Alternatives.Options.Entries.AwaitingActionFrom
        public var description: String
        public var errors: [Stripe.V2CoreAccount.Requirements.Alternatives.Options.Entries.Errors]
        public var reference: Stripe.V2CoreAccount.Requirements.Alternatives.Options.Entries.Reference?

        public init(
            awaitingActionFrom: Stripe.V2CoreAccount.Requirements.Alternatives.Options.Entries.AwaitingActionFrom,
            description: String,
            errors: [Stripe.V2CoreAccount.Requirements.Alternatives.Options.Entries.Errors],
            reference: Stripe.V2CoreAccount.Requirements.Alternatives.Options.Entries.Reference? = nil
        ) {
            self.awaitingActionFrom = awaitingActionFrom
            self.description = description
            self.errors = errors
            self.reference = reference
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Alternatives.OriginalEntries.Reference.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inquiry": .inquiry
            case "payment_method": .paymentMethod
            case "person": .person
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inquiry: "inquiry"
        case .paymentMethod: "payment_method"
        case .person: "person"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Alternatives.OriginalEntries.Reference {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inquiry
        case paymentMethod
        case person
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Requirements.Alternatives.OriginalEntries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reference: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.V2CoreAccount.Requirements.Alternatives.OriginalEntries.Reference.TypeValue
        public var inquiry: String?
        public var resource: String?

        public init(type: Stripe.V2CoreAccount.Requirements.Alternatives.OriginalEntries.Reference.TypeValue, inquiry: String? = nil, resource: String? = nil) {
            self.type = type
            self.inquiry = inquiry
            self.resource = resource
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Alternatives {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var entries: [Stripe.V2CoreAccount.Requirements.Alternatives.Options.Entries]

        public init(entries: [Stripe.V2CoreAccount.Requirements.Alternatives.Options.Entries]) {
            self.entries = entries
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Alternatives {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OriginalEntries: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var reference: Stripe.V2CoreAccount.Requirements.Alternatives.OriginalEntries.Reference?

        public init(description: String, reference: Stripe.V2CoreAccount.Requirements.Alternatives.OriginalEntries.Reference? = nil) {
            self.description = description
            self.reference = reference
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries.AwaitingActionFrom {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stripe": .stripe
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stripe: "stripe"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries.Errors.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invalid_address_city_state_postal_code": .invalidAddressCityStatePostalCode
            case "invalid_address_cmra_address": .invalidAddressCmraAddress
            case "invalid_address_highway_contract_box": .invalidAddressHighwayContractBox
            case "invalid_address_private_mailbox": .invalidAddressPrivateMailbox
            case "invalid_address_registered_agent_address": .invalidAddressRegisteredAgentAddress
            case "invalid_business_profile_name": .invalidBusinessProfileName
            case "invalid_business_profile_name_denylisted": .invalidBusinessProfileNameDenylisted
            case "invalid_company_name_denylisted": .invalidCompanyNameDenylisted
            case "invalid_dob_age_over_maximum": .invalidDobAgeOverMaximum
            case "invalid_dob_age_under_18": .invalidDobAgeUnder18
            case "invalid_dob_age_under_minimum": .invalidDobAgeUnderMinimum
            case "invalid_product_description_length": .invalidProductDescriptionLength
            case "invalid_product_description_url_match": .invalidProductDescriptionUrlMatch
            case "invalid_representative_country": .invalidRepresentativeCountry
            case "invalid_statement_descriptor_business_mismatch": .invalidStatementDescriptorBusinessMismatch
            case "invalid_statement_descriptor_denylisted": .invalidStatementDescriptorDenylisted
            case "invalid_statement_descriptor_length": .invalidStatementDescriptorLength
            case "invalid_statement_descriptor_prefix_denylisted": .invalidStatementDescriptorPrefixDenylisted
            case "invalid_statement_descriptor_prefix_mismatch": .invalidStatementDescriptorPrefixMismatch
            case "invalid_street_address": .invalidStreetAddress
            case "invalid_tax_id": .invalidTaxId
            case "invalid_tax_id_format": .invalidTaxIdFormat
            case "invalid_tos_acceptance": .invalidTosAcceptance
            case "invalid_url_denylisted": .invalidUrlDenylisted
            case "invalid_url_format": .invalidUrlFormat
            case "invalid_url_website_business_information_mismatch": .invalidUrlWebsiteBusinessInformationMismatch
            case "invalid_url_website_empty": .invalidUrlWebsiteEmpty
            case "invalid_url_website_inaccessible": .invalidUrlWebsiteInaccessible
            case "invalid_url_website_inaccessible_geoblocked": .invalidUrlWebsiteInaccessibleGeoblocked
            case "invalid_url_website_inaccessible_password_protected": .invalidUrlWebsiteInaccessiblePasswordProtected
            case "invalid_url_website_incomplete": .invalidUrlWebsiteIncomplete
            case "invalid_url_website_incomplete_cancellation_policy": .invalidUrlWebsiteIncompleteCancellationPolicy
            case "invalid_url_website_incomplete_customer_service_details": .invalidUrlWebsiteIncompleteCustomerServiceDetails
            case "invalid_url_website_incomplete_legal_restrictions": .invalidUrlWebsiteIncompleteLegalRestrictions
            case "invalid_url_website_incomplete_refund_policy": .invalidUrlWebsiteIncompleteRefundPolicy
            case "invalid_url_website_incomplete_return_policy": .invalidUrlWebsiteIncompleteReturnPolicy
            case "invalid_url_website_incomplete_terms_and_conditions": .invalidUrlWebsiteIncompleteTermsAndConditions
            case "invalid_url_website_incomplete_under_construction": .invalidUrlWebsiteIncompleteUnderConstruction
            case "invalid_url_website_other": .invalidUrlWebsiteOther
            case "invalid_url_web_presence_detected": .invalidUrlWebPresenceDetected
            case "invalid_value_other": .invalidValueOther
            case "unresolvable_ip_address": .unresolvableIpAddress
            case "unresolvable_postal_code": .unresolvablePostalCode
            case "verification_directors_mismatch": .verificationDirectorsMismatch
            case "verification_document_address_mismatch": .verificationDocumentAddressMismatch
            case "verification_document_address_missing": .verificationDocumentAddressMissing
            case "verification_document_corrupt": .verificationDocumentCorrupt
            case "verification_document_country_not_supported": .verificationDocumentCountryNotSupported
            case "verification_document_directors_mismatch": .verificationDocumentDirectorsMismatch
            case "verification_document_dob_mismatch": .verificationDocumentDobMismatch
            case "verification_document_duplicate_type": .verificationDocumentDuplicateType
            case "verification_document_expired": .verificationDocumentExpired
            case "verification_document_failed_copy": .verificationDocumentFailedCopy
            case "verification_document_failed_greyscale": .verificationDocumentFailedGreyscale
            case "verification_document_failed_other": .verificationDocumentFailedOther
            case "verification_document_failed_test_mode": .verificationDocumentFailedTestMode
            case "verification_document_fraudulent": .verificationDocumentFraudulent
            case "verification_document_id_number_mismatch": .verificationDocumentIdNumberMismatch
            case "verification_document_id_number_missing": .verificationDocumentIdNumberMissing
            case "verification_document_incomplete": .verificationDocumentIncomplete
            case "verification_document_invalid": .verificationDocumentInvalid
            case "verification_document_issue_or_expiry_date_missing": .verificationDocumentIssueOrExpiryDateMissing
            case "verification_document_manipulated": .verificationDocumentManipulated
            case "verification_document_missing_back": .verificationDocumentMissingBack
            case "verification_document_missing_front": .verificationDocumentMissingFront
            case "verification_document_name_mismatch": .verificationDocumentNameMismatch
            case "verification_document_name_missing": .verificationDocumentNameMissing
            case "verification_document_nationality_mismatch": .verificationDocumentNationalityMismatch
            case "verification_document_not_readable": .verificationDocumentNotReadable
            case "verification_document_not_signed": .verificationDocumentNotSigned
            case "verification_document_not_uploaded": .verificationDocumentNotUploaded
            case "verification_document_photo_mismatch": .verificationDocumentPhotoMismatch
            case "verification_document_too_large": .verificationDocumentTooLarge
            case "verification_document_type_not_supported": .verificationDocumentTypeNotSupported
            case "verification_extraneous_directors": .verificationExtraneousDirectors
            case "verification_failed_address_match": .verificationFailedAddressMatch
            case "verification_failed_business_iec_number": .verificationFailedBusinessIecNumber
            case "verification_failed_document_match": .verificationFailedDocumentMatch
            case "verification_failed_id_number_match": .verificationFailedIdNumberMatch
            case "verification_failed_keyed_identity": .verificationFailedKeyedIdentity
            case "verification_failed_keyed_match": .verificationFailedKeyedMatch
            case "verification_failed_name_match": .verificationFailedNameMatch
            case "verification_failed_other": .verificationFailedOther
            case "verification_failed_representative_authority": .verificationFailedRepresentativeAuthority
            case "verification_failed_residential_address": .verificationFailedResidentialAddress
            case "verification_failed_tax_id_match": .verificationFailedTaxIdMatch
            case "verification_failed_tax_id_not_issued": .verificationFailedTaxIdNotIssued
            case "verification_missing_directors": .verificationMissingDirectors
            case "verification_missing_executives": .verificationMissingExecutives
            case "verification_missing_owners": .verificationMissingOwners
            case "verification_requires_additional_memorandum_of_associations": .verificationRequiresAdditionalMemorandumOfAssociations
            case "verification_requires_additional_proof_of_registration": .verificationRequiresAdditionalProofOfRegistration
            case "verification_selfie_document_missing_photo": .verificationSelfieDocumentMissingPhoto
            case "verification_selfie_face_mismatch": .verificationSelfieFaceMismatch
            case "verification_selfie_manipulated": .verificationSelfieManipulated
            case "verification_selfie_unverified_other": .verificationSelfieUnverifiedOther
            case "verification_supportability": .verificationSupportability
            case "verification_token_stale": .verificationTokenStale
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalidAddressCityStatePostalCode: "invalid_address_city_state_postal_code"
        case .invalidAddressCmraAddress: "invalid_address_cmra_address"
        case .invalidAddressHighwayContractBox: "invalid_address_highway_contract_box"
        case .invalidAddressPrivateMailbox: "invalid_address_private_mailbox"
        case .invalidAddressRegisteredAgentAddress: "invalid_address_registered_agent_address"
        case .invalidBusinessProfileName: "invalid_business_profile_name"
        case .invalidBusinessProfileNameDenylisted: "invalid_business_profile_name_denylisted"
        case .invalidCompanyNameDenylisted: "invalid_company_name_denylisted"
        case .invalidDobAgeOverMaximum: "invalid_dob_age_over_maximum"
        case .invalidDobAgeUnder18: "invalid_dob_age_under_18"
        case .invalidDobAgeUnderMinimum: "invalid_dob_age_under_minimum"
        case .invalidProductDescriptionLength: "invalid_product_description_length"
        case .invalidProductDescriptionUrlMatch: "invalid_product_description_url_match"
        case .invalidRepresentativeCountry: "invalid_representative_country"
        case .invalidStatementDescriptorBusinessMismatch: "invalid_statement_descriptor_business_mismatch"
        case .invalidStatementDescriptorDenylisted: "invalid_statement_descriptor_denylisted"
        case .invalidStatementDescriptorLength: "invalid_statement_descriptor_length"
        case .invalidStatementDescriptorPrefixDenylisted: "invalid_statement_descriptor_prefix_denylisted"
        case .invalidStatementDescriptorPrefixMismatch: "invalid_statement_descriptor_prefix_mismatch"
        case .invalidStreetAddress: "invalid_street_address"
        case .invalidTaxId: "invalid_tax_id"
        case .invalidTaxIdFormat: "invalid_tax_id_format"
        case .invalidTosAcceptance: "invalid_tos_acceptance"
        case .invalidUrlDenylisted: "invalid_url_denylisted"
        case .invalidUrlFormat: "invalid_url_format"
        case .invalidUrlWebsiteBusinessInformationMismatch: "invalid_url_website_business_information_mismatch"
        case .invalidUrlWebsiteEmpty: "invalid_url_website_empty"
        case .invalidUrlWebsiteInaccessible: "invalid_url_website_inaccessible"
        case .invalidUrlWebsiteInaccessibleGeoblocked: "invalid_url_website_inaccessible_geoblocked"
        case .invalidUrlWebsiteInaccessiblePasswordProtected: "invalid_url_website_inaccessible_password_protected"
        case .invalidUrlWebsiteIncomplete: "invalid_url_website_incomplete"
        case .invalidUrlWebsiteIncompleteCancellationPolicy: "invalid_url_website_incomplete_cancellation_policy"
        case .invalidUrlWebsiteIncompleteCustomerServiceDetails: "invalid_url_website_incomplete_customer_service_details"
        case .invalidUrlWebsiteIncompleteLegalRestrictions: "invalid_url_website_incomplete_legal_restrictions"
        case .invalidUrlWebsiteIncompleteRefundPolicy: "invalid_url_website_incomplete_refund_policy"
        case .invalidUrlWebsiteIncompleteReturnPolicy: "invalid_url_website_incomplete_return_policy"
        case .invalidUrlWebsiteIncompleteTermsAndConditions: "invalid_url_website_incomplete_terms_and_conditions"
        case .invalidUrlWebsiteIncompleteUnderConstruction: "invalid_url_website_incomplete_under_construction"
        case .invalidUrlWebsiteOther: "invalid_url_website_other"
        case .invalidUrlWebPresenceDetected: "invalid_url_web_presence_detected"
        case .invalidValueOther: "invalid_value_other"
        case .unresolvableIpAddress: "unresolvable_ip_address"
        case .unresolvablePostalCode: "unresolvable_postal_code"
        case .verificationDirectorsMismatch: "verification_directors_mismatch"
        case .verificationDocumentAddressMismatch: "verification_document_address_mismatch"
        case .verificationDocumentAddressMissing: "verification_document_address_missing"
        case .verificationDocumentCorrupt: "verification_document_corrupt"
        case .verificationDocumentCountryNotSupported: "verification_document_country_not_supported"
        case .verificationDocumentDirectorsMismatch: "verification_document_directors_mismatch"
        case .verificationDocumentDobMismatch: "verification_document_dob_mismatch"
        case .verificationDocumentDuplicateType: "verification_document_duplicate_type"
        case .verificationDocumentExpired: "verification_document_expired"
        case .verificationDocumentFailedCopy: "verification_document_failed_copy"
        case .verificationDocumentFailedGreyscale: "verification_document_failed_greyscale"
        case .verificationDocumentFailedOther: "verification_document_failed_other"
        case .verificationDocumentFailedTestMode: "verification_document_failed_test_mode"
        case .verificationDocumentFraudulent: "verification_document_fraudulent"
        case .verificationDocumentIdNumberMismatch: "verification_document_id_number_mismatch"
        case .verificationDocumentIdNumberMissing: "verification_document_id_number_missing"
        case .verificationDocumentIncomplete: "verification_document_incomplete"
        case .verificationDocumentInvalid: "verification_document_invalid"
        case .verificationDocumentIssueOrExpiryDateMissing: "verification_document_issue_or_expiry_date_missing"
        case .verificationDocumentManipulated: "verification_document_manipulated"
        case .verificationDocumentMissingBack: "verification_document_missing_back"
        case .verificationDocumentMissingFront: "verification_document_missing_front"
        case .verificationDocumentNameMismatch: "verification_document_name_mismatch"
        case .verificationDocumentNameMissing: "verification_document_name_missing"
        case .verificationDocumentNationalityMismatch: "verification_document_nationality_mismatch"
        case .verificationDocumentNotReadable: "verification_document_not_readable"
        case .verificationDocumentNotSigned: "verification_document_not_signed"
        case .verificationDocumentNotUploaded: "verification_document_not_uploaded"
        case .verificationDocumentPhotoMismatch: "verification_document_photo_mismatch"
        case .verificationDocumentTooLarge: "verification_document_too_large"
        case .verificationDocumentTypeNotSupported: "verification_document_type_not_supported"
        case .verificationExtraneousDirectors: "verification_extraneous_directors"
        case .verificationFailedAddressMatch: "verification_failed_address_match"
        case .verificationFailedBusinessIecNumber: "verification_failed_business_iec_number"
        case .verificationFailedDocumentMatch: "verification_failed_document_match"
        case .verificationFailedIdNumberMatch: "verification_failed_id_number_match"
        case .verificationFailedKeyedIdentity: "verification_failed_keyed_identity"
        case .verificationFailedKeyedMatch: "verification_failed_keyed_match"
        case .verificationFailedNameMatch: "verification_failed_name_match"
        case .verificationFailedOther: "verification_failed_other"
        case .verificationFailedRepresentativeAuthority: "verification_failed_representative_authority"
        case .verificationFailedResidentialAddress: "verification_failed_residential_address"
        case .verificationFailedTaxIdMatch: "verification_failed_tax_id_match"
        case .verificationFailedTaxIdNotIssued: "verification_failed_tax_id_not_issued"
        case .verificationMissingDirectors: "verification_missing_directors"
        case .verificationMissingExecutives: "verification_missing_executives"
        case .verificationMissingOwners: "verification_missing_owners"
        case .verificationRequiresAdditionalMemorandumOfAssociations: "verification_requires_additional_memorandum_of_associations"
        case .verificationRequiresAdditionalProofOfRegistration: "verification_requires_additional_proof_of_registration"
        case .verificationSelfieDocumentMissingPhoto: "verification_selfie_document_missing_photo"
        case .verificationSelfieFaceMismatch: "verification_selfie_face_mismatch"
        case .verificationSelfieManipulated: "verification_selfie_manipulated"
        case .verificationSelfieUnverifiedOther: "verification_selfie_unverified_other"
        case .verificationSupportability: "verification_supportability"
        case .verificationTokenStale: "verification_token_stale"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries.Errors {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalidAddressCityStatePostalCode
        case invalidAddressCmraAddress
        case invalidAddressHighwayContractBox
        case invalidAddressPrivateMailbox
        case invalidAddressRegisteredAgentAddress
        case invalidBusinessProfileName
        case invalidBusinessProfileNameDenylisted
        case invalidCompanyNameDenylisted
        case invalidDobAgeOverMaximum
        case invalidDobAgeUnder18
        case invalidDobAgeUnderMinimum
        case invalidProductDescriptionLength
        case invalidProductDescriptionUrlMatch
        case invalidRepresentativeCountry
        case invalidStatementDescriptorBusinessMismatch
        case invalidStatementDescriptorDenylisted
        case invalidStatementDescriptorLength
        case invalidStatementDescriptorPrefixDenylisted
        case invalidStatementDescriptorPrefixMismatch
        case invalidStreetAddress
        case invalidTaxId
        case invalidTaxIdFormat
        case invalidTosAcceptance
        case invalidUrlDenylisted
        case invalidUrlFormat
        case invalidUrlWebsiteBusinessInformationMismatch
        case invalidUrlWebsiteEmpty
        case invalidUrlWebsiteInaccessible
        case invalidUrlWebsiteInaccessibleGeoblocked
        case invalidUrlWebsiteInaccessiblePasswordProtected
        case invalidUrlWebsiteIncomplete
        case invalidUrlWebsiteIncompleteCancellationPolicy
        case invalidUrlWebsiteIncompleteCustomerServiceDetails
        case invalidUrlWebsiteIncompleteLegalRestrictions
        case invalidUrlWebsiteIncompleteRefundPolicy
        case invalidUrlWebsiteIncompleteReturnPolicy
        case invalidUrlWebsiteIncompleteTermsAndConditions
        case invalidUrlWebsiteIncompleteUnderConstruction
        case invalidUrlWebsiteOther
        case invalidUrlWebPresenceDetected
        case invalidValueOther
        case unresolvableIpAddress
        case unresolvablePostalCode
        case verificationDirectorsMismatch
        case verificationDocumentAddressMismatch
        case verificationDocumentAddressMissing
        case verificationDocumentCorrupt
        case verificationDocumentCountryNotSupported
        case verificationDocumentDirectorsMismatch
        case verificationDocumentDobMismatch
        case verificationDocumentDuplicateType
        case verificationDocumentExpired
        case verificationDocumentFailedCopy
        case verificationDocumentFailedGreyscale
        case verificationDocumentFailedOther
        case verificationDocumentFailedTestMode
        case verificationDocumentFraudulent
        case verificationDocumentIdNumberMismatch
        case verificationDocumentIdNumberMissing
        case verificationDocumentIncomplete
        case verificationDocumentInvalid
        case verificationDocumentIssueOrExpiryDateMissing
        case verificationDocumentManipulated
        case verificationDocumentMissingBack
        case verificationDocumentMissingFront
        case verificationDocumentNameMismatch
        case verificationDocumentNameMissing
        case verificationDocumentNationalityMismatch
        case verificationDocumentNotReadable
        case verificationDocumentNotSigned
        case verificationDocumentNotUploaded
        case verificationDocumentPhotoMismatch
        case verificationDocumentTooLarge
        case verificationDocumentTypeNotSupported
        case verificationExtraneousDirectors
        case verificationFailedAddressMatch
        case verificationFailedBusinessIecNumber
        case verificationFailedDocumentMatch
        case verificationFailedIdNumberMatch
        case verificationFailedKeyedIdentity
        case verificationFailedKeyedMatch
        case verificationFailedNameMatch
        case verificationFailedOther
        case verificationFailedRepresentativeAuthority
        case verificationFailedResidentialAddress
        case verificationFailedTaxIdMatch
        case verificationFailedTaxIdNotIssued
        case verificationMissingDirectors
        case verificationMissingExecutives
        case verificationMissingOwners
        case verificationRequiresAdditionalMemorandumOfAssociations
        case verificationRequiresAdditionalProofOfRegistration
        case verificationSelfieDocumentMissingPhoto
        case verificationSelfieFaceMismatch
        case verificationSelfieManipulated
        case verificationSelfieUnverifiedOther
        case verificationSupportability
        case verificationTokenStale
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries.Impact.RestrictsCapabilities.Capability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach_debit_payments": .achDebitPayments
            case "acss_debit_payments": .acssDebitPayments
            case "affirm_payments": .affirmPayments
            case "afterpay_clearpay_payments": .afterpayClearpayPayments
            case "alma_payments": .almaPayments
            case "amazon_pay_payments": .amazonPayPayments
            case "automatic_indirect_tax": .automaticIndirectTax
            case "au_becs_debit_payments": .auBecsDebitPayments
            case "bacs_debit_payments": .bacsDebitPayments
            case "bancontact_payments": .bancontactPayments
            case "bank_accounts.ach": .bankAccountsAch
            case "bank_accounts.fedwire": .bankAccountsFedwire
            case "bank_accounts.fps": .bankAccountsFps
            case "bank_accounts.local": .bankAccountsLocal
            case "bank_accounts.rtp": .bankAccountsRtp
            case "bank_accounts.sepa": .bankAccountsSepa
            case "bank_accounts.sepa_instant": .bankAccountsSepaInstant
            case "bank_accounts.swift": .bankAccountsSwift
            case "bank_accounts.wire": .bankAccountsWire
            case "billie_payments": .billiePayments
            case "blik_payments": .blikPayments
            case "blik_recurring_payments": .blikRecurringPayments
            case "boleto_payments": .boletoPayments
            case "cards": .cards
            case "card_payments": .cardPayments
            case "cartes_bancaires_payments": .cartesBancairesPayments
            case "cashapp_payments": .cashappPayments
            case "eps_payments": .epsPayments
            case "fpx_payments": .fpxPayments
            case "gb_bank_transfer_payments": .gbBankTransferPayments
            case "grabpay_payments": .grabpayPayments
            case "ideal_payments": .idealPayments
            case "jcb_payments": .jcbPayments
            case "jp_bank_transfer_payments": .jpBankTransferPayments
            case "kakao_pay_payments": .kakaoPayPayments
            case "klarna_payments": .klarnaPayments
            case "konbini_payments": .konbiniPayments
            case "kr_card_payments": .krCardPayments
            case "link_payments": .linkPayments
            case "mb_way_payments": .mbWayPayments
            case "mobilepay_payments": .mobilepayPayments
            case "multibanco_payments": .multibancoPayments
            case "mx_bank_transfer_payments": .mxBankTransferPayments
            case "naver_pay_payments": .naverPayPayments
            case "nz_bank_account_becs_debit_payments": .nzBankAccountBecsDebitPayments
            case "oxxo_payments": .oxxoPayments
            case "p24_payments": .p24Payments
            case "payco_payments": .paycoPayments
            case "paynow_payments": .paynowPayments
            case "paypay_payments": .paypayPayments
            case "pay_by_bank_payments": .payByBankPayments
            case "pix_payments": .pixPayments
            case "promptpay_payments": .promptpayPayments
            case "revolut_pay_payments": .revolutPayPayments
            case "samsung_pay_payments": .samsungPayPayments
            case "satispay_payments": .satispayPayments
            case "sepa_bank_transfer_payments": .sepaBankTransferPayments
            case "sepa_debit_payments": .sepaDebitPayments
            case "stripe_balance.payouts": .stripeBalancePayouts
            case "stripe_balance.stripe_transfers": .stripeBalanceStripeTransfers
            case "swish_payments": .swishPayments
            case "twint_payments": .twintPayments
            case "us_bank_transfer_payments": .usBankTransferPayments
            case "wero_payments": .weroPayments
            case "zip_payments": .zipPayments
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .achDebitPayments: "ach_debit_payments"
        case .acssDebitPayments: "acss_debit_payments"
        case .affirmPayments: "affirm_payments"
        case .afterpayClearpayPayments: "afterpay_clearpay_payments"
        case .almaPayments: "alma_payments"
        case .amazonPayPayments: "amazon_pay_payments"
        case .automaticIndirectTax: "automatic_indirect_tax"
        case .auBecsDebitPayments: "au_becs_debit_payments"
        case .bacsDebitPayments: "bacs_debit_payments"
        case .bancontactPayments: "bancontact_payments"
        case .bankAccountsAch: "bank_accounts.ach"
        case .bankAccountsFedwire: "bank_accounts.fedwire"
        case .bankAccountsFps: "bank_accounts.fps"
        case .bankAccountsLocal: "bank_accounts.local"
        case .bankAccountsRtp: "bank_accounts.rtp"
        case .bankAccountsSepa: "bank_accounts.sepa"
        case .bankAccountsSepaInstant: "bank_accounts.sepa_instant"
        case .bankAccountsSwift: "bank_accounts.swift"
        case .bankAccountsWire: "bank_accounts.wire"
        case .billiePayments: "billie_payments"
        case .blikPayments: "blik_payments"
        case .blikRecurringPayments: "blik_recurring_payments"
        case .boletoPayments: "boleto_payments"
        case .cards: "cards"
        case .cardPayments: "card_payments"
        case .cartesBancairesPayments: "cartes_bancaires_payments"
        case .cashappPayments: "cashapp_payments"
        case .epsPayments: "eps_payments"
        case .fpxPayments: "fpx_payments"
        case .gbBankTransferPayments: "gb_bank_transfer_payments"
        case .grabpayPayments: "grabpay_payments"
        case .idealPayments: "ideal_payments"
        case .jcbPayments: "jcb_payments"
        case .jpBankTransferPayments: "jp_bank_transfer_payments"
        case .kakaoPayPayments: "kakao_pay_payments"
        case .klarnaPayments: "klarna_payments"
        case .konbiniPayments: "konbini_payments"
        case .krCardPayments: "kr_card_payments"
        case .linkPayments: "link_payments"
        case .mbWayPayments: "mb_way_payments"
        case .mobilepayPayments: "mobilepay_payments"
        case .multibancoPayments: "multibanco_payments"
        case .mxBankTransferPayments: "mx_bank_transfer_payments"
        case .naverPayPayments: "naver_pay_payments"
        case .nzBankAccountBecsDebitPayments: "nz_bank_account_becs_debit_payments"
        case .oxxoPayments: "oxxo_payments"
        case .p24Payments: "p24_payments"
        case .paycoPayments: "payco_payments"
        case .paynowPayments: "paynow_payments"
        case .paypayPayments: "paypay_payments"
        case .payByBankPayments: "pay_by_bank_payments"
        case .pixPayments: "pix_payments"
        case .promptpayPayments: "promptpay_payments"
        case .revolutPayPayments: "revolut_pay_payments"
        case .samsungPayPayments: "samsung_pay_payments"
        case .satispayPayments: "satispay_payments"
        case .sepaBankTransferPayments: "sepa_bank_transfer_payments"
        case .sepaDebitPayments: "sepa_debit_payments"
        case .stripeBalancePayouts: "stripe_balance.payouts"
        case .stripeBalanceStripeTransfers: "stripe_balance.stripe_transfers"
        case .swishPayments: "swish_payments"
        case .twintPayments: "twint_payments"
        case .usBankTransferPayments: "us_bank_transfer_payments"
        case .weroPayments: "wero_payments"
        case .zipPayments: "zip_payments"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries.Impact.RestrictsCapabilities.Configuration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "customer": .customer
            case "merchant": .merchant
            case "recipient": .recipient
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customer: "customer"
        case .merchant: "merchant"
        case .recipient: "recipient"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries.Impact.RestrictsCapabilities.Deadline.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "currently_due": .currentlyDue
            case "eventually_due": .eventuallyDue
            case "past_due": .pastDue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .currentlyDue: "currently_due"
        case .eventuallyDue: "eventually_due"
        case .pastDue: "past_due"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries.Impact.RestrictsCapabilities.Deadline {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case currentlyDue
        case eventuallyDue
        case pastDue
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries.Impact.RestrictsCapabilities {
    public enum Capability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case achDebitPayments
        case acssDebitPayments
        case affirmPayments
        case afterpayClearpayPayments
        case almaPayments
        case amazonPayPayments
        case automaticIndirectTax
        case auBecsDebitPayments
        case bacsDebitPayments
        case bancontactPayments
        case bankAccountsAch
        case bankAccountsFedwire
        case bankAccountsFps
        case bankAccountsLocal
        case bankAccountsRtp
        case bankAccountsSepa
        case bankAccountsSepaInstant
        case bankAccountsSwift
        case bankAccountsWire
        case billiePayments
        case blikPayments
        case blikRecurringPayments
        case boletoPayments
        case cards
        case cardPayments
        case cartesBancairesPayments
        case cashappPayments
        case epsPayments
        case fpxPayments
        case gbBankTransferPayments
        case grabpayPayments
        case idealPayments
        case jcbPayments
        case jpBankTransferPayments
        case kakaoPayPayments
        case klarnaPayments
        case konbiniPayments
        case krCardPayments
        case linkPayments
        case mbWayPayments
        case mobilepayPayments
        case multibancoPayments
        case mxBankTransferPayments
        case naverPayPayments
        case nzBankAccountBecsDebitPayments
        case oxxoPayments
        case p24Payments
        case paycoPayments
        case paynowPayments
        case paypayPayments
        case payByBankPayments
        case pixPayments
        case promptpayPayments
        case revolutPayPayments
        case samsungPayPayments
        case satispayPayments
        case sepaBankTransferPayments
        case sepaDebitPayments
        case stripeBalancePayouts
        case stripeBalanceStripeTransfers
        case swishPayments
        case twintPayments
        case usBankTransferPayments
        case weroPayments
        case zipPayments
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries.Impact.RestrictsCapabilities {
    public enum Configuration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customer
        case merchant
        case recipient
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries.Impact.RestrictsCapabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deadline: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Requirements.Entries.Impact.RestrictsCapabilities.Deadline.Status

        public init(status: Stripe.V2CoreAccount.Requirements.Entries.Impact.RestrictsCapabilities.Deadline.Status) {
            self.status = status
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries.Impact {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictsCapabilities: Hashable, Sendable, JSON.Coded {
        public var capability: Stripe.V2CoreAccount.Requirements.Entries.Impact.RestrictsCapabilities.Capability
        public var configuration: Stripe.V2CoreAccount.Requirements.Entries.Impact.RestrictsCapabilities.Configuration
        public var deadline: Stripe.V2CoreAccount.Requirements.Entries.Impact.RestrictsCapabilities.Deadline

        public init(
            capability: Stripe.V2CoreAccount.Requirements.Entries.Impact.RestrictsCapabilities.Capability,
            configuration: Stripe.V2CoreAccount.Requirements.Entries.Impact.RestrictsCapabilities.Configuration,
            deadline: Stripe.V2CoreAccount.Requirements.Entries.Impact.RestrictsCapabilities.Deadline
        ) {
            self.capability = capability
            self.configuration = configuration
            self.deadline = deadline
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries.MinimumDeadline.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "currently_due": .currentlyDue
            case "eventually_due": .eventuallyDue
            case "past_due": .pastDue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .currentlyDue: "currently_due"
        case .eventuallyDue: "eventually_due"
        case .pastDue: "past_due"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries.MinimumDeadline {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case currentlyDue
        case eventuallyDue
        case pastDue
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries.Reference.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inquiry": .inquiry
            case "payment_method": .paymentMethod
            case "person": .person
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inquiry: "inquiry"
        case .paymentMethod: "payment_method"
        case .person: "person"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries.Reference {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inquiry
        case paymentMethod
        case person
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries.RequestedReasons.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "routine_onboarding": .routineOnboarding
            case "routine_verification": .routineVerification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .routineOnboarding: "routine_onboarding"
        case .routineVerification: "routine_verification"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries.RequestedReasons {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case routineOnboarding
        case routineVerification
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries {
    public enum AwaitingActionFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stripe
        case user
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Requirements.Entries.Errors.Code
        public var description: String

        public init(code: Stripe.V2CoreAccount.Requirements.Entries.Errors.Code, description: String) {
            self.code = code
            self.description = description
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Impact: Hashable, Sendable, JSON.Coded {
        public var restrictsCapabilities: [Stripe.V2CoreAccount.Requirements.Entries.Impact.RestrictsCapabilities]?

        public init(restrictsCapabilities: [Stripe.V2CoreAccount.Requirements.Entries.Impact.RestrictsCapabilities]? = nil) {
            self.restrictsCapabilities = restrictsCapabilities
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MinimumDeadline: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Requirements.Entries.MinimumDeadline.Status

        public init(status: Stripe.V2CoreAccount.Requirements.Entries.MinimumDeadline.Status) {
            self.status = status
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reference: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.V2CoreAccount.Requirements.Entries.Reference.TypeValue
        public var inquiry: String?
        public var resource: String?

        public init(type: Stripe.V2CoreAccount.Requirements.Entries.Reference.TypeValue, inquiry: String? = nil, resource: String? = nil) {
            self.type = type
            self.inquiry = inquiry
            self.resource = resource
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestedReasons: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.V2CoreAccount.Requirements.Entries.RequestedReasons.Code

        public init(code: Stripe.V2CoreAccount.Requirements.Entries.RequestedReasons.Code) {
            self.code = code
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Summary.MinimumDeadline.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "currently_due": .currentlyDue
            case "eventually_due": .eventuallyDue
            case "past_due": .pastDue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .currentlyDue: "currently_due"
        case .eventuallyDue: "eventually_due"
        case .pastDue: "past_due"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreAccount.Requirements.Summary.MinimumDeadline {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case currentlyDue
        case eventuallyDue
        case pastDue
        case other(String)
    }
}

extension Stripe.V2CoreAccount.Requirements.Summary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MinimumDeadline: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreAccount.Requirements.Summary.MinimumDeadline.Status
        public var time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(status: Stripe.V2CoreAccount.Requirements.Summary.MinimumDeadline.Status, time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.status = status
            self.time = time
        }
    }
}

extension Stripe.V2CoreAccount.Requirements {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alternatives: Hashable, Sendable, JSON.Coded {
        public var options: [Stripe.V2CoreAccount.Requirements.Alternatives.Options]
        public var originalEntries: [Stripe.V2CoreAccount.Requirements.Alternatives.OriginalEntries]

        public init(options: [Stripe.V2CoreAccount.Requirements.Alternatives.Options], originalEntries: [Stripe.V2CoreAccount.Requirements.Alternatives.OriginalEntries]) {
            self.options = options
            self.originalEntries = originalEntries
        }
    }
}

extension Stripe.V2CoreAccount.Requirements {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entries: Hashable, Sendable, JSON.Coded {
        public var awaitingActionFrom: Stripe.V2CoreAccount.Requirements.Entries.AwaitingActionFrom
        public var description: String
        public var errors: [Stripe.V2CoreAccount.Requirements.Entries.Errors]
        public var impact: Stripe.V2CoreAccount.Requirements.Entries.Impact
        public var minimumDeadline: Stripe.V2CoreAccount.Requirements.Entries.MinimumDeadline
        public var requestedReasons: [Stripe.V2CoreAccount.Requirements.Entries.RequestedReasons]
        public var reference: Stripe.V2CoreAccount.Requirements.Entries.Reference?

        public init(
            awaitingActionFrom: Stripe.V2CoreAccount.Requirements.Entries.AwaitingActionFrom,
            description: String,
            errors: [Stripe.V2CoreAccount.Requirements.Entries.Errors],
            impact: Stripe.V2CoreAccount.Requirements.Entries.Impact,
            minimumDeadline: Stripe.V2CoreAccount.Requirements.Entries.MinimumDeadline,
            requestedReasons: [Stripe.V2CoreAccount.Requirements.Entries.RequestedReasons],
            reference: Stripe.V2CoreAccount.Requirements.Entries.Reference? = nil
        ) {
            self.awaitingActionFrom = awaitingActionFrom
            self.description = description
            self.errors = errors
            self.impact = impact
            self.minimumDeadline = minimumDeadline
            self.requestedReasons = requestedReasons
            self.reference = reference
        }
    }
}

extension Stripe.V2CoreAccount.Requirements {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary: Hashable, Sendable, JSON.Coded {
        public var minimumDeadline: Stripe.V2CoreAccount.Requirements.Summary.MinimumDeadline?

        public init(minimumDeadline: Stripe.V2CoreAccount.Requirements.Summary.MinimumDeadline? = nil) {
            self.minimumDeadline = minimumDeadline
        }
    }
}

extension Stripe.V2CoreAccount {
    public enum AppliedConfigurations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customer
        case merchant
        case recipient
        case other(String)
    }
}

extension Stripe.V2CoreAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        public var customer: Stripe.V2CoreAccount.Configuration.Customer?
        public var merchant: Stripe.V2CoreAccount.Configuration.Merchant?
        public var recipient: Stripe.V2CoreAccount.Configuration.Recipient?

        @inline(never)
        public init(
            customer: Stripe.V2CoreAccount.Configuration.Customer? = nil,
            merchant: Stripe.V2CoreAccount.Configuration.Merchant? = nil,
            recipient: Stripe.V2CoreAccount.Configuration.Recipient? = nil
        ) {
            self.customer = customer
            self.merchant = merchant
            self.recipient = recipient
        }
    }
}

extension Stripe.V2CoreAccount {
    public enum Dashboard: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case express
        case full
        case none
        case other(String)
    }
}

extension Stripe.V2CoreAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Defaults: Hashable, Sendable, JSON.Coded {
        public var responsibilities: Stripe.V2CoreAccount.Defaults.Responsibilities
        public var currency: String?
        public var locales: [Stripe.V2CoreAccount.Defaults.Locales]?
        public var payoutMethods: [String: String]?
        public var profile: Stripe.V2CoreAccount.Defaults.Profile?

        public init(
            responsibilities: Stripe.V2CoreAccount.Defaults.Responsibilities,
            currency: String? = nil,
            locales: [Stripe.V2CoreAccount.Defaults.Locales]? = nil,
            payoutMethods: [String: String]? = nil,
            profile: Stripe.V2CoreAccount.Defaults.Profile? = nil
        ) {
            self.responsibilities = responsibilities
            self.currency = currency
            self.locales = locales
            self.payoutMethods = payoutMethods
            self.profile = profile
        }
    }
}

extension Stripe.V2CoreAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FutureRequirements: Hashable, Sendable, JSON.Coded {
        public var alternatives: [Stripe.V2CoreAccount.FutureRequirements.Alternatives]?
        public var entries: [Stripe.V2CoreAccount.FutureRequirements.Entries]?
        public var minimumTransitionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var summary: Stripe.V2CoreAccount.FutureRequirements.Summary?

        public init(
            alternatives: [Stripe.V2CoreAccount.FutureRequirements.Alternatives]? = nil,
            entries: [Stripe.V2CoreAccount.FutureRequirements.Entries]? = nil,
            minimumTransitionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            summary: Stripe.V2CoreAccount.FutureRequirements.Summary? = nil
        ) {
            self.alternatives = alternatives
            self.entries = entries
            self.minimumTransitionDate = minimumTransitionDate
            self.summary = summary
        }
    }
}

extension Stripe.V2CoreAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identity: Hashable, Sendable, JSON.Coded {
        public var attestations: Stripe.V2CoreAccount.Identity.Attestations?
        public var businessDetails: Stripe.V2CoreAccount.Identity.BusinessDetails?
        public var country: String?
        public var entityType: Stripe.V2CoreAccount.Identity.EntityType?
        public var individual: Stripe.V2CoreAccount.Identity.Individual?

        @inline(never)
        public init(
            attestations: Stripe.V2CoreAccount.Identity.Attestations? = nil,
            businessDetails: Stripe.V2CoreAccount.Identity.BusinessDetails? = nil,
            country: String? = nil,
            entityType: Stripe.V2CoreAccount.Identity.EntityType? = nil,
            individual: Stripe.V2CoreAccount.Identity.Individual? = nil
        ) {
            self.attestations = attestations
            self.businessDetails = businessDetails
            self.country = country
            self.entityType = entityType
            self.individual = individual
        }
    }
}

extension Stripe.V2CoreAccount {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2CoreAccount = "v2.core.account"
    }
}

extension Stripe.V2CoreAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rejection: Hashable, Sendable, JSON.Coded {
        public var platformRejection: Stripe.V2CoreAccount.Rejection.PlatformRejection?

        public init(platformRejection: Stripe.V2CoreAccount.Rejection.PlatformRejection? = nil) {
            self.platformRejection = platformRejection
        }
    }
}

extension Stripe.V2CoreAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requirements: Hashable, Sendable, JSON.Coded {
        public var alternatives: [Stripe.V2CoreAccount.Requirements.Alternatives]?
        public var entries: [Stripe.V2CoreAccount.Requirements.Entries]?
        public var summary: Stripe.V2CoreAccount.Requirements.Summary?

        public init(
            alternatives: [Stripe.V2CoreAccount.Requirements.Alternatives]? = nil,
            entries: [Stripe.V2CoreAccount.Requirements.Entries]? = nil,
            summary: Stripe.V2CoreAccount.Requirements.Summary? = nil
        ) {
            self.alternatives = alternatives
            self.entries = entries
            self.summary = summary
        }
    }
}
