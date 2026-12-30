public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
import Form_ISO_4217
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import ISO_4217
public import Interface
public import JSON
import JSON_Decimal
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types

extension StripeContracts3.Checkout {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var lineItems: StripeContracts3.Checkout.Sessions.LineItems { get }
            func list(_ query: StripeContracts3.Checkout.Sessions.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts3.Checkout.Sessions.Reply.List
            func create(
                _ headers: StripeContracts3.Checkout.Sessions.Request.CreateHeaders,
                _ request: StripeContracts3.Checkout.Sessions.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.CheckoutSession
            func get(session: String, _ query: StripeContracts3.Checkout.Sessions.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.CheckoutSession
            func update(
                session: String,
                _ headers: StripeContracts3.Checkout.Sessions.Request.UpdateHeaders,
                _ request: StripeContracts3.Checkout.Sessions.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.CheckoutSession
            func expire(
                session: String,
                _ headers: StripeContracts3.Checkout.Sessions.Request.ExpireHeaders,
                _ request: StripeContracts3.Checkout.Sessions.Request.Expire
            ) async throws(Stripe.Failure) -> Stripe.CheckoutSession
        }
    }
}

extension StripeContracts3.Checkout.Sessions: HTTP.Interface {}

extension StripeContracts3.Checkout.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/checkout/sessions"
        HTTP.Query.form(StripeContracts3.Checkout.Sessions.Request.ListQuery.self)
    }
}

extension StripeContracts3.Checkout.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/checkout/sessions"
        HTTP.Header.record(StripeContracts3.Checkout.Sessions.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts3.Checkout.Sessions.Request.Create.self)
    }
}

extension StripeContracts3.Checkout.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/checkout/sessions"
        \.session
        HTTP.Query.form(StripeContracts3.Checkout.Sessions.Request.GetQuery.self)
    }
}

extension StripeContracts3.Checkout.Sessions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/checkout/sessions"
        \.session
        HTTP.Header.record(StripeContracts3.Checkout.Sessions.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts3.Checkout.Sessions.Request.Update.self)
    }
}

extension StripeContracts3.Checkout.Sessions.Expire: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/checkout/sessions"
        \.session
        "expire"
        HTTP.Header.record(StripeContracts3.Checkout.Sessions.Request.ExpireHeaders.self)
        HTTP.Body.form(StripeContracts3.Checkout.Sessions.Request.Expire.self)
    }
}

extension StripeContracts3.Checkout.Sessions {
    public enum Request {}
}

extension StripeContracts3.Checkout.Sessions.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts3.Checkout.Sessions.Request.ListQuery.Created?
        public var customer: String?
        public var customerAccount: String?
        public var customerDetails: StripeContracts3.Checkout.Sessions.Request.ListQuery.CustomerDetails?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var paymentIntent: String?
        public var paymentLink: String?
        public var startingAfter: String?
        public var status: StripeContracts3.Checkout.Sessions.Request.ListQuery.Status?
        public var subscription: String?

        public init(
            created: StripeContracts3.Checkout.Sessions.Request.ListQuery.Created? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            customerDetails: StripeContracts3.Checkout.Sessions.Request.ListQuery.CustomerDetails? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            paymentIntent: String? = nil,
            paymentLink: String? = nil,
            startingAfter: String? = nil,
            status: StripeContracts3.Checkout.Sessions.Request.ListQuery.Status? = nil,
            subscription: String? = nil
        ) {
            self.created = created
            self.customer = customer
            self.customerAccount = customerAccount
            self.customerDetails = customerDetails
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.paymentIntent = paymentIntent
            self.paymentLink = paymentLink
            self.startingAfter = startingAfter
            self.status = status
            self.subscription = subscription
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var adaptivePricing: StripeContracts3.Checkout.Sessions.Request.Create.AdaptivePricing?
        public var afterExpiration: StripeContracts3.Checkout.Sessions.Request.Create.AfterExpiration?
        public var allowPromotionCodes: Bool?
        public var allowedPaymentMethodTypes: [StripeContracts3.Checkout.Sessions.Request.Create.AllowedPaymentMethodTypes]?
        public var automaticTax: StripeContracts3.Checkout.Sessions.Request.Create.AutomaticTax?
        public var billingAddressCollection: StripeContracts3.Checkout.Sessions.Request.Create.BillingAddressCollection?
        public var brandingSettings: StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings?
        public var cancelUrl: String?
        public var clientReferenceId: String?
        public var consentCollection: StripeContracts3.Checkout.Sessions.Request.Create.ConsentCollection?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var customFields: [StripeContracts3.Checkout.Sessions.Request.Create.CustomFields]?
        public var customText: StripeContracts3.Checkout.Sessions.Request.Create.CustomText?
        public var customer: String?
        public var customerAccount: String?
        public var customerCreation: StripeContracts3.Checkout.Sessions.Request.Create.CustomerCreation?
        public var customerEmail: String?
        public var customerUpdate: StripeContracts3.Checkout.Sessions.Request.Create.CustomerUpdate?
        public var discounts: [StripeContracts3.Checkout.Sessions.Request.Create.Discounts]?
        public var excludedPaymentMethodTypes: [StripeContracts3.Checkout.Sessions.Request.Create.ExcludedPaymentMethodTypes]?
        public var expand: [String]?
        public var expiresAt: Int64?
        public var integrationIdentifier: String?
        public var invoiceCreation: StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation?
        public var lineItems: [StripeContracts3.Checkout.Sessions.Request.Create.LineItems]?
        public var locale: StripeContracts3.Checkout.Sessions.Request.Create.Locale?
        public var managedPayments: StripeContracts3.Checkout.Sessions.Request.Create.ManagedPayments?
        public var metadata: [String: String]?
        public var mode: StripeContracts3.Checkout.Sessions.Request.Create.Mode?
        public var nameCollection: StripeContracts3.Checkout.Sessions.Request.Create.NameCollection?
        public var optionalItems: [StripeContracts3.Checkout.Sessions.Request.Create.OptionalItems]?
        public var originContext: StripeContracts3.Checkout.Sessions.Request.Create.OriginContext?
        public var paymentIntentData: StripeContracts3.Checkout.Sessions.Request.Create.PaymentIntentData?
        public var paymentMethodCollection: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodCollection?
        public var paymentMethodConfiguration: String?
        public var paymentMethodData: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodData?
        public var paymentMethodOptions: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions?
        public var permissions: StripeContracts3.Checkout.Sessions.Request.Create.Permissions?
        public var phoneNumberCollection: StripeContracts3.Checkout.Sessions.Request.Create.PhoneNumberCollection?
        public var redirectOnCompletion: StripeContracts3.Checkout.Sessions.Request.Create.RedirectOnCompletion?
        public var returnUrl: String?
        public var savedPaymentMethodOptions: StripeContracts3.Checkout.Sessions.Request.Create.SavedPaymentMethodOptions?
        public var setupIntentData: StripeContracts3.Checkout.Sessions.Request.Create.SetupIntentData?
        public var shippingAddressCollection: StripeContracts3.Checkout.Sessions.Request.Create.ShippingAddressCollection?
        public var shippingOptions: [StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions]?
        public var submitType: StripeContracts3.Checkout.Sessions.Request.Create.SubmitType?
        public var subscriptionData: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData?
        public var successUrl: String?
        public var taxIdCollection: StripeContracts3.Checkout.Sessions.Request.Create.TaxIdCollection?
        public var uiMode: StripeContracts3.Checkout.Sessions.Request.Create.UiMode?
        public var walletOptions: StripeContracts3.Checkout.Sessions.Request.Create.WalletOptions?

        @inline(never)
        public init(
            adaptivePricing: StripeContracts3.Checkout.Sessions.Request.Create.AdaptivePricing? = nil,
            afterExpiration: StripeContracts3.Checkout.Sessions.Request.Create.AfterExpiration? = nil,
            allowPromotionCodes: Bool? = nil,
            allowedPaymentMethodTypes: [StripeContracts3.Checkout.Sessions.Request.Create.AllowedPaymentMethodTypes]? = nil,
            automaticTax: StripeContracts3.Checkout.Sessions.Request.Create.AutomaticTax? = nil,
            billingAddressCollection: StripeContracts3.Checkout.Sessions.Request.Create.BillingAddressCollection? = nil,
            brandingSettings: StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings? = nil,
            cancelUrl: String? = nil,
            clientReferenceId: String? = nil,
            consentCollection: StripeContracts3.Checkout.Sessions.Request.Create.ConsentCollection? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            customFields: [StripeContracts3.Checkout.Sessions.Request.Create.CustomFields]? = nil,
            customText: StripeContracts3.Checkout.Sessions.Request.Create.CustomText? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            customerCreation: StripeContracts3.Checkout.Sessions.Request.Create.CustomerCreation? = nil,
            customerEmail: String? = nil,
            customerUpdate: StripeContracts3.Checkout.Sessions.Request.Create.CustomerUpdate? = nil,
            discounts: [StripeContracts3.Checkout.Sessions.Request.Create.Discounts]? = nil,
            excludedPaymentMethodTypes: [StripeContracts3.Checkout.Sessions.Request.Create.ExcludedPaymentMethodTypes]? = nil,
            expand: [String]? = nil,
            expiresAt: Int64? = nil,
            integrationIdentifier: String? = nil,
            invoiceCreation: StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation? = nil,
            lineItems: [StripeContracts3.Checkout.Sessions.Request.Create.LineItems]? = nil,
            locale: StripeContracts3.Checkout.Sessions.Request.Create.Locale? = nil,
            managedPayments: StripeContracts3.Checkout.Sessions.Request.Create.ManagedPayments? = nil,
            metadata: [String: String]? = nil,
            mode: StripeContracts3.Checkout.Sessions.Request.Create.Mode? = nil,
            nameCollection: StripeContracts3.Checkout.Sessions.Request.Create.NameCollection? = nil,
            optionalItems: [StripeContracts3.Checkout.Sessions.Request.Create.OptionalItems]? = nil,
            originContext: StripeContracts3.Checkout.Sessions.Request.Create.OriginContext? = nil,
            paymentIntentData: StripeContracts3.Checkout.Sessions.Request.Create.PaymentIntentData? = nil,
            paymentMethodCollection: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodCollection? = nil,
            paymentMethodConfiguration: String? = nil,
            paymentMethodData: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodData? = nil,
            paymentMethodOptions: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions? = nil,
            permissions: StripeContracts3.Checkout.Sessions.Request.Create.Permissions? = nil,
            phoneNumberCollection: StripeContracts3.Checkout.Sessions.Request.Create.PhoneNumberCollection? = nil,
            redirectOnCompletion: StripeContracts3.Checkout.Sessions.Request.Create.RedirectOnCompletion? = nil,
            returnUrl: String? = nil,
            savedPaymentMethodOptions: StripeContracts3.Checkout.Sessions.Request.Create.SavedPaymentMethodOptions? = nil,
            setupIntentData: StripeContracts3.Checkout.Sessions.Request.Create.SetupIntentData? = nil,
            shippingAddressCollection: StripeContracts3.Checkout.Sessions.Request.Create.ShippingAddressCollection? = nil,
            shippingOptions: [StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions]? = nil,
            submitType: StripeContracts3.Checkout.Sessions.Request.Create.SubmitType? = nil,
            subscriptionData: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData? = nil,
            successUrl: String? = nil,
            taxIdCollection: StripeContracts3.Checkout.Sessions.Request.Create.TaxIdCollection? = nil,
            uiMode: StripeContracts3.Checkout.Sessions.Request.Create.UiMode? = nil,
            walletOptions: StripeContracts3.Checkout.Sessions.Request.Create.WalletOptions? = nil
        ) {
            self.adaptivePricing = adaptivePricing
            self.afterExpiration = afterExpiration
            self.allowPromotionCodes = allowPromotionCodes
            self.allowedPaymentMethodTypes = allowedPaymentMethodTypes
            self.automaticTax = automaticTax
            self.billingAddressCollection = billingAddressCollection
            self.brandingSettings = brandingSettings
            self.cancelUrl = cancelUrl
            self.clientReferenceId = clientReferenceId
            self.consentCollection = consentCollection
            self.currency = currency
            self.customFields = customFields
            self.customText = customText
            self.customer = customer
            self.customerAccount = customerAccount
            self.customerCreation = customerCreation
            self.customerEmail = customerEmail
            self.customerUpdate = customerUpdate
            self.discounts = discounts
            self.excludedPaymentMethodTypes = excludedPaymentMethodTypes
            self.expand = expand
            self.expiresAt = expiresAt
            self.integrationIdentifier = integrationIdentifier
            self.invoiceCreation = invoiceCreation
            self.lineItems = lineItems
            self.locale = locale
            self.managedPayments = managedPayments
            self.metadata = metadata
            self.mode = mode
            self.nameCollection = nameCollection
            self.optionalItems = optionalItems
            self.originContext = originContext
            self.paymentIntentData = paymentIntentData
            self.paymentMethodCollection = paymentMethodCollection
            self.paymentMethodConfiguration = paymentMethodConfiguration
            self.paymentMethodData = paymentMethodData
            self.paymentMethodOptions = paymentMethodOptions
            self.permissions = permissions
            self.phoneNumberCollection = phoneNumberCollection
            self.redirectOnCompletion = redirectOnCompletion
            self.returnUrl = returnUrl
            self.savedPaymentMethodOptions = savedPaymentMethodOptions
            self.setupIntentData = setupIntentData
            self.shippingAddressCollection = shippingAddressCollection
            self.shippingOptions = shippingOptions
            self.submitType = submitType
            self.subscriptionData = subscriptionData
            self.successUrl = successUrl
            self.taxIdCollection = taxIdCollection
            self.uiMode = uiMode
            self.walletOptions = walletOptions
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var collectedInformation: StripeContracts3.Checkout.Sessions.Request.Update.CollectedInformation?
        public var expand: [String]?
        public var lineItems: [StripeContracts3.Checkout.Sessions.Request.Update.LineItems]?
        public var metadata: Stripe.Change<[String: String]>?
        public var paymentIntentData: StripeContracts3.Checkout.Sessions.Request.Update.PaymentIntentData?
        public var shippingOptions: Stripe.Change<[StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions]>?

        public init(
            collectedInformation: StripeContracts3.Checkout.Sessions.Request.Update.CollectedInformation? = nil,
            expand: [String]? = nil,
            lineItems: [StripeContracts3.Checkout.Sessions.Request.Update.LineItems]? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            paymentIntentData: StripeContracts3.Checkout.Sessions.Request.Update.PaymentIntentData? = nil,
            shippingOptions: Stripe.Change<[StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions]>? = nil
        ) {
            self.collectedInformation = collectedInformation
            self.expand = expand
            self.lineItems = lineItems
            self.metadata = metadata
            self.paymentIntentData = paymentIntentData
            self.shippingOptions = shippingOptions
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request {
    public struct ExpireHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request {
    @Form(keys: .snake)
    public struct Expire: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.Checkout.Sessions {
    public enum Reply {}
}

extension StripeContracts3.Checkout.Sessions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.CheckoutSession]
        public var hasMore: Bool
        public let object: StripeContracts3.Checkout.Sessions.Reply.List.Object
        public var url: String

        public init(data: [Stripe.CheckoutSession], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.CheckoutSession], hasMore: Bool, object: StripeContracts3.Checkout.Sessions.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts3.Checkout.Sessions.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts3.Checkout.Sessions.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts3.Checkout.Sessions.Request.ListQuery.Created {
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

extension StripeContracts3.Checkout.Sessions.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts3.Checkout.Sessions.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts3.Checkout.Sessions.Request.ListQuery {
    @Form(keys: .snake)
    public struct CustomerDetails: Hashable, Sendable, Form.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case complete
        case expired
        case open
    }
}

extension StripeContracts3.Checkout.Sessions.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts3.Checkout.Sessions.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Checkout.Sessions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.AfterExpiration {
    @Form(keys: .snake)
    public struct Recovery: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var allowPromotionCodes: Bool?

        public init(enabled: Bool, allowPromotionCodes: Bool? = nil) {
            self.enabled = enabled
            self.allowPromotionCodes = allowPromotionCodes
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.AllowedPaymentMethodTypes {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.AutomaticTax.AddressCollectionPrecision {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.AutomaticTax.Liability.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.AutomaticTax.Liability {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.AutomaticTax {
    public enum AddressCollectionPrecision: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case minimal
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.AutomaticTax {
    @Form(keys: .snake)
    public struct Liability: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts3.Checkout.Sessions.Request.Create.AutomaticTax.Liability.TypeValue
        public var account: String?

        public init(type: StripeContracts3.Checkout.Sessions.Request.Create.AutomaticTax.Liability.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.BillingAddressCollection {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings.BorderStyle {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings.FontFamily {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings.Icon.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings.Icon {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case file
        case url
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings.Logo.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings.Logo {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case file
        case url
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings {
    public enum BorderStyle: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pill
        case rectangular
        case rounded
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings {
    public enum FontFamily: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case beVietnamPro = "be_vietnam_pro"
        case bitter
        case chakraPetch = "chakra_petch"
        case `default`
        case hahmlet
        case inconsolata
        case inter
        case lato
        case lora
        case mPlus1Code = "m_plus_1_code"
        case montserrat
        case notoSans = "noto_sans"
        case notoSansJp = "noto_sans_jp"
        case notoSerif = "noto_serif"
        case nunito
        case openSans = "open_sans"
        case pridi
        case ptSans = "pt_sans"
        case ptSerif = "pt_serif"
        case raleway
        case roboto
        case robotoSlab = "roboto_slab"
        case sourceSansPro = "source_sans_pro"
        case titilliumWeb = "titillium_web"
        case ubuntuMono = "ubuntu_mono"
        case zenMaruGothic = "zen_maru_gothic"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings {
    @Form(keys: .snake)
    public struct Icon: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings.Icon.TypeValue
        public var file: String?
        public var url: String?

        public init(type: StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings.Icon.TypeValue, file: String? = nil, url: String? = nil) {
            self.type = type
            self.file = file
            self.url = url
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings {
    @Form(keys: .snake)
    public struct Logo: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings.Logo.TypeValue
        public var file: String?
        public var url: String?

        public init(type: StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings.Logo.TypeValue, file: String? = nil, url: String? = nil) {
            self.type = type
            self.file = file
            self.url = url
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ConsentCollection.PaymentMethodReuseAgreement.Position {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ConsentCollection.PaymentMethodReuseAgreement {
    public enum Position: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case hidden
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ConsentCollection.Promotions {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ConsentCollection.TermsOfService {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ConsentCollection {
    @Form(keys: .snake)
    public struct PaymentMethodReuseAgreement: Hashable, Sendable, Form.Coded {
        public var position: StripeContracts3.Checkout.Sessions.Request.Create.ConsentCollection.PaymentMethodReuseAgreement.Position

        public init(position: StripeContracts3.Checkout.Sessions.Request.Create.ConsentCollection.PaymentMethodReuseAgreement.Position) {
            self.position = position
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ConsentCollection {
    public enum Promotions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case none
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ConsentCollection {
    public enum TermsOfService: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case required
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.CustomFields.Dropdown {
    @Form(keys: .snake)
    public struct Options: Hashable, Sendable, Form.Coded {
        public var label: String
        public var value: String

        public init(label: String, value: String) {
            self.label = label
            self.value = value
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.CustomFields.Label.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.CustomFields.Label {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case custom
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.CustomFields.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.CustomFields {
    @Form(keys: .snake)
    public struct Dropdown: Hashable, Sendable, Form.Coded {
        public var options: [StripeContracts3.Checkout.Sessions.Request.Create.CustomFields.Dropdown.Options]
        public var defaultValue: String?

        public init(options: [StripeContracts3.Checkout.Sessions.Request.Create.CustomFields.Dropdown.Options], defaultValue: String? = nil) {
            self.options = options
            self.defaultValue = defaultValue
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.CustomFields {
    @Form(keys: .snake)
    public struct Label: Hashable, Sendable, Form.Coded {
        public var custom: String
        public let type: StripeContracts3.Checkout.Sessions.Request.Create.CustomFields.Label.TypeValue

        public init(custom: String) {
            self.custom = custom
            self.type = .custom
        }

        private init(custom: String, type: StripeContracts3.Checkout.Sessions.Request.Create.CustomFields.Label.TypeValue) {
            self.custom = custom
            self.type = type
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.CustomFields {
    @Form(keys: .snake)
    public struct Numeric: Hashable, Sendable, Form.Coded {
        public var defaultValue: String?
        public var maximumLength: Int64?
        public var minimumLength: Int64?

        public init(defaultValue: String? = nil, maximumLength: Int64? = nil, minimumLength: Int64? = nil) {
            self.defaultValue = defaultValue
            self.maximumLength = maximumLength
            self.minimumLength = minimumLength
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.CustomFields {
    @Form(keys: .snake)
    public struct Text: Hashable, Sendable, Form.Coded {
        public var defaultValue: String?
        public var maximumLength: Int64?
        public var minimumLength: Int64?

        public init(defaultValue: String? = nil, maximumLength: Int64? = nil, minimumLength: Int64? = nil) {
            self.defaultValue = defaultValue
            self.maximumLength = maximumLength
            self.minimumLength = minimumLength
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.CustomFields {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dropdown
        case numeric
        case text
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.CustomText {
    @Form(keys: .snake)
    public struct AfterSubmit: Hashable, Sendable, Form.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.CustomText {
    @Form(keys: .snake)
    public struct ShippingAddress: Hashable, Sendable, Form.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.CustomText {
    @Form(keys: .snake)
    public struct Submit: Hashable, Sendable, Form.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.CustomText {
    @Form(keys: .snake)
    public struct TermsOfServiceAcceptance: Hashable, Sendable, Form.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.CustomerCreation {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.CustomerUpdate.Address {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.CustomerUpdate.Name {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.CustomerUpdate.Shipping {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.CustomerUpdate {
    public enum Address: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case never
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.CustomerUpdate {
    public enum Name: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case never
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.CustomerUpdate {
    public enum Shipping: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case never
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ExcludedPaymentMethodTypes {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation.InvoiceData.Issuer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation.InvoiceData.Issuer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation.InvoiceData.RenderingOptions.AmountTaxDisplay {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation.InvoiceData.RenderingOptions {
    public enum AmountTaxDisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case excludeTax = "exclude_tax"
        case includeInclusiveTax = "include_inclusive_tax"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation.InvoiceData {
    @Form(keys: .snake)
    public struct CustomFields: Hashable, Sendable, Form.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation.InvoiceData {
    @Form(keys: .snake)
    public struct Issuer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation.InvoiceData.Issuer.TypeValue
        public var account: String?

        public init(type: StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation.InvoiceData.Issuer.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation.InvoiceData {
    @Form(keys: .snake)
    public struct RenderingOptions: Hashable, Sendable, Form.Coded {
        public var amountTaxDisplay: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation.InvoiceData.RenderingOptions.AmountTaxDisplay>?
        public var template: String?

        public init(amountTaxDisplay: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation.InvoiceData.RenderingOptions.AmountTaxDisplay>? = nil, template: String? = nil) {
            self.amountTaxDisplay = amountTaxDisplay
            self.template = template
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation {
    @Form(keys: .snake)
    public struct InvoiceData: Hashable, Sendable, Form.Coded {
        public var accountTaxIds: Stripe.Change<[String]>?
        public var customFields: Stripe.Change<[StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation.InvoiceData.CustomFields]>?
        public var description: String?
        public var footer: String?
        public var issuer: StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation.InvoiceData.Issuer?
        public var metadata: [String: String]?
        public var renderingOptions: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation.InvoiceData.RenderingOptions>?

        public init(
            accountTaxIds: Stripe.Change<[String]>? = nil,
            customFields: Stripe.Change<[StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation.InvoiceData.CustomFields]>? = nil,
            description: String? = nil,
            footer: String? = nil,
            issuer: StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation.InvoiceData.Issuer? = nil,
            metadata: [String: String]? = nil,
            renderingOptions: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation.InvoiceData.RenderingOptions>? = nil
        ) {
            self.accountTaxIds = accountTaxIds
            self.customFields = customFields
            self.description = description
            self.footer = footer
            self.issuer = issuer
            self.metadata = metadata
            self.renderingOptions = renderingOptions
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.LineItems.PriceData.ProductData {
    @Form(keys: .snake)
    public struct TaxDetails: Hashable, Sendable, Form.Coded {
        public var performanceLocation: String?
        public var taxCode: Stripe.Change<String>?

        public init(performanceLocation: String? = nil, taxCode: Stripe.Change<String>? = nil) {
            self.performanceLocation = performanceLocation
            self.taxCode = taxCode
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.LineItems.PriceData.Recurring.Interval {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.LineItems.PriceData.Recurring {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.LineItems.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.LineItems.PriceData {
    @Form(keys: .snake)
    public struct ProductData: Hashable, Sendable, Form.Coded {
        public var name: String
        public var description: String?
        public var images: [String]?
        public var metadata: [String: String]?
        public var taxCode: String?
        public var taxDetails: StripeContracts3.Checkout.Sessions.Request.Create.LineItems.PriceData.ProductData.TaxDetails?
        public var unitLabel: String?

        public init(
            name: String,
            description: String? = nil,
            images: [String]? = nil,
            metadata: [String: String]? = nil,
            taxCode: String? = nil,
            taxDetails: StripeContracts3.Checkout.Sessions.Request.Create.LineItems.PriceData.ProductData.TaxDetails? = nil,
            unitLabel: String? = nil
        ) {
            self.name = name
            self.description = description
            self.images = images
            self.metadata = metadata
            self.taxCode = taxCode
            self.taxDetails = taxDetails
            self.unitLabel = unitLabel
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.LineItems.PriceData {
    @Form(keys: .snake)
    public struct Recurring: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts3.Checkout.Sessions.Request.Create.LineItems.PriceData.Recurring.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts3.Checkout.Sessions.Request.Create.LineItems.PriceData.Recurring.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.LineItems.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.LineItems {
    @Form(keys: .snake)
    public struct AdjustableQuantity: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var maximum: Int64?
        public var minimum: Int64?

        public init(enabled: Bool, maximum: Int64? = nil, minimum: Int64? = nil) {
            self.enabled = enabled
            self.maximum = maximum
            self.minimum = minimum
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.LineItems {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String?
        public var productData: StripeContracts3.Checkout.Sessions.Request.Create.LineItems.PriceData.ProductData?
        public var recurring: StripeContracts3.Checkout.Sessions.Request.Create.LineItems.PriceData.Recurring?
        public var taxBehavior: StripeContracts3.Checkout.Sessions.Request.Create.LineItems.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String? = nil,
            productData: StripeContracts3.Checkout.Sessions.Request.Create.LineItems.PriceData.ProductData? = nil,
            recurring: StripeContracts3.Checkout.Sessions.Request.Create.LineItems.PriceData.Recurring? = nil,
            taxBehavior: StripeContracts3.Checkout.Sessions.Request.Create.LineItems.PriceData.TaxBehavior? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.currency = currency
            self.product = product
            self.productData = productData
            self.recurring = recurring
            self.taxBehavior = taxBehavior
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.Locale {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.Mode {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.NameCollection {
    @Form(keys: .snake)
    public struct Business: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var optional: Bool?

        public init(enabled: Bool, optional: Bool? = nil) {
            self.enabled = enabled
            self.optional = optional
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.NameCollection {
    @Form(keys: .snake)
    public struct Individual: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var optional: Bool?

        public init(enabled: Bool, optional: Bool? = nil) {
            self.enabled = enabled
            self.optional = optional
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.OptionalItems {
    @Form(keys: .snake)
    public struct AdjustableQuantity: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var maximum: Int64?
        public var minimum: Int64?

        public init(enabled: Bool, maximum: Int64? = nil, minimum: Int64? = nil) {
            self.enabled = enabled
            self.maximum = maximum
            self.minimum = minimum
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.OriginContext {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentIntentData.CaptureMethod {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentIntentData.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentIntentData.Shipping {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var line1: String
        public var city: String?
        public var country: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(line1: String, city: String? = nil, country: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.line1 = line1
            self.city = city
            self.country = country
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentIntentData {
    public enum CaptureMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case automaticAsync = "automatic_async"
        case manual
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentIntentData {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentIntentData {
    @Form(keys: .snake)
    public struct Shipping: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts3.Checkout.Sessions.Request.Create.PaymentIntentData.Shipping.Address
        public var name: String
        public var carrier: String?
        public var phone: String?
        public var trackingNumber: String?

        public init(
            address: StripeContracts3.Checkout.Sessions.Request.Create.PaymentIntentData.Shipping.Address,
            name: String,
            carrier: String? = nil,
            phone: String? = nil,
            trackingNumber: String? = nil
        ) {
            self.address = address
            self.name = name
            self.carrier = carrier
            self.phone = phone
            self.trackingNumber = trackingNumber
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentIntentData {
    @Form(keys: .snake)
    public struct TransferData: Hashable, Sendable, Form.Coded {
        public var destination: String
        public var amount: Int64?

        public init(destination: String, amount: Int64? = nil) {
            self.destination = destination
            self.amount = amount
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodCollection {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodData.AllowRedisplay {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodData {
    public enum AllowRedisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case limited
        case unspecified
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.Currency {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.DefaultFor {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum DefaultFor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoice
        case subscription
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum PaymentSchedule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case combined
        case interval
        case sporadic
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum TransactionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case business
        case personal
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit {
    public enum Currency: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cad
        case usd
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var customMandateUrl: Stripe.Change<String>?
        public var defaultFor: [StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.DefaultFor]?
        public var intervalDescription: String?
        public var paymentSchedule: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule?
        public var transactionType: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType?

        public init(
            customMandateUrl: Stripe.Change<String>? = nil,
            defaultFor: [StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.DefaultFor]? = nil,
            intervalDescription: String? = nil,
            paymentSchedule: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule? = nil,
            transactionType: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType? = nil
        ) {
            self.customMandateUrl = customMandateUrl
            self.defaultFor = defaultFor
            self.intervalDescription = intervalDescription
            self.paymentSchedule = paymentSchedule
            self.transactionType = transactionType
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AmazonPay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AmazonPay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.BacsDebit.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.BacsDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var referencePrefix: Stripe.Change<String>?

        public init(referencePrefix: Stripe.Change<String>? = nil) {
            self.referencePrefix = referencePrefix
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.BacsDebit {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Bancontact.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Bancontact {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Blik.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Blik {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var expiresAt: Int64?

        public init(expiresAt: Int64? = nil) {
            self.expiresAt = expiresAt
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Blik {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Boleto.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Boleto {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.RequestExtendedAuthorization {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.RequestIncrementalAuthorization {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.RequestMulticapture {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.RequestOvercapture {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.RequestThreeDSecure {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.Restrictions.BrandsBlocked {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.Restrictions.FundingTypesBlocked {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.Restrictions {
    public enum BrandsBlocked: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case americanExpress = "american_express"
        case discoverGlobalNetwork = "discover_global_network"
        case mastercard
        case visa
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.Restrictions {
    public enum FundingTypesBlocked: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case credit
        case debit
        case prepaid
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct Installments: Hashable, Sendable, Form.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card {
    public enum RequestExtendedAuthorization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ifAvailable = "if_available"
        case never
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card {
    public enum RequestIncrementalAuthorization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ifAvailable = "if_available"
        case never
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card {
    public enum RequestMulticapture: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ifAvailable = "if_available"
        case never
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card {
    public enum RequestOvercapture: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ifAvailable = "if_available"
        case never
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card {
    public enum RequestThreeDSecure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case automatic
        case challenge
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct Restrictions: Hashable, Sendable, Form.Coded {
        public var brandsBlocked: [StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.Restrictions.BrandsBlocked]?
        public var fundingTypesBlocked: [StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.Restrictions.FundingTypesBlocked]?

        public init(
            brandsBlocked: [StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.Restrictions.BrandsBlocked]? = nil,
            fundingTypesBlocked: [StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.Restrictions.FundingTypesBlocked]? = nil
        ) {
            self.brandsBlocked = brandsBlocked
            self.fundingTypesBlocked = fundingTypesBlocked
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Cashapp.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Cashapp {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer.RequestedAddressTypes {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer {
    @Form(keys: .snake)
    public struct EuBankTransfer: Hashable, Sendable, Form.Coded {
        public var country: String

        public init(country: String) {
            self.country = country
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer {
    public enum RequestedAddressTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case aba
        case iban
        case sepa
        case sortCode = "sort_code"
        case spei
        case swift
        case zengin
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case euBankTransfer = "eu_bank_transfer"
        case gbBankTransfer = "gb_bank_transfer"
        case jpBankTransfer = "jp_bank_transfer"
        case mxBankTransfer = "mx_bank_transfer"
        case usBankTransfer = "us_bank_transfer"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.CustomerBalance {
    @Form(keys: .snake)
    public struct BankTransfer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer.TypeValue
        public var euBankTransfer: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer.EuBankTransfer?
        public var requestedAddressTypes: [StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer.RequestedAddressTypes]?

        public init(
            type: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer.TypeValue,
            euBankTransfer: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer.EuBankTransfer? = nil,
            requestedAddressTypes: [StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer.RequestedAddressTypes]? = nil
        ) {
            self.type = type
            self.euBankTransfer = euBankTransfer
            self.requestedAddressTypes = requestedAddressTypes
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.DemoPay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.DemoPay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.KakaoPay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.KakaoPay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Klarna.Subscriptions.Interval {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Klarna.Subscriptions {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Klarna.Subscriptions {
    @Form(keys: .snake)
    public struct NextBilling: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var date: String

        public init(amount: Int64, date: String) {
            self.amount = amount
            self.date = date
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Klarna {
    @Form(keys: .snake)
    public struct Subscriptions: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Klarna.Subscriptions.Interval
        public var nextBilling: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Klarna.Subscriptions.NextBilling
        public var reference: String
        public var intervalCount: Int64?
        public var name: String?

        public init(
            interval: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Klarna.Subscriptions.Interval,
            nextBilling: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Klarna.Subscriptions.NextBilling,
            reference: String,
            intervalCount: Int64? = nil,
            name: String? = nil
        ) {
            self.interval = interval
            self.nextBilling = nextBilling
            self.reference = reference
            self.intervalCount = intervalCount
            self.name = name
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.KrCard.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.KrCard {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Link.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Link {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.NaverPay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.NaverPay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Paypal.PreferredLocale {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Paypal.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Paypal {
    public enum PreferredLocale: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case csCz = "cs-CZ"
        case daDk = "da-DK"
        case deAt = "de-AT"
        case deDe = "de-DE"
        case deLu = "de-LU"
        case elGr = "el-GR"
        case enGb = "en-GB"
        case enUs = "en-US"
        case esEs = "es-ES"
        case fiFi = "fi-FI"
        case frBe = "fr-BE"
        case frFr = "fr-FR"
        case frLu = "fr-LU"
        case huHu = "hu-HU"
        case itIt = "it-IT"
        case nlBe = "nl-BE"
        case nlNl = "nl-NL"
        case plPl = "pl-PL"
        case ptPt = "pt-PT"
        case skSk = "sk-SK"
        case svSe = "sv-SE"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Paypal {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto.MandateOptions.Purpose {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto.MandateOptions {
    public enum PaymentSchedule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adhoc
        case annual
        case daily
        case fortnightly
        case monthly
        case quarterly
        case semiAnnual = "semi_annual"
        case weekly
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto.MandateOptions {
    public enum Purpose: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dependantSupport = "dependant_support"
        case government
        case loan
        case mortgage
        case other
        case pension
        case personal
        case retail
        case salary
        case tax
        case utility
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Stripe.Change<Int64>?
        public var amountType: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto.MandateOptions.AmountType>?
        public var endDate: Stripe.Change<String>?
        public var paymentSchedule: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule>?
        public var paymentsPerPeriod: Stripe.Change<Int64>?
        public var purpose: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto.MandateOptions.Purpose>?
        public var startDate: Stripe.Change<String>?

        public init(
            amount: Stripe.Change<Int64>? = nil,
            amountType: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto.MandateOptions.AmountType>? = nil,
            endDate: Stripe.Change<String>? = nil,
            paymentSchedule: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule>? = nil,
            paymentsPerPeriod: Stripe.Change<Int64>? = nil,
            purpose: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto.MandateOptions.Purpose>? = nil,
            startDate: Stripe.Change<String>? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.endDate = endDate
            self.paymentSchedule = paymentSchedule
            self.paymentsPerPeriod = paymentsPerPeriod
            self.purpose = purpose
            self.startDate = startDate
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix.AmountIncludesIof {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix.MandateOptions {
    public enum AmountIncludesIof: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case never
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix.MandateOptions {
    public enum PaymentSchedule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case halfyearly
        case monthly
        case quarterly
        case weekly
        case yearly
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix {
    public enum AmountIncludesIof: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case never
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountIncludesIof: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof?
        public var amountType: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix.MandateOptions.AmountType?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var endDate: String?
        public var paymentSchedule: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule?
        public var reference: String?
        public var startDate: String?

        public init(
            amount: Int64? = nil,
            amountIncludesIof: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof? = nil,
            amountType: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix.MandateOptions.AmountType? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            endDate: String? = nil,
            paymentSchedule: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule? = nil,
            reference: String? = nil,
            startDate: String? = nil
        ) {
            self.amount = amount
            self.amountIncludesIof = amountIncludesIof
            self.amountType = amountType
            self.currency = currency
            self.endDate = endDate
            self.paymentSchedule = paymentSchedule
            self.reference = reference
            self.startDate = startDate
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.RevolutPay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.RevolutPay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.SepaDebit.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.SepaDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var referencePrefix: Stripe.Change<String>?

        public init(referencePrefix: Stripe.Change<String>? = nil) {
            self.referencePrefix = referencePrefix
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.SepaDebit {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Twint.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Twint {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Upi.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Upi.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Upi.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Upi {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Upi.MandateOptions.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(
            amount: Int64? = nil,
            amountType: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Upi.MandateOptions.AmountType? = nil,
            description: String? = nil,
            endDate: Int64? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.description = description
            self.endDate = endDate
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Upi {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Permissions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case paymentMethod = "payment_method"
        case transactions
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Prefetch: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case transactions
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct FinancialConnections: Hashable, Sendable, Form.Coded {
        public var permissions: [StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]?
        public var prefetch: [StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]?

        public init(
            permissions: [StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]? = nil,
            prefetch: [StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]? = nil
        ) {
            self.permissions = permissions
            self.prefetch = prefetch
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.WechatPay.Client {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.WechatPay {
    public enum Client: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case android
        case ios
        case web
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AcssDebit: Hashable, Sendable, Form.Coded {
        public var currency: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.Currency?
        public var mandateOptions: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions?
        public var setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.SetupFutureUsage?
        public var targetDate: String?
        public var verificationMethod: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.VerificationMethod?

        public init(
            currency: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.Currency? = nil,
            mandateOptions: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions? = nil,
            setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.SetupFutureUsage? = nil,
            targetDate: String? = nil,
            verificationMethod: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit.VerificationMethod? = nil
        ) {
            self.currency = currency
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Affirm: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AfterpayClearpay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Alipay: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Alma: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?

        public init(captureMethod: String? = nil) {
            self.captureMethod = captureMethod
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AmazonPay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AmazonPay.SetupFutureUsage?

        public init(captureMethod: String? = nil, setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AmazonPay.SetupFutureUsage? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AuBecsDebit: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?
        public var targetDate: String?

        public init(setupFutureUsage: String? = nil, targetDate: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct BacsDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.BacsDebit.MandateOptions?
        public var setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.BacsDebit.SetupFutureUsage?
        public var targetDate: String?

        public init(
            mandateOptions: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.BacsDebit.MandateOptions? = nil,
            setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.BacsDebit.SetupFutureUsage? = nil,
            targetDate: String? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Bancontact: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Bancontact.SetupFutureUsage?

        public init(setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Bancontact.SetupFutureUsage? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Billie: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?

        public init(captureMethod: String? = nil) {
            self.captureMethod = captureMethod
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Blik: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Blik.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Blik.SetupFutureUsage>?

        public init(
            mandateOptions: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Blik.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Blik.SetupFutureUsage>? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Boleto: Hashable, Sendable, Form.Coded {
        public var expiresAfterDays: Int64?
        public var setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Boleto.SetupFutureUsage?

        public init(expiresAfterDays: Int64? = nil, setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Boleto.SetupFutureUsage? = nil) {
            self.expiresAfterDays = expiresAfterDays
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var installments: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.Installments?
        public var requestExtendedAuthorization: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.RequestExtendedAuthorization?
        public var requestIncrementalAuthorization: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.RequestIncrementalAuthorization?
        public var requestMulticapture: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.RequestMulticapture?
        public var requestOvercapture: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.RequestOvercapture?
        public var requestThreeDSecure: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.RequestThreeDSecure?
        public var restrictions: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.Restrictions?
        public var setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.SetupFutureUsage?
        public var statementDescriptorSuffixKana: String?
        public var statementDescriptorSuffixKanji: String?

        public init(
            captureMethod: String? = nil,
            installments: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.Installments? = nil,
            requestExtendedAuthorization: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.RequestExtendedAuthorization? = nil,
            requestIncrementalAuthorization: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.RequestIncrementalAuthorization? = nil,
            requestMulticapture: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.RequestMulticapture? = nil,
            requestOvercapture: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.RequestOvercapture? = nil,
            requestThreeDSecure: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.RequestThreeDSecure? = nil,
            restrictions: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.Restrictions? = nil,
            setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card.SetupFutureUsage? = nil,
            statementDescriptorSuffixKana: String? = nil,
            statementDescriptorSuffixKanji: String? = nil
        ) {
            self.captureMethod = captureMethod
            self.installments = installments
            self.requestExtendedAuthorization = requestExtendedAuthorization
            self.requestIncrementalAuthorization = requestIncrementalAuthorization
            self.requestMulticapture = requestMulticapture
            self.requestOvercapture = requestOvercapture
            self.requestThreeDSecure = requestThreeDSecure
            self.restrictions = restrictions
            self.setupFutureUsage = setupFutureUsage
            self.statementDescriptorSuffixKana = statementDescriptorSuffixKana
            self.statementDescriptorSuffixKanji = statementDescriptorSuffixKanji
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Cashapp: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Cashapp.SetupFutureUsage?

        public init(captureMethod: String? = nil, setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Cashapp.SetupFutureUsage? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Crypto: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct CustomerBalance: Hashable, Sendable, Form.Coded {
        public var bankTransfer: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer?
        public var fundingType: String?
        public var setupFutureUsage: String?

        public init(
            bankTransfer: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer? = nil,
            fundingType: String? = nil,
            setupFutureUsage: String? = nil
        ) {
            self.bankTransfer = bankTransfer
            self.fundingType = fundingType
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct DemoPay: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.DemoPay.SetupFutureUsage?

        public init(setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.DemoPay.SetupFutureUsage? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Eps: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Fpx: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Giropay: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Grabpay: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Ideal: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct KakaoPay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.KakaoPay.SetupFutureUsage?

        public init(captureMethod: String? = nil, setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.KakaoPay.SetupFutureUsage? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?
        public var subscriptions: Stripe.Change<[StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Klarna.Subscriptions]>?

        public init(
            captureMethod: String? = nil,
            setupFutureUsage: String? = nil,
            subscriptions: Stripe.Change<[StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Klarna.Subscriptions]>? = nil
        ) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
            self.subscriptions = subscriptions
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Konbini: Hashable, Sendable, Form.Coded {
        public var expiresAfterDays: Int64?
        public var setupFutureUsage: String?

        public init(expiresAfterDays: Int64? = nil, setupFutureUsage: String? = nil) {
            self.expiresAfterDays = expiresAfterDays
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct KrCard: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.KrCard.SetupFutureUsage?

        public init(captureMethod: String? = nil, setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.KrCard.SetupFutureUsage? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Link: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Link.SetupFutureUsage?

        public init(captureMethod: String? = nil, setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Link.SetupFutureUsage? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Mobilepay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Multibanco: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct NaverPay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.NaverPay.SetupFutureUsage?

        public init(captureMethod: String? = nil, setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.NaverPay.SetupFutureUsage? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Oxxo: Hashable, Sendable, Form.Coded {
        public var expiresAfterDays: Int64?
        public var setupFutureUsage: String?

        public init(expiresAfterDays: Int64? = nil, setupFutureUsage: String? = nil) {
            self.expiresAfterDays = expiresAfterDays
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct P24: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?
        public var tosShownAndAccepted: Bool?

        public init(setupFutureUsage: String? = nil, tosShownAndAccepted: Bool? = nil) {
            self.setupFutureUsage = setupFutureUsage
            self.tosShownAndAccepted = tosShownAndAccepted
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Payco: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Paynow: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Paypal: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var preferredLocale: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Paypal.PreferredLocale?
        public var reference: String?
        public var riskCorrelationId: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Paypal.SetupFutureUsage>?

        public init(
            captureMethod: String? = nil,
            preferredLocale: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Paypal.PreferredLocale? = nil,
            reference: String? = nil,
            riskCorrelationId: String? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Paypal.SetupFutureUsage>? = nil
        ) {
            self.captureMethod = captureMethod
            self.preferredLocale = preferredLocale
            self.reference = reference
            self.riskCorrelationId = riskCorrelationId
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Payto: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto.MandateOptions?
        public var setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto.SetupFutureUsage?

        public init(
            mandateOptions: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto.MandateOptions? = nil,
            setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto.SetupFutureUsage? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Pix: Hashable, Sendable, Form.Coded {
        public var amountIncludesIof: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix.AmountIncludesIof?
        public var expiresAfterSeconds: Int64?
        public var mandateOptions: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix.MandateOptions?
        public var setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix.SetupFutureUsage?

        public init(
            amountIncludesIof: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix.AmountIncludesIof? = nil,
            expiresAfterSeconds: Int64? = nil,
            mandateOptions: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix.MandateOptions? = nil,
            setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix.SetupFutureUsage? = nil
        ) {
            self.amountIncludesIof = amountIncludesIof
            self.expiresAfterSeconds = expiresAfterSeconds
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct RevolutPay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.RevolutPay.SetupFutureUsage?

        public init(captureMethod: String? = nil, setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.RevolutPay.SetupFutureUsage? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct SamsungPay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Satispay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?

        public init(captureMethod: String? = nil) {
            self.captureMethod = captureMethod
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Scalapay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?

        public init(captureMethod: String? = nil) {
            self.captureMethod = captureMethod
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct SepaDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.SepaDebit.MandateOptions?
        public var setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.SepaDebit.SetupFutureUsage?
        public var targetDate: String?

        public init(
            mandateOptions: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.SepaDebit.MandateOptions? = nil,
            setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.SepaDebit.SetupFutureUsage? = nil,
            targetDate: String? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Sequra: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?

        public init(captureMethod: String? = nil) {
            self.captureMethod = captureMethod
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Sofort: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Sunbit: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Swish: Hashable, Sendable, Form.Coded {
        public var reference: String?

        public init(reference: String? = nil) {
            self.reference = reference
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Twint: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Twint.SetupFutureUsage?

        public init(setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Twint.SetupFutureUsage? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Upi.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Upi.SetupFutureUsage>?

        public init(
            mandateOptions: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Upi.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Upi.SetupFutureUsage>? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var financialConnections: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections?
        public var setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount.SetupFutureUsage?
        public var targetDate: String?
        public var verificationMethod: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount.VerificationMethod?

        public init(
            financialConnections: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections? = nil,
            setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount.SetupFutureUsage? = nil,
            targetDate: String? = nil,
            verificationMethod: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount.VerificationMethod? = nil
        ) {
            self.financialConnections = financialConnections
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct WechatPay: Hashable, Sendable, Form.Coded {
        public var client: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.WechatPay.Client
        public var appId: String?
        public var setupFutureUsage: String?

        public init(client: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.WechatPay.Client, appId: String? = nil, setupFutureUsage: String? = nil) {
            self.client = client
            self.appId = appId
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.Permissions.UpdateShippingDetails {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.Permissions {
    public enum UpdateShippingDetails: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case clientOnly = "client_only"
        case serverOnly = "server_only"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.RedirectOnCompletion {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SavedPaymentMethodOptions.AllowRedisplayFilters {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SavedPaymentMethodOptions.PaymentMethodRemove {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SavedPaymentMethodOptions.PaymentMethodSave {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SavedPaymentMethodOptions {
    public enum AllowRedisplayFilters: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case limited
        case unspecified
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SavedPaymentMethodOptions {
    public enum PaymentMethodRemove: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disabled
        case enabled
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SavedPaymentMethodOptions {
    public enum PaymentMethodSave: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disabled
        case enabled
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ShippingAddressCollection.AllowedCountries {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ShippingAddressCollection {
    public enum AllowedCountries: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ac = "AC"
        case ad = "AD"
        case ae = "AE"
        case af = "AF"
        case ag = "AG"
        case ai = "AI"
        case al = "AL"
        case am = "AM"
        case ao = "AO"
        case aq = "AQ"
        case ar = "AR"
        case at = "AT"
        case au = "AU"
        case aw = "AW"
        case ax = "AX"
        case az = "AZ"
        case ba = "BA"
        case bb = "BB"
        case bd = "BD"
        case be = "BE"
        case bf = "BF"
        case bg = "BG"
        case bh = "BH"
        case bi = "BI"
        case bj = "BJ"
        case bl = "BL"
        case bm = "BM"
        case bn = "BN"
        case bo = "BO"
        case bq = "BQ"
        case br = "BR"
        case bs = "BS"
        case bt = "BT"
        case bv = "BV"
        case bw = "BW"
        case by = "BY"
        case bz = "BZ"
        case ca = "CA"
        case cd = "CD"
        case cf = "CF"
        case cg = "CG"
        case ch = "CH"
        case ci = "CI"
        case ck = "CK"
        case cl = "CL"
        case cm = "CM"
        case cn = "CN"
        case co = "CO"
        case cr = "CR"
        case cv = "CV"
        case cw = "CW"
        case cy = "CY"
        case cz = "CZ"
        case de = "DE"
        case dj = "DJ"
        case dk = "DK"
        case dm = "DM"
        case `do` = "DO"
        case dz = "DZ"
        case ec = "EC"
        case ee = "EE"
        case eg = "EG"
        case eh = "EH"
        case er = "ER"
        case es = "ES"
        case et = "ET"
        case fi = "FI"
        case fj = "FJ"
        case fk = "FK"
        case fo = "FO"
        case fr = "FR"
        case ga = "GA"
        case gb = "GB"
        case gd = "GD"
        case ge = "GE"
        case gf = "GF"
        case gg = "GG"
        case gh = "GH"
        case gi = "GI"
        case gl = "GL"
        case gm = "GM"
        case gn = "GN"
        case gp = "GP"
        case gq = "GQ"
        case gr = "GR"
        case gs = "GS"
        case gt = "GT"
        case gu = "GU"
        case gw = "GW"
        case gy = "GY"
        case hk = "HK"
        case hn = "HN"
        case hr = "HR"
        case ht = "HT"
        case hu = "HU"
        case id = "ID"
        case ie = "IE"
        case il = "IL"
        case im = "IM"
        case `in` = "IN"
        case io = "IO"
        case iq = "IQ"
        case `is` = "IS"
        case it = "IT"
        case je = "JE"
        case jm = "JM"
        case jo = "JO"
        case jp = "JP"
        case ke = "KE"
        case kg = "KG"
        case kh = "KH"
        case ki = "KI"
        case km = "KM"
        case kn = "KN"
        case kr = "KR"
        case kw = "KW"
        case ky = "KY"
        case kz = "KZ"
        case la = "LA"
        case lb = "LB"
        case lc = "LC"
        case li = "LI"
        case lk = "LK"
        case lr = "LR"
        case ls = "LS"
        case lt = "LT"
        case lu = "LU"
        case lv = "LV"
        case ly = "LY"
        case ma = "MA"
        case mc = "MC"
        case md = "MD"
        case me = "ME"
        case mf = "MF"
        case mg = "MG"
        case mk = "MK"
        case ml = "ML"
        case mm = "MM"
        case mn = "MN"
        case mo = "MO"
        case mq = "MQ"
        case mr = "MR"
        case ms = "MS"
        case mt = "MT"
        case mu = "MU"
        case mv = "MV"
        case mw = "MW"
        case mx = "MX"
        case my = "MY"
        case mz = "MZ"
        case na = "NA"
        case nc = "NC"
        case ne = "NE"
        case ng = "NG"
        case ni = "NI"
        case nl = "NL"
        case no = "NO"
        case np = "NP"
        case nr = "NR"
        case nu = "NU"
        case nz = "NZ"
        case om = "OM"
        case pa = "PA"
        case pe = "PE"
        case pf = "PF"
        case pg = "PG"
        case ph = "PH"
        case pk = "PK"
        case pl = "PL"
        case pm = "PM"
        case pn = "PN"
        case pr = "PR"
        case ps = "PS"
        case pt = "PT"
        case py = "PY"
        case qa = "QA"
        case re = "RE"
        case ro = "RO"
        case rs = "RS"
        case ru = "RU"
        case rw = "RW"
        case sa = "SA"
        case sb = "SB"
        case sc = "SC"
        case sd = "SD"
        case se = "SE"
        case sg = "SG"
        case sh = "SH"
        case si = "SI"
        case sj = "SJ"
        case sk = "SK"
        case sl = "SL"
        case sm = "SM"
        case sn = "SN"
        case so = "SO"
        case sr = "SR"
        case ss = "SS"
        case st = "ST"
        case sv = "SV"
        case sx = "SX"
        case sz = "SZ"
        case ta = "TA"
        case tc = "TC"
        case td = "TD"
        case tf = "TF"
        case tg = "TG"
        case th = "TH"
        case tj = "TJ"
        case tk = "TK"
        case tl = "TL"
        case tm = "TM"
        case tn = "TN"
        case to = "TO"
        case tr = "TR"
        case tt = "TT"
        case tv = "TV"
        case tw = "TW"
        case tz = "TZ"
        case ua = "UA"
        case ug = "UG"
        case us = "US"
        case uy = "UY"
        case uz = "UZ"
        case va = "VA"
        case vc = "VC"
        case ve = "VE"
        case vg = "VG"
        case vn = "VN"
        case vu = "VU"
        case wf = "WF"
        case ws = "WS"
        case xk = "XK"
        case ye = "YE"
        case yt = "YT"
        case za = "ZA"
        case zm = "ZM"
        case zw = "ZW"
        case zz = "ZZ"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.DeliveryEstimate.Maximum.Unit {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.DeliveryEstimate.Maximum {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case businessDay = "business_day"
        case day
        case hour
        case month
        case week
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.DeliveryEstimate.Minimum.Unit {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.DeliveryEstimate.Minimum {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case businessDay = "business_day"
        case day
        case hour
        case month
        case week
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.DeliveryEstimate {
    @Form(keys: .snake)
    public struct Maximum: Hashable, Sendable, Form.Coded {
        public var unit: StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.DeliveryEstimate.Maximum.Unit
        public var value: Int64

        public init(unit: StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.DeliveryEstimate.Maximum.Unit, value: Int64) {
            self.unit = unit
            self.value = value
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.DeliveryEstimate {
    @Form(keys: .snake)
    public struct Minimum: Hashable, Sendable, Form.Coded {
        public var unit: StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.DeliveryEstimate.Minimum.Unit
        public var value: Int64

        public init(unit: StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.DeliveryEstimate.Minimum.Unit, value: Int64) {
            self.unit = unit
            self.value = value
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.FixedAmount.CurrencyOptions.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.FixedAmount.CurrencyOptions {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.FixedAmount {
    @Form(keys: .snake)
    public struct CurrencyOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var taxBehavior: StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.FixedAmount.CurrencyOptions.TaxBehavior?

        public init(amount: Int64, taxBehavior: StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.FixedAmount.CurrencyOptions.TaxBehavior? = nil) {
            self.amount = amount
            self.taxBehavior = taxBehavior
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData {
    @Form(keys: .snake)
    public struct DeliveryEstimate: Hashable, Sendable, Form.Coded {
        public var maximum: StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.DeliveryEstimate.Maximum?
        public var minimum: StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.DeliveryEstimate.Minimum?

        public init(
            maximum: StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.DeliveryEstimate.Maximum? = nil,
            minimum: StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.DeliveryEstimate.Minimum? = nil
        ) {
            self.maximum = maximum
            self.minimum = minimum
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData {
    @Form(keys: .snake)
    public struct FixedAmount: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var currencyOptions: [String: StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.FixedAmount.CurrencyOptions]?

        public init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            currencyOptions: [String: StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.FixedAmount.CurrencyOptions]? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.currencyOptions = currencyOptions
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions {
    @Form(keys: .snake)
    public struct ShippingRateData: Hashable, Sendable, Form.Coded {
        public var displayName: String
        public var deliveryEstimate: StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.DeliveryEstimate?
        public var fixedAmount: StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.FixedAmount?
        public var metadata: [String: String]?
        public var taxBehavior: StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.TaxBehavior?
        public var taxCode: String?
        public var type: String?

        public init(
            displayName: String,
            deliveryEstimate: StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.DeliveryEstimate? = nil,
            fixedAmount: StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.FixedAmount? = nil,
            metadata: [String: String]? = nil,
            taxBehavior: StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData.TaxBehavior? = nil,
            taxCode: String? = nil,
            type: String? = nil
        ) {
            self.displayName = displayName
            self.deliveryEstimate = deliveryEstimate
            self.fixedAmount = fixedAmount
            self.metadata = metadata
            self.taxBehavior = taxBehavior
            self.taxCode = taxCode
            self.type = type
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubmitType {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.BillingMode.Flexible.ProrationDiscounts {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.BillingMode.Flexible {
    public enum ProrationDiscounts: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case included
        case itemized
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.BillingMode.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.BillingMode {
    @Form(keys: .snake)
    public struct Flexible: Hashable, Sendable, Form.Coded {
        public var prorationDiscounts: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.BillingMode.Flexible.ProrationDiscounts?

        public init(prorationDiscounts: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.BillingMode.Flexible.ProrationDiscounts? = nil) {
            self.prorationDiscounts = prorationDiscounts
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.BillingMode {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case classic
        case flexible
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.InvoiceSettings.Issuer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.InvoiceSettings.Issuer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.InvoiceSettings {
    @Form(keys: .snake)
    public struct CustomFields: Hashable, Sendable, Form.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.InvoiceSettings {
    @Form(keys: .snake)
    public struct Issuer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.InvoiceSettings.Issuer.TypeValue
        public var account: String?

        public init(type: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.InvoiceSettings.Issuer.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.PendingInvoiceItemInterval.Interval {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.PendingInvoiceItemInterval {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.ProrationBehavior {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.TrialSettings.EndBehavior.MissingPaymentMethod {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.TrialSettings.EndBehavior {
    public enum MissingPaymentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cancel
        case createInvoice = "create_invoice"
        case pause
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.TrialSettings {
    @Form(keys: .snake)
    public struct EndBehavior: Hashable, Sendable, Form.Coded {
        public var missingPaymentMethod: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.TrialSettings.EndBehavior.MissingPaymentMethod

        public init(missingPaymentMethod: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.TrialSettings.EndBehavior.MissingPaymentMethod) {
            self.missingPaymentMethod = missingPaymentMethod
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData {
    @Form(keys: .snake)
    public struct BillingCycleAnchorConfig: Hashable, Sendable, Form.Coded {
        public var dayOfMonth: Int64
        public var hour: Int64?
        public var minute: Int64?
        public var month: Int64?
        public var second: Int64?

        public init(dayOfMonth: Int64, hour: Int64? = nil, minute: Int64? = nil, month: Int64? = nil, second: Int64? = nil) {
            self.dayOfMonth = dayOfMonth
            self.hour = hour
            self.minute = minute
            self.month = month
            self.second = second
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData {
    @Form(keys: .snake)
    public struct BillingMode: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.BillingMode.TypeValue
        public var flexible: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.BillingMode.Flexible?

        public init(
            type: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.BillingMode.TypeValue,
            flexible: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.BillingMode.Flexible? = nil
        ) {
            self.type = type
            self.flexible = flexible
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData {
    @Form(keys: .snake)
    public struct InvoiceSettings: Hashable, Sendable, Form.Coded {
        public var accountTaxIds: Stripe.Change<[String]>?
        public var customFields: Stripe.Change<[StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.InvoiceSettings.CustomFields]>?
        public var description: String?
        public var footer: String?
        public var issuer: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.InvoiceSettings.Issuer?

        public init(
            accountTaxIds: Stripe.Change<[String]>? = nil,
            customFields: Stripe.Change<[StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.InvoiceSettings.CustomFields]>? = nil,
            description: String? = nil,
            footer: String? = nil,
            issuer: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.InvoiceSettings.Issuer? = nil
        ) {
            self.accountTaxIds = accountTaxIds
            self.customFields = customFields
            self.description = description
            self.footer = footer
            self.issuer = issuer
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData {
    @Form(keys: .snake)
    public struct PendingInvoiceItemInterval: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.PendingInvoiceItemInterval.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.PendingInvoiceItemInterval.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData {
    public enum ProrationBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createProrations = "create_prorations"
        case none
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData {
    @Form(keys: .snake)
    public struct TransferData: Hashable, Sendable, Form.Coded {
        public var destination: String
        public var amountPercent: Double?

        public init(destination: String, amountPercent: Double? = nil) {
            self.destination = destination
            self.amountPercent = amountPercent
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData {
    @Form(keys: .snake)
    public struct TrialSettings: Hashable, Sendable, Form.Coded {
        public var endBehavior: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.TrialSettings.EndBehavior

        public init(endBehavior: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.TrialSettings.EndBehavior) {
            self.endBehavior = endBehavior
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.TaxIdCollection.Required {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.TaxIdCollection {
    public enum Required: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ifSupported = "if_supported"
        case never
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.UiMode {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.WalletOptions.Link.Display {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.WalletOptions.Link {
    public enum Display: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case never
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create.WalletOptions {
    @Form(keys: .snake)
    public struct Link: Hashable, Sendable, Form.Coded {
        public var display: StripeContracts3.Checkout.Sessions.Request.Create.WalletOptions.Link.Display?

        public init(display: StripeContracts3.Checkout.Sessions.Request.Create.WalletOptions.Link.Display? = nil) {
            self.display = display
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct AdaptivePricing: Hashable, Sendable, Form.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct AfterExpiration: Hashable, Sendable, Form.Coded {
        public var recovery: StripeContracts3.Checkout.Sessions.Request.Create.AfterExpiration.Recovery?

        public init(recovery: StripeContracts3.Checkout.Sessions.Request.Create.AfterExpiration.Recovery? = nil) {
            self.recovery = recovery
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    public enum AllowedPaymentMethodTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case acssDebit = "acss_debit"
        case affirm
        case afterpayClearpay = "afterpay_clearpay"
        case alipay
        case alma
        case amazonPay = "amazon_pay"
        case auBecsDebit = "au_becs_debit"
        case bacsDebit = "bacs_debit"
        case bancontact
        case billie
        case bizum
        case blik
        case boleto
        case card
        case cashapp
        case crypto
        case customerBalance = "customer_balance"
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case kakaoPay = "kakao_pay"
        case klarna
        case konbini
        case krCard = "kr_card"
        case link
        case mbWay = "mb_way"
        case mobilepay
        case multibanco
        case naverPay = "naver_pay"
        case nzBankAccount = "nz_bank_account"
        case oxxo
        case p24
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case revolutPay = "revolut_pay"
        case samsungPay = "samsung_pay"
        case satispay
        case scalapay
        case sepaDebit = "sepa_debit"
        case sequra
        case sofort
        case sunbit
        case swish
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case wechatPay = "wechat_pay"
        case wero
        case zip
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct AutomaticTax: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var addressCollectionPrecision: StripeContracts3.Checkout.Sessions.Request.Create.AutomaticTax.AddressCollectionPrecision?
        public var liability: StripeContracts3.Checkout.Sessions.Request.Create.AutomaticTax.Liability?

        public init(
            enabled: Bool,
            addressCollectionPrecision: StripeContracts3.Checkout.Sessions.Request.Create.AutomaticTax.AddressCollectionPrecision? = nil,
            liability: StripeContracts3.Checkout.Sessions.Request.Create.AutomaticTax.Liability? = nil
        ) {
            self.enabled = enabled
            self.addressCollectionPrecision = addressCollectionPrecision
            self.liability = liability
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    public enum BillingAddressCollection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case required
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct BrandingSettings: Hashable, Sendable, Form.Coded {
        public var backgroundColor: Stripe.Change<String>?
        public var borderStyle: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings.BorderStyle>?
        public var buttonColor: Stripe.Change<String>?
        public var displayName: String?
        public var fontFamily: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings.FontFamily>?
        public var icon: StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings.Icon?
        public var logo: StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings.Logo?

        public init(
            backgroundColor: Stripe.Change<String>? = nil,
            borderStyle: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings.BorderStyle>? = nil,
            buttonColor: Stripe.Change<String>? = nil,
            displayName: String? = nil,
            fontFamily: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings.FontFamily>? = nil,
            icon: StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings.Icon? = nil,
            logo: StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings.Logo? = nil
        ) {
            self.backgroundColor = backgroundColor
            self.borderStyle = borderStyle
            self.buttonColor = buttonColor
            self.displayName = displayName
            self.fontFamily = fontFamily
            self.icon = icon
            self.logo = logo
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct ConsentCollection: Hashable, Sendable, Form.Coded {
        public var paymentMethodReuseAgreement: StripeContracts3.Checkout.Sessions.Request.Create.ConsentCollection.PaymentMethodReuseAgreement?
        public var promotions: StripeContracts3.Checkout.Sessions.Request.Create.ConsentCollection.Promotions?
        public var termsOfService: StripeContracts3.Checkout.Sessions.Request.Create.ConsentCollection.TermsOfService?

        public init(
            paymentMethodReuseAgreement: StripeContracts3.Checkout.Sessions.Request.Create.ConsentCollection.PaymentMethodReuseAgreement? = nil,
            promotions: StripeContracts3.Checkout.Sessions.Request.Create.ConsentCollection.Promotions? = nil,
            termsOfService: StripeContracts3.Checkout.Sessions.Request.Create.ConsentCollection.TermsOfService? = nil
        ) {
            self.paymentMethodReuseAgreement = paymentMethodReuseAgreement
            self.promotions = promotions
            self.termsOfService = termsOfService
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct CustomFields: Hashable, Sendable, Form.Coded {
        public var key: String
        public var label: StripeContracts3.Checkout.Sessions.Request.Create.CustomFields.Label
        public var type: StripeContracts3.Checkout.Sessions.Request.Create.CustomFields.TypeValue
        public var dropdown: StripeContracts3.Checkout.Sessions.Request.Create.CustomFields.Dropdown?
        public var numeric: StripeContracts3.Checkout.Sessions.Request.Create.CustomFields.Numeric?
        public var optional: Bool?
        public var text: StripeContracts3.Checkout.Sessions.Request.Create.CustomFields.Text?

        public init(
            key: String,
            label: StripeContracts3.Checkout.Sessions.Request.Create.CustomFields.Label,
            type: StripeContracts3.Checkout.Sessions.Request.Create.CustomFields.TypeValue,
            dropdown: StripeContracts3.Checkout.Sessions.Request.Create.CustomFields.Dropdown? = nil,
            numeric: StripeContracts3.Checkout.Sessions.Request.Create.CustomFields.Numeric? = nil,
            optional: Bool? = nil,
            text: StripeContracts3.Checkout.Sessions.Request.Create.CustomFields.Text? = nil
        ) {
            self.key = key
            self.label = label
            self.type = type
            self.dropdown = dropdown
            self.numeric = numeric
            self.optional = optional
            self.text = text
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct CustomText: Hashable, Sendable, Form.Coded {
        public var afterSubmit: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.CustomText.AfterSubmit>?
        public var shippingAddress: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.CustomText.ShippingAddress>?
        public var submit: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.CustomText.Submit>?
        public var termsOfServiceAcceptance: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.CustomText.TermsOfServiceAcceptance>?

        public init(
            afterSubmit: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.CustomText.AfterSubmit>? = nil,
            shippingAddress: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.CustomText.ShippingAddress>? = nil,
            submit: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.CustomText.Submit>? = nil,
            termsOfServiceAcceptance: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Create.CustomText.TermsOfServiceAcceptance>? = nil
        ) {
            self.afterSubmit = afterSubmit
            self.shippingAddress = shippingAddress
            self.submit = submit
            self.termsOfServiceAcceptance = termsOfServiceAcceptance
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    public enum CustomerCreation: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case ifRequired = "if_required"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct CustomerUpdate: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts3.Checkout.Sessions.Request.Create.CustomerUpdate.Address?
        public var name: StripeContracts3.Checkout.Sessions.Request.Create.CustomerUpdate.Name?
        public var shipping: StripeContracts3.Checkout.Sessions.Request.Create.CustomerUpdate.Shipping?

        public init(
            address: StripeContracts3.Checkout.Sessions.Request.Create.CustomerUpdate.Address? = nil,
            name: StripeContracts3.Checkout.Sessions.Request.Create.CustomerUpdate.Name? = nil,
            shipping: StripeContracts3.Checkout.Sessions.Request.Create.CustomerUpdate.Shipping? = nil
        ) {
            self.address = address
            self.name = name
            self.shipping = shipping
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var coupon: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.promotionCode = promotionCode
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    public enum ExcludedPaymentMethodTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case acssDebit = "acss_debit"
        case affirm
        case afterpayClearpay = "afterpay_clearpay"
        case alipay
        case alma
        case amazonPay = "amazon_pay"
        case auBecsDebit = "au_becs_debit"
        case bacsDebit = "bacs_debit"
        case bancontact
        case billie
        case bizum
        case blik
        case boleto
        case card
        case cashapp
        case crypto
        case customerBalance = "customer_balance"
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case kakaoPay = "kakao_pay"
        case klarna
        case konbini
        case krCard = "kr_card"
        case mbWay = "mb_way"
        case mobilepay
        case multibanco
        case naverPay = "naver_pay"
        case nzBankAccount = "nz_bank_account"
        case oxxo
        case p24
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case revolutPay = "revolut_pay"
        case samsungPay = "samsung_pay"
        case satispay
        case scalapay
        case sepaDebit = "sepa_debit"
        case sequra
        case sofort
        case sunbit
        case swish
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case wechatPay = "wechat_pay"
        case wero
        case zip
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct InvoiceCreation: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var invoiceData: StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation.InvoiceData?

        public init(enabled: Bool, invoiceData: StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation.InvoiceData? = nil) {
            self.enabled = enabled
            self.invoiceData = invoiceData
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct LineItems: Hashable, Sendable, Form.Coded {
        public var adjustableQuantity: StripeContracts3.Checkout.Sessions.Request.Create.LineItems.AdjustableQuantity?
        public var metadata: [String: String]?
        public var price: String?
        public var priceData: StripeContracts3.Checkout.Sessions.Request.Create.LineItems.PriceData?
        public var quantity: Int64?
        public var taxRates: [String]?

        public init(
            adjustableQuantity: StripeContracts3.Checkout.Sessions.Request.Create.LineItems.AdjustableQuantity? = nil,
            metadata: [String: String]? = nil,
            price: String? = nil,
            priceData: StripeContracts3.Checkout.Sessions.Request.Create.LineItems.PriceData? = nil,
            quantity: Int64? = nil,
            taxRates: [String]? = nil
        ) {
            self.adjustableQuantity = adjustableQuantity
            self.metadata = metadata
            self.price = price
            self.priceData = priceData
            self.quantity = quantity
            self.taxRates = taxRates
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    public enum Locale: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ar
        case auto
        case bg
        case cs
        case da
        case de
        case el
        case en
        case enGb = "en-GB"
        case es
        case es419 = "es-419"
        case et
        case fi
        case fil
        case fr
        case frCa = "fr-CA"
        case he
        case hiIn = "hi-IN"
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
        case ptBr = "pt-BR"
        case ro
        case ru
        case sk
        case sl
        case sv
        case th
        case tr
        case vi
        case zh
        case zhHk = "zh-HK"
        case zhTw = "zh-TW"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct ManagedPayments: Hashable, Sendable, Form.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case payment
        case setup
        case subscription
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct NameCollection: Hashable, Sendable, Form.Coded {
        public var business: StripeContracts3.Checkout.Sessions.Request.Create.NameCollection.Business?
        public var individual: StripeContracts3.Checkout.Sessions.Request.Create.NameCollection.Individual?

        public init(
            business: StripeContracts3.Checkout.Sessions.Request.Create.NameCollection.Business? = nil,
            individual: StripeContracts3.Checkout.Sessions.Request.Create.NameCollection.Individual? = nil
        ) {
            self.business = business
            self.individual = individual
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct OptionalItems: Hashable, Sendable, Form.Coded {
        public var price: String
        public var quantity: Int64
        public var adjustableQuantity: StripeContracts3.Checkout.Sessions.Request.Create.OptionalItems.AdjustableQuantity?

        public init(price: String, quantity: Int64, adjustableQuantity: StripeContracts3.Checkout.Sessions.Request.Create.OptionalItems.AdjustableQuantity? = nil) {
            self.price = price
            self.quantity = quantity
            self.adjustableQuantity = adjustableQuantity
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    public enum OriginContext: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mobileApp = "mobile_app"
        case web
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct PaymentIntentData: Hashable, Sendable, Form.Coded {
        public var applicationFeeAmount: Int64?
        public var captureMethod: StripeContracts3.Checkout.Sessions.Request.Create.PaymentIntentData.CaptureMethod?
        public var description: String?
        public var metadata: [String: String]?
        public var onBehalfOf: String?
        public var receiptEmail: String?
        public var setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentIntentData.SetupFutureUsage?
        public var shipping: StripeContracts3.Checkout.Sessions.Request.Create.PaymentIntentData.Shipping?
        public var statementDescriptor: String?
        public var statementDescriptorSuffix: String?
        public var transferData: StripeContracts3.Checkout.Sessions.Request.Create.PaymentIntentData.TransferData?
        public var transferGroup: String?

        public init(
            applicationFeeAmount: Int64? = nil,
            captureMethod: StripeContracts3.Checkout.Sessions.Request.Create.PaymentIntentData.CaptureMethod? = nil,
            description: String? = nil,
            metadata: [String: String]? = nil,
            onBehalfOf: String? = nil,
            receiptEmail: String? = nil,
            setupFutureUsage: StripeContracts3.Checkout.Sessions.Request.Create.PaymentIntentData.SetupFutureUsage? = nil,
            shipping: StripeContracts3.Checkout.Sessions.Request.Create.PaymentIntentData.Shipping? = nil,
            statementDescriptor: String? = nil,
            statementDescriptorSuffix: String? = nil,
            transferData: StripeContracts3.Checkout.Sessions.Request.Create.PaymentIntentData.TransferData? = nil,
            transferGroup: String? = nil
        ) {
            self.applicationFeeAmount = applicationFeeAmount
            self.captureMethod = captureMethod
            self.description = description
            self.metadata = metadata
            self.onBehalfOf = onBehalfOf
            self.receiptEmail = receiptEmail
            self.setupFutureUsage = setupFutureUsage
            self.shipping = shipping
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.transferData = transferData
            self.transferGroup = transferGroup
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    public enum PaymentMethodCollection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case ifRequired = "if_required"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct PaymentMethodData: Hashable, Sendable, Form.Coded {
        public var allowRedisplay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodData.AllowRedisplay?

        public init(allowRedisplay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodData.AllowRedisplay? = nil) {
            self.allowRedisplay = allowRedisplay
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct PaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var acssDebit: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit?
        public var affirm: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Affirm?
        public var afterpayClearpay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AfterpayClearpay?
        public var alipay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Alipay?
        public var alma: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Alma?
        public var amazonPay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AmazonPay?
        public var auBecsDebit: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AuBecsDebit?
        public var bacsDebit: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.BacsDebit?
        public var bancontact: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Bancontact?
        public var billie: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Billie?
        public var blik: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Blik?
        public var boleto: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Boleto?
        public var card: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card?
        public var cashapp: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Cashapp?
        public var crypto: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Crypto?
        public var customerBalance: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.CustomerBalance?
        public var demoPay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.DemoPay?
        public var eps: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Eps?
        public var fpx: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Fpx?
        public var giropay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Giropay?
        public var grabpay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Grabpay?
        public var ideal: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Ideal?
        public var kakaoPay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.KakaoPay?
        public var klarna: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Klarna?
        public var konbini: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Konbini?
        public var krCard: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.KrCard?
        public var link: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Link?
        public var mobilepay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Mobilepay?
        public var multibanco: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Multibanco?
        public var naverPay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.NaverPay?
        public var oxxo: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Oxxo?
        public var p24: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.P24?
        public var payByBank: [String: String]?
        public var payco: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payco?
        public var paynow: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Paynow?
        public var paypal: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Paypal?
        public var payto: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto?
        public var pix: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix?
        public var revolutPay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.RevolutPay?
        public var samsungPay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.SamsungPay?
        public var satispay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Satispay?
        public var scalapay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Scalapay?
        public var sepaDebit: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.SepaDebit?
        public var sequra: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Sequra?
        public var sofort: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Sofort?
        public var sunbit: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Sunbit?
        public var swish: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Swish?
        public var twint: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Twint?
        public var upi: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Upi?
        public var usBankAccount: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount?
        public var wechatPay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.WechatPay?

        @inline(never)
        public init(
            acssDebit: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AcssDebit? = nil,
            affirm: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Affirm? = nil,
            afterpayClearpay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AfterpayClearpay? = nil,
            alipay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Alipay? = nil,
            alma: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Alma? = nil,
            amazonPay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AmazonPay? = nil,
            auBecsDebit: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.AuBecsDebit? = nil,
            bacsDebit: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.BacsDebit? = nil,
            bancontact: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Bancontact? = nil,
            billie: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Billie? = nil,
            blik: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Blik? = nil,
            boleto: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Boleto? = nil,
            card: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Card? = nil,
            cashapp: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Cashapp? = nil,
            crypto: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Crypto? = nil,
            customerBalance: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.CustomerBalance? = nil,
            demoPay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.DemoPay? = nil,
            eps: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Eps? = nil,
            fpx: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Fpx? = nil,
            giropay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Giropay? = nil,
            grabpay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Grabpay? = nil,
            ideal: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Ideal? = nil,
            kakaoPay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.KakaoPay? = nil,
            klarna: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Klarna? = nil,
            konbini: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Konbini? = nil,
            krCard: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.KrCard? = nil,
            link: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Link? = nil,
            mobilepay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Mobilepay? = nil,
            multibanco: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Multibanco? = nil,
            naverPay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.NaverPay? = nil,
            oxxo: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Oxxo? = nil,
            p24: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.P24? = nil,
            payByBank: [String: String]? = nil,
            payco: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payco? = nil,
            paynow: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Paynow? = nil,
            paypal: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Paypal? = nil,
            payto: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Payto? = nil,
            pix: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Pix? = nil,
            revolutPay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.RevolutPay? = nil,
            samsungPay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.SamsungPay? = nil,
            satispay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Satispay? = nil,
            scalapay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Scalapay? = nil,
            sepaDebit: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.SepaDebit? = nil,
            sequra: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Sequra? = nil,
            sofort: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Sofort? = nil,
            sunbit: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Sunbit? = nil,
            swish: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Swish? = nil,
            twint: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Twint? = nil,
            upi: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.Upi? = nil,
            usBankAccount: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.UsBankAccount? = nil,
            wechatPay: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions.WechatPay? = nil
        ) {
            self.acssDebit = acssDebit
            self.affirm = affirm
            self.afterpayClearpay = afterpayClearpay
            self.alipay = alipay
            self.alma = alma
            self.amazonPay = amazonPay
            self.auBecsDebit = auBecsDebit
            self.bacsDebit = bacsDebit
            self.bancontact = bancontact
            self.billie = billie
            self.blik = blik
            self.boleto = boleto
            self.card = card
            self.cashapp = cashapp
            self.crypto = crypto
            self.customerBalance = customerBalance
            self.demoPay = demoPay
            self.eps = eps
            self.fpx = fpx
            self.giropay = giropay
            self.grabpay = grabpay
            self.ideal = ideal
            self.kakaoPay = kakaoPay
            self.klarna = klarna
            self.konbini = konbini
            self.krCard = krCard
            self.link = link
            self.mobilepay = mobilepay
            self.multibanco = multibanco
            self.naverPay = naverPay
            self.oxxo = oxxo
            self.p24 = p24
            self.payByBank = payByBank
            self.payco = payco
            self.paynow = paynow
            self.paypal = paypal
            self.payto = payto
            self.pix = pix
            self.revolutPay = revolutPay
            self.samsungPay = samsungPay
            self.satispay = satispay
            self.scalapay = scalapay
            self.sepaDebit = sepaDebit
            self.sequra = sequra
            self.sofort = sofort
            self.sunbit = sunbit
            self.swish = swish
            self.twint = twint
            self.upi = upi
            self.usBankAccount = usBankAccount
            self.wechatPay = wechatPay
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct Permissions: Hashable, Sendable, Form.Coded {
        public var updateShippingDetails: StripeContracts3.Checkout.Sessions.Request.Create.Permissions.UpdateShippingDetails?

        public init(updateShippingDetails: StripeContracts3.Checkout.Sessions.Request.Create.Permissions.UpdateShippingDetails? = nil) {
            self.updateShippingDetails = updateShippingDetails
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct PhoneNumberCollection: Hashable, Sendable, Form.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    public enum RedirectOnCompletion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case ifRequired = "if_required"
        case never
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct SavedPaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var allowRedisplayFilters: [StripeContracts3.Checkout.Sessions.Request.Create.SavedPaymentMethodOptions.AllowRedisplayFilters]?
        public var paymentMethodRemove: StripeContracts3.Checkout.Sessions.Request.Create.SavedPaymentMethodOptions.PaymentMethodRemove?
        public var paymentMethodSave: StripeContracts3.Checkout.Sessions.Request.Create.SavedPaymentMethodOptions.PaymentMethodSave?

        public init(
            allowRedisplayFilters: [StripeContracts3.Checkout.Sessions.Request.Create.SavedPaymentMethodOptions.AllowRedisplayFilters]? = nil,
            paymentMethodRemove: StripeContracts3.Checkout.Sessions.Request.Create.SavedPaymentMethodOptions.PaymentMethodRemove? = nil,
            paymentMethodSave: StripeContracts3.Checkout.Sessions.Request.Create.SavedPaymentMethodOptions.PaymentMethodSave? = nil
        ) {
            self.allowRedisplayFilters = allowRedisplayFilters
            self.paymentMethodRemove = paymentMethodRemove
            self.paymentMethodSave = paymentMethodSave
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct SetupIntentData: Hashable, Sendable, Form.Coded {
        public var description: String?
        public var metadata: [String: String]?
        public var onBehalfOf: String?

        public init(description: String? = nil, metadata: [String: String]? = nil, onBehalfOf: String? = nil) {
            self.description = description
            self.metadata = metadata
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct ShippingAddressCollection: Hashable, Sendable, Form.Coded {
        public var allowedCountries: [StripeContracts3.Checkout.Sessions.Request.Create.ShippingAddressCollection.AllowedCountries]

        public init(allowedCountries: [StripeContracts3.Checkout.Sessions.Request.Create.ShippingAddressCollection.AllowedCountries]) {
            self.allowedCountries = allowedCountries
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct ShippingOptions: Hashable, Sendable, Form.Coded {
        public var shippingRate: String?
        public var shippingRateData: StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData?

        public init(shippingRate: String? = nil, shippingRateData: StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions.ShippingRateData? = nil) {
            self.shippingRate = shippingRate
            self.shippingRateData = shippingRateData
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    public enum SubmitType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case book
        case donate
        case pay
        case subscribe
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct SubscriptionData: Hashable, Sendable, Form.Coded {
        public var applicationFeePercent: Double?
        public var billingCycleAnchor: Int64?
        public var billingCycleAnchorConfig: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.BillingCycleAnchorConfig?
        public var billingMode: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.BillingMode?
        public var defaultTaxRates: [String]?
        public var description: String?
        public var invoiceSettings: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.InvoiceSettings?
        public var metadata: [String: String]?
        public var onBehalfOf: String?
        public var pendingInvoiceItemInterval: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.PendingInvoiceItemInterval?
        public var prorationBehavior: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.ProrationBehavior?
        public var transferData: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.TransferData?
        public var trialEnd: Int64?
        public var trialPeriodDays: Int64?
        public var trialSettings: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.TrialSettings?

        public init(
            applicationFeePercent: Double? = nil,
            billingCycleAnchor: Int64? = nil,
            billingCycleAnchorConfig: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.BillingCycleAnchorConfig? = nil,
            billingMode: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.BillingMode? = nil,
            defaultTaxRates: [String]? = nil,
            description: String? = nil,
            invoiceSettings: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.InvoiceSettings? = nil,
            metadata: [String: String]? = nil,
            onBehalfOf: String? = nil,
            pendingInvoiceItemInterval: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.PendingInvoiceItemInterval? = nil,
            prorationBehavior: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.ProrationBehavior? = nil,
            transferData: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.TransferData? = nil,
            trialEnd: Int64? = nil,
            trialPeriodDays: Int64? = nil,
            trialSettings: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData.TrialSettings? = nil
        ) {
            self.applicationFeePercent = applicationFeePercent
            self.billingCycleAnchor = billingCycleAnchor
            self.billingCycleAnchorConfig = billingCycleAnchorConfig
            self.billingMode = billingMode
            self.defaultTaxRates = defaultTaxRates
            self.description = description
            self.invoiceSettings = invoiceSettings
            self.metadata = metadata
            self.onBehalfOf = onBehalfOf
            self.pendingInvoiceItemInterval = pendingInvoiceItemInterval
            self.prorationBehavior = prorationBehavior
            self.transferData = transferData
            self.trialEnd = trialEnd
            self.trialPeriodDays = trialPeriodDays
            self.trialSettings = trialSettings
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct TaxIdCollection: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var required: StripeContracts3.Checkout.Sessions.Request.Create.TaxIdCollection.Required?

        public init(enabled: Bool, required: StripeContracts3.Checkout.Sessions.Request.Create.TaxIdCollection.Required? = nil) {
            self.enabled = enabled
            self.required = required
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    public enum UiMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case elements
        case embeddedPage = "embedded_page"
        case form
        case hostedPage = "hosted_page"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct WalletOptions: Hashable, Sendable, Form.Coded {
        public var link: StripeContracts3.Checkout.Sessions.Request.Create.WalletOptions.Link?

        public init(link: StripeContracts3.Checkout.Sessions.Request.Create.WalletOptions.Link? = nil) {
            self.link = link
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Checkout.Sessions.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.CollectedInformation.ShippingDetails {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var country: String
        public var line1: String
        public var city: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(country: String, line1: String, city: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.country = country
            self.line1 = line1
            self.city = city
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.CollectedInformation {
    @Form(keys: .snake)
    public struct ShippingDetails: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts3.Checkout.Sessions.Request.Update.CollectedInformation.ShippingDetails.Address
        public var name: String

        public init(address: StripeContracts3.Checkout.Sessions.Request.Update.CollectedInformation.ShippingDetails.Address, name: String) {
            self.address = address
            self.name = name
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.LineItems.PriceData.ProductData {
    @Form(keys: .snake)
    public struct TaxDetails: Hashable, Sendable, Form.Coded {
        public var performanceLocation: String?
        public var taxCode: Stripe.Change<String>?

        public init(performanceLocation: String? = nil, taxCode: Stripe.Change<String>? = nil) {
            self.performanceLocation = performanceLocation
            self.taxCode = taxCode
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.LineItems.PriceData.Recurring.Interval {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.LineItems.PriceData.Recurring {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.LineItems.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.LineItems.PriceData {
    @Form(keys: .snake)
    public struct ProductData: Hashable, Sendable, Form.Coded {
        public var name: String
        public var description: String?
        public var images: [String]?
        public var metadata: [String: String]?
        public var taxCode: String?
        public var taxDetails: StripeContracts3.Checkout.Sessions.Request.Update.LineItems.PriceData.ProductData.TaxDetails?
        public var unitLabel: String?

        public init(
            name: String,
            description: String? = nil,
            images: [String]? = nil,
            metadata: [String: String]? = nil,
            taxCode: String? = nil,
            taxDetails: StripeContracts3.Checkout.Sessions.Request.Update.LineItems.PriceData.ProductData.TaxDetails? = nil,
            unitLabel: String? = nil
        ) {
            self.name = name
            self.description = description
            self.images = images
            self.metadata = metadata
            self.taxCode = taxCode
            self.taxDetails = taxDetails
            self.unitLabel = unitLabel
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.LineItems.PriceData {
    @Form(keys: .snake)
    public struct Recurring: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts3.Checkout.Sessions.Request.Update.LineItems.PriceData.Recurring.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts3.Checkout.Sessions.Request.Update.LineItems.PriceData.Recurring.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.LineItems.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.LineItems {
    @Form(keys: .snake)
    public struct AdjustableQuantity: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var maximum: Int64?
        public var minimum: Int64?

        public init(enabled: Bool, maximum: Int64? = nil, minimum: Int64? = nil) {
            self.enabled = enabled
            self.maximum = maximum
            self.minimum = minimum
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.LineItems {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String?
        public var productData: StripeContracts3.Checkout.Sessions.Request.Update.LineItems.PriceData.ProductData?
        public var recurring: StripeContracts3.Checkout.Sessions.Request.Update.LineItems.PriceData.Recurring?
        public var taxBehavior: StripeContracts3.Checkout.Sessions.Request.Update.LineItems.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String? = nil,
            productData: StripeContracts3.Checkout.Sessions.Request.Update.LineItems.PriceData.ProductData? = nil,
            recurring: StripeContracts3.Checkout.Sessions.Request.Update.LineItems.PriceData.Recurring? = nil,
            taxBehavior: StripeContracts3.Checkout.Sessions.Request.Update.LineItems.PriceData.TaxBehavior? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.currency = currency
            self.product = product
            self.productData = productData
            self.recurring = recurring
            self.taxBehavior = taxBehavior
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.PaymentIntentData.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.PaymentIntentData {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.DeliveryEstimate.Maximum.Unit {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.DeliveryEstimate.Maximum {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case businessDay = "business_day"
        case day
        case hour
        case month
        case week
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.DeliveryEstimate.Minimum.Unit {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.DeliveryEstimate.Minimum {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case businessDay = "business_day"
        case day
        case hour
        case month
        case week
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.DeliveryEstimate {
    @Form(keys: .snake)
    public struct Maximum: Hashable, Sendable, Form.Coded {
        public var unit: StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.DeliveryEstimate.Maximum.Unit
        public var value: Int64

        public init(unit: StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.DeliveryEstimate.Maximum.Unit, value: Int64) {
            self.unit = unit
            self.value = value
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.DeliveryEstimate {
    @Form(keys: .snake)
    public struct Minimum: Hashable, Sendable, Form.Coded {
        public var unit: StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.DeliveryEstimate.Minimum.Unit
        public var value: Int64

        public init(unit: StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.DeliveryEstimate.Minimum.Unit, value: Int64) {
            self.unit = unit
            self.value = value
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.FixedAmount.CurrencyOptions.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.FixedAmount.CurrencyOptions {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.FixedAmount {
    @Form(keys: .snake)
    public struct CurrencyOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var taxBehavior: StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.FixedAmount.CurrencyOptions.TaxBehavior?

        public init(amount: Int64, taxBehavior: StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.FixedAmount.CurrencyOptions.TaxBehavior? = nil) {
            self.amount = amount
            self.taxBehavior = taxBehavior
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData {
    @Form(keys: .snake)
    public struct DeliveryEstimate: Hashable, Sendable, Form.Coded {
        public var maximum: StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.DeliveryEstimate.Maximum?
        public var minimum: StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.DeliveryEstimate.Minimum?

        public init(
            maximum: StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.DeliveryEstimate.Maximum? = nil,
            minimum: StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.DeliveryEstimate.Minimum? = nil
        ) {
            self.maximum = maximum
            self.minimum = minimum
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData {
    @Form(keys: .snake)
    public struct FixedAmount: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var currencyOptions: [String: StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.FixedAmount.CurrencyOptions]?

        public init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            currencyOptions: [String: StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.FixedAmount.CurrencyOptions]? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.currencyOptions = currencyOptions
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions {
    @Form(keys: .snake)
    public struct ShippingRateData: Hashable, Sendable, Form.Coded {
        public var displayName: String
        public var deliveryEstimate: StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.DeliveryEstimate?
        public var fixedAmount: StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.FixedAmount?
        public var metadata: [String: String]?
        public var taxBehavior: StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.TaxBehavior?
        public var taxCode: String?
        public var type: String?

        public init(
            displayName: String,
            deliveryEstimate: StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.DeliveryEstimate? = nil,
            fixedAmount: StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.FixedAmount? = nil,
            metadata: [String: String]? = nil,
            taxBehavior: StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData.TaxBehavior? = nil,
            taxCode: String? = nil,
            type: String? = nil
        ) {
            self.displayName = displayName
            self.deliveryEstimate = deliveryEstimate
            self.fixedAmount = fixedAmount
            self.metadata = metadata
            self.taxBehavior = taxBehavior
            self.taxCode = taxCode
            self.type = type
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update {
    @Form(keys: .snake)
    public struct CollectedInformation: Hashable, Sendable, Form.Coded {
        public var shippingDetails: StripeContracts3.Checkout.Sessions.Request.Update.CollectedInformation.ShippingDetails?

        public init(shippingDetails: StripeContracts3.Checkout.Sessions.Request.Update.CollectedInformation.ShippingDetails? = nil) {
            self.shippingDetails = shippingDetails
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update {
    @Form(keys: .snake)
    public struct LineItems: Hashable, Sendable, Form.Coded {
        public var adjustableQuantity: StripeContracts3.Checkout.Sessions.Request.Update.LineItems.AdjustableQuantity?
        public var id: String?
        public var metadata: Stripe.Change<[String: String]>?
        public var price: String?
        public var priceData: StripeContracts3.Checkout.Sessions.Request.Update.LineItems.PriceData?
        public var quantity: Int64?
        public var taxRates: Stripe.Change<[String]>?

        public init(
            adjustableQuantity: StripeContracts3.Checkout.Sessions.Request.Update.LineItems.AdjustableQuantity? = nil,
            id: String? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            price: String? = nil,
            priceData: StripeContracts3.Checkout.Sessions.Request.Update.LineItems.PriceData? = nil,
            quantity: Int64? = nil,
            taxRates: Stripe.Change<[String]>? = nil
        ) {
            self.adjustableQuantity = adjustableQuantity
            self.id = id
            self.metadata = metadata
            self.price = price
            self.priceData = priceData
            self.quantity = quantity
            self.taxRates = taxRates
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update {
    @Form(keys: .snake)
    public struct PaymentIntentData: Hashable, Sendable, Form.Coded {
        public var description: Stripe.Change<String>?
        public var metadata: Stripe.Change<[String: String]>?
        public var setupFutureUsage: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Update.PaymentIntentData.SetupFutureUsage>?
        public var statementDescriptor: Stripe.Change<String>?
        public var statementDescriptorSuffix: Stripe.Change<String>?

        public init(
            description: Stripe.Change<String>? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts3.Checkout.Sessions.Request.Update.PaymentIntentData.SetupFutureUsage>? = nil,
            statementDescriptor: Stripe.Change<String>? = nil,
            statementDescriptorSuffix: Stripe.Change<String>? = nil
        ) {
            self.description = description
            self.metadata = metadata
            self.setupFutureUsage = setupFutureUsage
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorSuffix = statementDescriptorSuffix
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.Update {
    @Form(keys: .snake)
    public struct ShippingOptions: Hashable, Sendable, Form.Coded {
        public var shippingRate: String?
        public var shippingRateData: StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData?

        public init(shippingRate: String? = nil, shippingRateData: StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions.ShippingRateData? = nil) {
            self.shippingRate = shippingRate
            self.shippingRateData = shippingRateData
        }
    }
}

extension StripeContracts3.Checkout.Sessions.Request.ExpireHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Checkout.Sessions.Request.ExpireHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
