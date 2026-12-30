public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_4
public import Stripe_Types_5
public import Stripe_Types_6
public import Stripe_Types_7

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutSession: Hashable, Sendable, JSON.Coded {
        public var automaticTax: Stripe.PaymentPagesCheckoutSessionAutomaticTax
        public var created: Int64
        public var customFields: [Stripe.PaymentPagesCheckoutSessionCustomFields]
        public var customText: Stripe.PaymentPagesCheckoutSessionCustomText
        public var expiresAt: Int64
        public var id: String
        public var livemode: Bool
        public var mode: Stripe.CheckoutSession.Mode
        public let object: Stripe.CheckoutSession.Object
        public var paymentMethodTypes: [String]
        public var paymentStatus: Stripe.CheckoutSession.PaymentStatus
        public var shippingOptions: [Stripe.PaymentPagesCheckoutSessionShippingOption]
        public var adaptivePricing: Stripe.PaymentPagesCheckoutSessionAdaptivePricing?
        public var afterExpiration: Stripe.PaymentPagesCheckoutSessionAfterExpiration?
        public var allowPromotionCodes: Bool?
        public var allowedPaymentMethodTypes: [String]?
        public var amountSubtotal: Int64?
        public var amountTotal: Int64?
        public var billingAddressCollection: Stripe.CheckoutSession.BillingAddressCollection?
        public var brandingSettings: Stripe.PaymentPagesCheckoutSessionBrandingSettings?
        public var cancelUrl: String?
        public var clientReferenceId: String?
        public var clientSecret: String?
        public var collectedInformation: Stripe.PaymentPagesCheckoutSessionCollectedInformation?
        public var consent: Stripe.PaymentPagesCheckoutSessionConsent?
        public var consentCollection: Stripe.PaymentPagesCheckoutSessionConsentCollection?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var currencyConversion: Stripe.PaymentPagesCheckoutSessionCurrencyConversion?
        public var customer: Stripe.CheckoutSession.Customer?
        public var customerAccount: String?
        public var customerCreation: Stripe.CheckoutSession.CustomerCreation?
        public var customerDetails: Stripe.PaymentPagesCheckoutSessionCustomerDetails?
        public var customerEmail: String?
        public var discounts: [Stripe.PaymentPagesCheckoutSessionDiscount]?
        public var excludedPaymentMethodTypes: [String]?
        public var integrationIdentifier: String?
        public var invoice: Stripe.Expandable<Stripe.Invoice>?
        public var invoiceCreation: Stripe.PaymentPagesCheckoutSessionInvoiceCreation?
        public var lineItems: Stripe.CheckoutSession.LineItems?
        public var locale: Stripe.CheckoutSession.Locale?
        public var managedPayments: Stripe.PaymentPagesCheckoutSessionManagedPayments?
        public var metadata: [String: String]?
        public var nameCollection: Stripe.PaymentPagesCheckoutSessionNameCollection?
        public var optionalItems: [Stripe.PaymentPagesCheckoutSessionOptionalItem]?
        public var originContext: Stripe.CheckoutSession.OriginContext?
        public var paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>?
        public var paymentLink: Stripe.Expandable<Stripe.PaymentLink>?
        public var paymentMethodCollection: Stripe.CheckoutSession.PaymentMethodCollection?
        public var paymentMethodConfigurationDetails: Stripe.PaymentMethodConfigBizPaymentMethodConfigurationDetails?
        public var paymentMethodOptions: Stripe.CheckoutSessionPaymentMethodOptions?
        public var permissions: Stripe.PaymentPagesCheckoutSessionPermissions?
        public var phoneNumberCollection: Stripe.PaymentPagesCheckoutSessionPhoneNumberCollection?
        public var presentmentDetails: Stripe.PaymentFlowsPaymentIntentPresentmentDetails?
        public var recoveredFrom: String?
        public var redirectOnCompletion: Stripe.CheckoutSession.RedirectOnCompletion?
        public var returnUrl: String?
        public var savedPaymentMethodOptions: Stripe.PaymentPagesCheckoutSessionSavedPaymentMethodOptions?
        public var setupIntent: Stripe.Expandable<Stripe.SetupIntent>?
        public var shippingAddressCollection: Stripe.PaymentPagesCheckoutSessionShippingAddressCollection?
        public var shippingCost: Stripe.PaymentPagesCheckoutSessionShippingCost?
        public var status: Stripe.CheckoutSession.Status?
        public var submitType: Stripe.CheckoutSession.SubmitType?
        public var subscription: Stripe.Expandable<Stripe.Subscription>?
        public var successUrl: String?
        public var taxIdCollection: Stripe.PaymentPagesCheckoutSessionTaxIdCollection?
        public var totalDetails: Stripe.PaymentPagesCheckoutSessionTotalDetails?
        public var uiMode: Stripe.CheckoutSession.UiMode?
        public var url: String?
        public var walletOptions: Stripe.CheckoutSessionWalletOptions?

        @inline(never)
        public init(
            automaticTax: Stripe.PaymentPagesCheckoutSessionAutomaticTax,
            created: Int64,
            customFields: [Stripe.PaymentPagesCheckoutSessionCustomFields],
            customText: Stripe.PaymentPagesCheckoutSessionCustomText,
            expiresAt: Int64,
            id: String,
            livemode: Bool,
            mode: Stripe.CheckoutSession.Mode,
            paymentMethodTypes: [String],
            paymentStatus: Stripe.CheckoutSession.PaymentStatus,
            shippingOptions: [Stripe.PaymentPagesCheckoutSessionShippingOption],
            adaptivePricing: Stripe.PaymentPagesCheckoutSessionAdaptivePricing? = nil,
            afterExpiration: Stripe.PaymentPagesCheckoutSessionAfterExpiration? = nil,
            allowPromotionCodes: Bool? = nil,
            allowedPaymentMethodTypes: [String]? = nil,
            amountSubtotal: Int64? = nil,
            amountTotal: Int64? = nil,
            billingAddressCollection: Stripe.CheckoutSession.BillingAddressCollection? = nil,
            brandingSettings: Stripe.PaymentPagesCheckoutSessionBrandingSettings? = nil,
            cancelUrl: String? = nil,
            clientReferenceId: String? = nil,
            clientSecret: String? = nil,
            collectedInformation: Stripe.PaymentPagesCheckoutSessionCollectedInformation? = nil,
            consent: Stripe.PaymentPagesCheckoutSessionConsent? = nil,
            consentCollection: Stripe.PaymentPagesCheckoutSessionConsentCollection? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            currencyConversion: Stripe.PaymentPagesCheckoutSessionCurrencyConversion? = nil,
            customer: Stripe.CheckoutSession.Customer? = nil,
            customerAccount: String? = nil,
            customerCreation: Stripe.CheckoutSession.CustomerCreation? = nil,
            customerDetails: Stripe.PaymentPagesCheckoutSessionCustomerDetails? = nil,
            customerEmail: String? = nil,
            discounts: [Stripe.PaymentPagesCheckoutSessionDiscount]? = nil,
            excludedPaymentMethodTypes: [String]? = nil,
            integrationIdentifier: String? = nil,
            invoice: Stripe.Expandable<Stripe.Invoice>? = nil,
            invoiceCreation: Stripe.PaymentPagesCheckoutSessionInvoiceCreation? = nil,
            lineItems: Stripe.CheckoutSession.LineItems? = nil,
            locale: Stripe.CheckoutSession.Locale? = nil,
            managedPayments: Stripe.PaymentPagesCheckoutSessionManagedPayments? = nil,
            metadata: [String: String]? = nil,
            nameCollection: Stripe.PaymentPagesCheckoutSessionNameCollection? = nil,
            optionalItems: [Stripe.PaymentPagesCheckoutSessionOptionalItem]? = nil,
            originContext: Stripe.CheckoutSession.OriginContext? = nil,
            paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>? = nil,
            paymentLink: Stripe.Expandable<Stripe.PaymentLink>? = nil,
            paymentMethodCollection: Stripe.CheckoutSession.PaymentMethodCollection? = nil,
            paymentMethodConfigurationDetails: Stripe.PaymentMethodConfigBizPaymentMethodConfigurationDetails? = nil,
            paymentMethodOptions: Stripe.CheckoutSessionPaymentMethodOptions? = nil,
            permissions: Stripe.PaymentPagesCheckoutSessionPermissions? = nil,
            phoneNumberCollection: Stripe.PaymentPagesCheckoutSessionPhoneNumberCollection? = nil,
            presentmentDetails: Stripe.PaymentFlowsPaymentIntentPresentmentDetails? = nil,
            recoveredFrom: String? = nil,
            redirectOnCompletion: Stripe.CheckoutSession.RedirectOnCompletion? = nil,
            returnUrl: String? = nil,
            savedPaymentMethodOptions: Stripe.PaymentPagesCheckoutSessionSavedPaymentMethodOptions? = nil,
            setupIntent: Stripe.Expandable<Stripe.SetupIntent>? = nil,
            shippingAddressCollection: Stripe.PaymentPagesCheckoutSessionShippingAddressCollection? = nil,
            shippingCost: Stripe.PaymentPagesCheckoutSessionShippingCost? = nil,
            status: Stripe.CheckoutSession.Status? = nil,
            submitType: Stripe.CheckoutSession.SubmitType? = nil,
            subscription: Stripe.Expandable<Stripe.Subscription>? = nil,
            successUrl: String? = nil,
            taxIdCollection: Stripe.PaymentPagesCheckoutSessionTaxIdCollection? = nil,
            totalDetails: Stripe.PaymentPagesCheckoutSessionTotalDetails? = nil,
            uiMode: Stripe.CheckoutSession.UiMode? = nil,
            url: String? = nil,
            walletOptions: Stripe.CheckoutSessionWalletOptions? = nil
        ) {
            self.automaticTax = automaticTax
            self.created = created
            self.customFields = customFields
            self.customText = customText
            self.expiresAt = expiresAt
            self.id = id
            self.livemode = livemode
            self.mode = mode
            self.paymentMethodTypes = paymentMethodTypes
            self.paymentStatus = paymentStatus
            self.shippingOptions = shippingOptions
            self.adaptivePricing = adaptivePricing
            self.afterExpiration = afterExpiration
            self.allowPromotionCodes = allowPromotionCodes
            self.allowedPaymentMethodTypes = allowedPaymentMethodTypes
            self.amountSubtotal = amountSubtotal
            self.amountTotal = amountTotal
            self.billingAddressCollection = billingAddressCollection
            self.brandingSettings = brandingSettings
            self.cancelUrl = cancelUrl
            self.clientReferenceId = clientReferenceId
            self.clientSecret = clientSecret
            self.collectedInformation = collectedInformation
            self.consent = consent
            self.consentCollection = consentCollection
            self.currency = currency
            self.currencyConversion = currencyConversion
            self.customer = customer
            self.customerAccount = customerAccount
            self.customerCreation = customerCreation
            self.customerDetails = customerDetails
            self.customerEmail = customerEmail
            self.discounts = discounts
            self.excludedPaymentMethodTypes = excludedPaymentMethodTypes
            self.integrationIdentifier = integrationIdentifier
            self.invoice = invoice
            self.invoiceCreation = invoiceCreation
            self.lineItems = lineItems
            self.locale = locale
            self.managedPayments = managedPayments
            self.metadata = metadata
            self.nameCollection = nameCollection
            self.optionalItems = optionalItems
            self.originContext = originContext
            self.paymentIntent = paymentIntent
            self.paymentLink = paymentLink
            self.paymentMethodCollection = paymentMethodCollection
            self.paymentMethodConfigurationDetails = paymentMethodConfigurationDetails
            self.paymentMethodOptions = paymentMethodOptions
            self.permissions = permissions
            self.phoneNumberCollection = phoneNumberCollection
            self.presentmentDetails = presentmentDetails
            self.recoveredFrom = recoveredFrom
            self.redirectOnCompletion = redirectOnCompletion
            self.returnUrl = returnUrl
            self.savedPaymentMethodOptions = savedPaymentMethodOptions
            self.setupIntent = setupIntent
            self.shippingAddressCollection = shippingAddressCollection
            self.shippingCost = shippingCost
            self.status = status
            self.submitType = submitType
            self.subscription = subscription
            self.successUrl = successUrl
            self.taxIdCollection = taxIdCollection
            self.totalDetails = totalDetails
            self.uiMode = uiMode
            self.url = url
            self.walletOptions = walletOptions
            self.object = .checkoutSession
        }

        private init(
            automaticTax: Stripe.PaymentPagesCheckoutSessionAutomaticTax,
            created: Int64,
            customFields: [Stripe.PaymentPagesCheckoutSessionCustomFields],
            customText: Stripe.PaymentPagesCheckoutSessionCustomText,
            expiresAt: Int64,
            id: String,
            livemode: Bool,
            mode: Stripe.CheckoutSession.Mode,
            object: Stripe.CheckoutSession.Object,
            paymentMethodTypes: [String],
            paymentStatus: Stripe.CheckoutSession.PaymentStatus,
            shippingOptions: [Stripe.PaymentPagesCheckoutSessionShippingOption],
            adaptivePricing: Stripe.PaymentPagesCheckoutSessionAdaptivePricing?,
            afterExpiration: Stripe.PaymentPagesCheckoutSessionAfterExpiration?,
            allowPromotionCodes: Bool?,
            allowedPaymentMethodTypes: [String]?,
            amountSubtotal: Int64?,
            amountTotal: Int64?,
            billingAddressCollection: Stripe.CheckoutSession.BillingAddressCollection?,
            brandingSettings: Stripe.PaymentPagesCheckoutSessionBrandingSettings?,
            cancelUrl: String?,
            clientReferenceId: String?,
            clientSecret: String?,
            collectedInformation: Stripe.PaymentPagesCheckoutSessionCollectedInformation?,
            consent: Stripe.PaymentPagesCheckoutSessionConsent?,
            consentCollection: Stripe.PaymentPagesCheckoutSessionConsentCollection?,
            currency: Coder::Coder.Text<ISO.`4217`.Code>?,
            currencyConversion: Stripe.PaymentPagesCheckoutSessionCurrencyConversion?,
            customer: Stripe.CheckoutSession.Customer?,
            customerAccount: String?,
            customerCreation: Stripe.CheckoutSession.CustomerCreation?,
            customerDetails: Stripe.PaymentPagesCheckoutSessionCustomerDetails?,
            customerEmail: String?,
            discounts: [Stripe.PaymentPagesCheckoutSessionDiscount]?,
            excludedPaymentMethodTypes: [String]?,
            integrationIdentifier: String?,
            invoice: Stripe.Expandable<Stripe.Invoice>?,
            invoiceCreation: Stripe.PaymentPagesCheckoutSessionInvoiceCreation?,
            lineItems: Stripe.CheckoutSession.LineItems?,
            locale: Stripe.CheckoutSession.Locale?,
            managedPayments: Stripe.PaymentPagesCheckoutSessionManagedPayments?,
            metadata: [String: String]?,
            nameCollection: Stripe.PaymentPagesCheckoutSessionNameCollection?,
            optionalItems: [Stripe.PaymentPagesCheckoutSessionOptionalItem]?,
            originContext: Stripe.CheckoutSession.OriginContext?,
            paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>?,
            paymentLink: Stripe.Expandable<Stripe.PaymentLink>?,
            paymentMethodCollection: Stripe.CheckoutSession.PaymentMethodCollection?,
            paymentMethodConfigurationDetails: Stripe.PaymentMethodConfigBizPaymentMethodConfigurationDetails?,
            paymentMethodOptions: Stripe.CheckoutSessionPaymentMethodOptions?,
            permissions: Stripe.PaymentPagesCheckoutSessionPermissions?,
            phoneNumberCollection: Stripe.PaymentPagesCheckoutSessionPhoneNumberCollection?,
            presentmentDetails: Stripe.PaymentFlowsPaymentIntentPresentmentDetails?,
            recoveredFrom: String?,
            redirectOnCompletion: Stripe.CheckoutSession.RedirectOnCompletion?,
            returnUrl: String?,
            savedPaymentMethodOptions: Stripe.PaymentPagesCheckoutSessionSavedPaymentMethodOptions?,
            setupIntent: Stripe.Expandable<Stripe.SetupIntent>?,
            shippingAddressCollection: Stripe.PaymentPagesCheckoutSessionShippingAddressCollection?,
            shippingCost: Stripe.PaymentPagesCheckoutSessionShippingCost?,
            status: Stripe.CheckoutSession.Status?,
            submitType: Stripe.CheckoutSession.SubmitType?,
            subscription: Stripe.Expandable<Stripe.Subscription>?,
            successUrl: String?,
            taxIdCollection: Stripe.PaymentPagesCheckoutSessionTaxIdCollection?,
            totalDetails: Stripe.PaymentPagesCheckoutSessionTotalDetails?,
            uiMode: Stripe.CheckoutSession.UiMode?,
            url: String?,
            walletOptions: Stripe.CheckoutSessionWalletOptions?
        ) {
            self.automaticTax = automaticTax
            self.created = created
            self.customFields = customFields
            self.customText = customText
            self.expiresAt = expiresAt
            self.id = id
            self.livemode = livemode
            self.mode = mode
            self.object = object
            self.paymentMethodTypes = paymentMethodTypes
            self.paymentStatus = paymentStatus
            self.shippingOptions = shippingOptions
            self.adaptivePricing = adaptivePricing
            self.afterExpiration = afterExpiration
            self.allowPromotionCodes = allowPromotionCodes
            self.allowedPaymentMethodTypes = allowedPaymentMethodTypes
            self.amountSubtotal = amountSubtotal
            self.amountTotal = amountTotal
            self.billingAddressCollection = billingAddressCollection
            self.brandingSettings = brandingSettings
            self.cancelUrl = cancelUrl
            self.clientReferenceId = clientReferenceId
            self.clientSecret = clientSecret
            self.collectedInformation = collectedInformation
            self.consent = consent
            self.consentCollection = consentCollection
            self.currency = currency
            self.currencyConversion = currencyConversion
            self.customer = customer
            self.customerAccount = customerAccount
            self.customerCreation = customerCreation
            self.customerDetails = customerDetails
            self.customerEmail = customerEmail
            self.discounts = discounts
            self.excludedPaymentMethodTypes = excludedPaymentMethodTypes
            self.integrationIdentifier = integrationIdentifier
            self.invoice = invoice
            self.invoiceCreation = invoiceCreation
            self.lineItems = lineItems
            self.locale = locale
            self.managedPayments = managedPayments
            self.metadata = metadata
            self.nameCollection = nameCollection
            self.optionalItems = optionalItems
            self.originContext = originContext
            self.paymentIntent = paymentIntent
            self.paymentLink = paymentLink
            self.paymentMethodCollection = paymentMethodCollection
            self.paymentMethodConfigurationDetails = paymentMethodConfigurationDetails
            self.paymentMethodOptions = paymentMethodOptions
            self.permissions = permissions
            self.phoneNumberCollection = phoneNumberCollection
            self.presentmentDetails = presentmentDetails
            self.recoveredFrom = recoveredFrom
            self.redirectOnCompletion = redirectOnCompletion
            self.returnUrl = returnUrl
            self.savedPaymentMethodOptions = savedPaymentMethodOptions
            self.setupIntent = setupIntent
            self.shippingAddressCollection = shippingAddressCollection
            self.shippingCost = shippingCost
            self.status = status
            self.submitType = submitType
            self.subscription = subscription
            self.successUrl = successUrl
            self.taxIdCollection = taxIdCollection
            self.totalDetails = totalDetails
            self.uiMode = uiMode
            self.url = url
            self.walletOptions = walletOptions
        }
    }
}

extension Stripe.CheckoutSession.BillingAddressCollection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension Stripe.CheckoutSession.Customer {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("customer") { return .deletedCustomer(try Stripe.DeletedCustomer.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("customer") { return .customer(try Stripe.Customer.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .customer(let value): try Stripe.Customer.coder.json(value)
                case .deletedCustomer(let value): try Stripe.DeletedCustomer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.CheckoutSession.CustomerCreation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always": .always
            case "if_required": .ifRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "always"
        case .ifRequired: "if_required"
        case .other(let value): value
        }
    }
}

extension Stripe.CheckoutSession.LineItems.Object {
    public var description: String { rawValue }
}

extension Stripe.CheckoutSession.LineItems {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.CheckoutSession.Locale {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ar": .ar
            case "auto": .auto
            case "bg": .bg
            case "cs": .cs
            case "da": .da
            case "de": .de
            case "el": .el
            case "en": .en
            case "en-GB": .enGb
            case "es": .es
            case "es-419": .es419
            case "et": .et
            case "fi": .fi
            case "fil": .fil
            case "fr": .fr
            case "fr-CA": .frCa
            case "he": .he
            case "hi-IN": .hiIn
            case "hr": .hr
            case "hu": .hu
            case "id": .id
            case "it": .it
            case "ja": .ja
            case "ko": .ko
            case "lt": .lt
            case "lv": .lv
            case "ms": .ms
            case "mt": .mt
            case "nb": .nb
            case "nl": .nl
            case "pl": .pl
            case "pt": .pt
            case "pt-BR": .ptBr
            case "ro": .ro
            case "ru": .ru
            case "sk": .sk
            case "sl": .sl
            case "sv": .sv
            case "th": .th
            case "tr": .tr
            case "vi": .vi
            case "zh": .zh
            case "zh-HK": .zhHk
            case "zh-TW": .zhTw
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ar: "ar"
        case .auto: "auto"
        case .bg: "bg"
        case .cs: "cs"
        case .da: "da"
        case .de: "de"
        case .el: "el"
        case .en: "en"
        case .enGb: "en-GB"
        case .es: "es"
        case .es419: "es-419"
        case .et: "et"
        case .fi: "fi"
        case .fil: "fil"
        case .fr: "fr"
        case .frCa: "fr-CA"
        case .he: "he"
        case .hiIn: "hi-IN"
        case .hr: "hr"
        case .hu: "hu"
        case .id: "id"
        case .it: "it"
        case .ja: "ja"
        case .ko: "ko"
        case .lt: "lt"
        case .lv: "lv"
        case .ms: "ms"
        case .mt: "mt"
        case .nb: "nb"
        case .nl: "nl"
        case .pl: "pl"
        case .pt: "pt"
        case .ptBr: "pt-BR"
        case .ro: "ro"
        case .ru: "ru"
        case .sk: "sk"
        case .sl: "sl"
        case .sv: "sv"
        case .th: "th"
        case .tr: "tr"
        case .vi: "vi"
        case .zh: "zh"
        case .zhHk: "zh-HK"
        case .zhTw: "zh-TW"
        case .other(let value): value
        }
    }
}

extension Stripe.CheckoutSession.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "payment": .payment
            case "setup": .setup
            case "subscription": .subscription
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .payment: "payment"
        case .setup: "setup"
        case .subscription: "subscription"
        case .other(let value): value
        }
    }
}

extension Stripe.CheckoutSession.Object {
    public var description: String { rawValue }
}

extension Stripe.CheckoutSession.OriginContext {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mobile_app": .mobileApp
            case "web": .web
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mobileApp: "mobile_app"
        case .web: "web"
        case .other(let value): value
        }
    }
}

extension Stripe.CheckoutSession.PaymentMethodCollection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always": .always
            case "if_required": .ifRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "always"
        case .ifRequired: "if_required"
        case .other(let value): value
        }
    }
}

extension Stripe.CheckoutSession.PaymentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no_payment_required": .noPaymentRequired
            case "paid": .paid
            case "unpaid": .unpaid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noPaymentRequired: "no_payment_required"
        case .paid: "paid"
        case .unpaid: "unpaid"
        case .other(let value): value
        }
    }
}

extension Stripe.CheckoutSession.RedirectOnCompletion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always": .always
            case "if_required": .ifRequired
            case "never": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "always"
        case .ifRequired: "if_required"
        case .never: "never"
        case .other(let value): value
        }
    }
}

extension Stripe.CheckoutSession.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "complete": .complete
            case "expired": .expired
            case "open": .open
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "complete"
        case .expired: "expired"
        case .open: "open"
        case .other(let value): value
        }
    }
}

extension Stripe.CheckoutSession.SubmitType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "book": .book
            case "donate": .donate
            case "pay": .pay
            case "subscribe": .subscribe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .book: "book"
        case .donate: "donate"
        case .pay: "pay"
        case .subscribe: "subscribe"
        case .other(let value): value
        }
    }
}

extension Stripe.CheckoutSession.UiMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "elements": .elements
            case "embedded_page": .embeddedPage
            case "form": .form
            case "hosted_page": .hostedPage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .elements: "elements"
        case .embeddedPage: "embedded_page"
        case .form: "form"
        case .hostedPage: "hosted_page"
        case .other(let value): value
        }
    }
}

extension Stripe.CheckoutSession {
    public enum BillingAddressCollection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case required
        case other(String)
    }
}

extension Stripe.CheckoutSession {
    public enum Customer: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case customer(Stripe.Customer)
        indirect case deletedCustomer(Stripe.DeletedCustomer)
        case other(JSON)
    }
}

extension Stripe.CheckoutSession {
    public enum CustomerCreation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case ifRequired
        case other(String)
    }
}

extension Stripe.CheckoutSession {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Item]
        public var hasMore: Bool
        public let object: Stripe.CheckoutSession.LineItems.Object
        public var url: String

        public init(data: [Stripe.Item], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Item], hasMore: Bool, object: Stripe.CheckoutSession.LineItems.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension Stripe.CheckoutSession {
    public enum Locale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ar
        case auto
        case bg
        case cs
        case da
        case de
        case el
        case en
        case enGb
        case es
        case es419
        case et
        case fi
        case fil
        case fr
        case frCa
        case he
        case hiIn
        case hr
        case hu
        case id
        case it
        case ja
        case ko
        case lt
        case lv
        case ms
        case mt
        case nb
        case nl
        case pl
        case pt
        case ptBr
        case ro
        case ru
        case sk
        case sl
        case sv
        case th
        case tr
        case vi
        case zh
        case zhHk
        case zhTw
        case other(String)
    }
}

extension Stripe.CheckoutSession {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case payment
        case setup
        case subscription
        case other(String)
    }
}

extension Stripe.CheckoutSession {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case checkoutSession = "checkout.session"
    }
}

extension Stripe.CheckoutSession {
    public enum OriginContext: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mobileApp
        case web
        case other(String)
    }
}

extension Stripe.CheckoutSession {
    public enum PaymentMethodCollection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case ifRequired
        case other(String)
    }
}

extension Stripe.CheckoutSession {
    public enum PaymentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noPaymentRequired
        case paid
        case unpaid
        case other(String)
    }
}

extension Stripe.CheckoutSession {
    public enum RedirectOnCompletion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case ifRequired
        case never
        case other(String)
    }
}

extension Stripe.CheckoutSession {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case expired
        case open
        case other(String)
    }
}

extension Stripe.CheckoutSession {
    public enum SubmitType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case book
        case donate
        case pay
        case subscribe
        case other(String)
    }
}

extension Stripe.CheckoutSession {
    public enum UiMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elements
        case embeddedPage
        case form
        case hostedPage
        case other(String)
    }
}
