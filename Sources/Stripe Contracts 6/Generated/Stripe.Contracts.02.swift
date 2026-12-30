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

extension StripeContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentLinks: PaymentLinks.Interface, Sendable {
        public protocol Interface {
            var lineItems: StripeContracts6.PaymentLinks.LineItems { get }
            func list(_ query: StripeContracts6.PaymentLinks.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts6.PaymentLinks.Reply.List
            func create(_ headers: StripeContracts6.PaymentLinks.Request.CreateHeaders, _ request: StripeContracts6.PaymentLinks.Request.Create) async throws(Stripe.Failure) -> Stripe.PaymentLink
            func get(paymentLink: String, _ query: StripeContracts6.PaymentLinks.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.PaymentLink
            func update(
                paymentLink: String,
                _ headers: StripeContracts6.PaymentLinks.Request.UpdateHeaders,
                _ request: StripeContracts6.PaymentLinks.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.PaymentLink
        }
    }
}

extension StripeContracts6.PaymentLinks: HTTP.Interface {}

extension StripeContracts6.PaymentLinks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payment_links"
        HTTP.Query.form(StripeContracts6.PaymentLinks.Request.ListQuery.self)
    }
}

extension StripeContracts6.PaymentLinks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_links"
        HTTP.Header.record(StripeContracts6.PaymentLinks.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts6.PaymentLinks.Request.Create.self)
    }
}

extension StripeContracts6.PaymentLinks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payment_links"
        \.paymentLink
        HTTP.Query.form(StripeContracts6.PaymentLinks.Request.GetQuery.self)
    }
}

extension StripeContracts6.PaymentLinks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_links"
        \.paymentLink
        HTTP.Header.record(StripeContracts6.PaymentLinks.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts6.PaymentLinks.Request.Update.self)
    }
}

extension StripeContracts6.PaymentLinks {
    public enum Request {}
}

extension StripeContracts6.PaymentLinks.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(active: Bool? = nil, endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.active = active
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts6.PaymentLinks.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentLinks.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var lineItems: [StripeContracts6.PaymentLinks.Request.Create.LineItems]
        public var afterCompletion: StripeContracts6.PaymentLinks.Request.Create.AfterCompletion?
        public var allowPromotionCodes: Bool?
        public var applicationFeeAmount: Int64?
        public var applicationFeePercent: Double?
        public var automaticTax: StripeContracts6.PaymentLinks.Request.Create.AutomaticTax?
        public var billingAddressCollection: StripeContracts6.PaymentLinks.Request.Create.BillingAddressCollection?
        public var consentCollection: StripeContracts6.PaymentLinks.Request.Create.ConsentCollection?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var customFields: [StripeContracts6.PaymentLinks.Request.Create.CustomFields]?
        public var customText: StripeContracts6.PaymentLinks.Request.Create.CustomText?
        public var customerCreation: StripeContracts6.PaymentLinks.Request.Create.CustomerCreation?
        public var expand: [String]?
        public var inactiveMessage: String?
        public var invoiceCreation: StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation?
        public var managedPayments: StripeContracts6.PaymentLinks.Request.Create.ManagedPayments?
        public var metadata: [String: String]?
        public var nameCollection: StripeContracts6.PaymentLinks.Request.Create.NameCollection?
        public var onBehalfOf: String?
        public var optionalItems: [StripeContracts6.PaymentLinks.Request.Create.OptionalItems]?
        public var paymentIntentData: StripeContracts6.PaymentLinks.Request.Create.PaymentIntentData?
        public var paymentMethodCollection: StripeContracts6.PaymentLinks.Request.Create.PaymentMethodCollection?
        public var paymentMethodOptions: StripeContracts6.PaymentLinks.Request.Create.PaymentMethodOptions?
        public var paymentMethodTypes: [StripeContracts6.PaymentLinks.Request.Create.PaymentMethodTypes]?
        public var phoneNumberCollection: StripeContracts6.PaymentLinks.Request.Create.PhoneNumberCollection?
        public var restrictions: StripeContracts6.PaymentLinks.Request.Create.Restrictions?
        public var shippingAddressCollection: StripeContracts6.PaymentLinks.Request.Create.ShippingAddressCollection?
        public var shippingOptions: [StripeContracts6.PaymentLinks.Request.Create.ShippingOptions]?
        public var submitType: StripeContracts6.PaymentLinks.Request.Create.SubmitType?
        public var subscriptionData: StripeContracts6.PaymentLinks.Request.Create.SubscriptionData?
        public var taxIdCollection: StripeContracts6.PaymentLinks.Request.Create.TaxIdCollection?
        public var transferData: StripeContracts6.PaymentLinks.Request.Create.TransferData?

        @inline(never)
        public init(
            lineItems: [StripeContracts6.PaymentLinks.Request.Create.LineItems],
            afterCompletion: StripeContracts6.PaymentLinks.Request.Create.AfterCompletion? = nil,
            allowPromotionCodes: Bool? = nil,
            applicationFeeAmount: Int64? = nil,
            applicationFeePercent: Double? = nil,
            automaticTax: StripeContracts6.PaymentLinks.Request.Create.AutomaticTax? = nil,
            billingAddressCollection: StripeContracts6.PaymentLinks.Request.Create.BillingAddressCollection? = nil,
            consentCollection: StripeContracts6.PaymentLinks.Request.Create.ConsentCollection? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            customFields: [StripeContracts6.PaymentLinks.Request.Create.CustomFields]? = nil,
            customText: StripeContracts6.PaymentLinks.Request.Create.CustomText? = nil,
            customerCreation: StripeContracts6.PaymentLinks.Request.Create.CustomerCreation? = nil,
            expand: [String]? = nil,
            inactiveMessage: String? = nil,
            invoiceCreation: StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation? = nil,
            managedPayments: StripeContracts6.PaymentLinks.Request.Create.ManagedPayments? = nil,
            metadata: [String: String]? = nil,
            nameCollection: StripeContracts6.PaymentLinks.Request.Create.NameCollection? = nil,
            onBehalfOf: String? = nil,
            optionalItems: [StripeContracts6.PaymentLinks.Request.Create.OptionalItems]? = nil,
            paymentIntentData: StripeContracts6.PaymentLinks.Request.Create.PaymentIntentData? = nil,
            paymentMethodCollection: StripeContracts6.PaymentLinks.Request.Create.PaymentMethodCollection? = nil,
            paymentMethodOptions: StripeContracts6.PaymentLinks.Request.Create.PaymentMethodOptions? = nil,
            paymentMethodTypes: [StripeContracts6.PaymentLinks.Request.Create.PaymentMethodTypes]? = nil,
            phoneNumberCollection: StripeContracts6.PaymentLinks.Request.Create.PhoneNumberCollection? = nil,
            restrictions: StripeContracts6.PaymentLinks.Request.Create.Restrictions? = nil,
            shippingAddressCollection: StripeContracts6.PaymentLinks.Request.Create.ShippingAddressCollection? = nil,
            shippingOptions: [StripeContracts6.PaymentLinks.Request.Create.ShippingOptions]? = nil,
            submitType: StripeContracts6.PaymentLinks.Request.Create.SubmitType? = nil,
            subscriptionData: StripeContracts6.PaymentLinks.Request.Create.SubscriptionData? = nil,
            taxIdCollection: StripeContracts6.PaymentLinks.Request.Create.TaxIdCollection? = nil,
            transferData: StripeContracts6.PaymentLinks.Request.Create.TransferData? = nil
        ) {
            self.lineItems = lineItems
            self.afterCompletion = afterCompletion
            self.allowPromotionCodes = allowPromotionCodes
            self.applicationFeeAmount = applicationFeeAmount
            self.applicationFeePercent = applicationFeePercent
            self.automaticTax = automaticTax
            self.billingAddressCollection = billingAddressCollection
            self.consentCollection = consentCollection
            self.currency = currency
            self.customFields = customFields
            self.customText = customText
            self.customerCreation = customerCreation
            self.expand = expand
            self.inactiveMessage = inactiveMessage
            self.invoiceCreation = invoiceCreation
            self.managedPayments = managedPayments
            self.metadata = metadata
            self.nameCollection = nameCollection
            self.onBehalfOf = onBehalfOf
            self.optionalItems = optionalItems
            self.paymentIntentData = paymentIntentData
            self.paymentMethodCollection = paymentMethodCollection
            self.paymentMethodOptions = paymentMethodOptions
            self.paymentMethodTypes = paymentMethodTypes
            self.phoneNumberCollection = phoneNumberCollection
            self.restrictions = restrictions
            self.shippingAddressCollection = shippingAddressCollection
            self.shippingOptions = shippingOptions
            self.submitType = submitType
            self.subscriptionData = subscriptionData
            self.taxIdCollection = taxIdCollection
            self.transferData = transferData
        }
    }
}

extension StripeContracts6.PaymentLinks.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts6.PaymentLinks.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentLinks.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var afterCompletion: StripeContracts6.PaymentLinks.Request.Update.AfterCompletion?
        public var allowPromotionCodes: Bool?
        public var applicationFeeAmount: Stripe.Change<Int64>?
        public var applicationFeePercent: Stripe.Change<Double>?
        public var automaticTax: StripeContracts6.PaymentLinks.Request.Update.AutomaticTax?
        public var billingAddressCollection: StripeContracts6.PaymentLinks.Request.Update.BillingAddressCollection?
        public var consentCollection: StripeContracts6.PaymentLinks.Request.Update.ConsentCollection?
        public var customFields: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Update.CustomFields]>?
        public var customText: StripeContracts6.PaymentLinks.Request.Update.CustomText?
        public var customerCreation: StripeContracts6.PaymentLinks.Request.Update.CustomerCreation?
        public var expand: [String]?
        public var inactiveMessage: Stripe.Change<String>?
        public var invoiceCreation: StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation?
        public var lineItems: [StripeContracts6.PaymentLinks.Request.Update.LineItems]?
        public var metadata: [String: String]?
        public var nameCollection: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.NameCollection>?
        public var onBehalfOf: Stripe.Change<String>?
        public var optionalItems: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Update.OptionalItems]>?
        public var paymentIntentData: StripeContracts6.PaymentLinks.Request.Update.PaymentIntentData?
        public var paymentMethodCollection: StripeContracts6.PaymentLinks.Request.Update.PaymentMethodCollection?
        public var paymentMethodOptions: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.PaymentMethodOptions>?
        public var paymentMethodTypes: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Update.PaymentMethodTypes]>?
        public var phoneNumberCollection: StripeContracts6.PaymentLinks.Request.Update.PhoneNumberCollection?
        public var restrictions: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.Restrictions>?
        public var shippingAddressCollection: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.ShippingAddressCollection>?
        public var shippingOptions: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Update.ShippingOptions]>?
        public var submitType: StripeContracts6.PaymentLinks.Request.Update.SubmitType?
        public var subscriptionData: StripeContracts6.PaymentLinks.Request.Update.SubscriptionData?
        public var taxIdCollection: StripeContracts6.PaymentLinks.Request.Update.TaxIdCollection?
        public var transferData: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.TransferData>?

        @inline(never)
        public init(
            active: Bool? = nil,
            afterCompletion: StripeContracts6.PaymentLinks.Request.Update.AfterCompletion? = nil,
            allowPromotionCodes: Bool? = nil,
            applicationFeeAmount: Stripe.Change<Int64>? = nil,
            applicationFeePercent: Stripe.Change<Double>? = nil,
            automaticTax: StripeContracts6.PaymentLinks.Request.Update.AutomaticTax? = nil,
            billingAddressCollection: StripeContracts6.PaymentLinks.Request.Update.BillingAddressCollection? = nil,
            consentCollection: StripeContracts6.PaymentLinks.Request.Update.ConsentCollection? = nil,
            customFields: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Update.CustomFields]>? = nil,
            customText: StripeContracts6.PaymentLinks.Request.Update.CustomText? = nil,
            customerCreation: StripeContracts6.PaymentLinks.Request.Update.CustomerCreation? = nil,
            expand: [String]? = nil,
            inactiveMessage: Stripe.Change<String>? = nil,
            invoiceCreation: StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation? = nil,
            lineItems: [StripeContracts6.PaymentLinks.Request.Update.LineItems]? = nil,
            metadata: [String: String]? = nil,
            nameCollection: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.NameCollection>? = nil,
            onBehalfOf: Stripe.Change<String>? = nil,
            optionalItems: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Update.OptionalItems]>? = nil,
            paymentIntentData: StripeContracts6.PaymentLinks.Request.Update.PaymentIntentData? = nil,
            paymentMethodCollection: StripeContracts6.PaymentLinks.Request.Update.PaymentMethodCollection? = nil,
            paymentMethodOptions: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.PaymentMethodOptions>? = nil,
            paymentMethodTypes: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Update.PaymentMethodTypes]>? = nil,
            phoneNumberCollection: StripeContracts6.PaymentLinks.Request.Update.PhoneNumberCollection? = nil,
            restrictions: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.Restrictions>? = nil,
            shippingAddressCollection: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.ShippingAddressCollection>? = nil,
            shippingOptions: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Update.ShippingOptions]>? = nil,
            submitType: StripeContracts6.PaymentLinks.Request.Update.SubmitType? = nil,
            subscriptionData: StripeContracts6.PaymentLinks.Request.Update.SubscriptionData? = nil,
            taxIdCollection: StripeContracts6.PaymentLinks.Request.Update.TaxIdCollection? = nil,
            transferData: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.TransferData>? = nil
        ) {
            self.active = active
            self.afterCompletion = afterCompletion
            self.allowPromotionCodes = allowPromotionCodes
            self.applicationFeeAmount = applicationFeeAmount
            self.applicationFeePercent = applicationFeePercent
            self.automaticTax = automaticTax
            self.billingAddressCollection = billingAddressCollection
            self.consentCollection = consentCollection
            self.customFields = customFields
            self.customText = customText
            self.customerCreation = customerCreation
            self.expand = expand
            self.inactiveMessage = inactiveMessage
            self.invoiceCreation = invoiceCreation
            self.lineItems = lineItems
            self.metadata = metadata
            self.nameCollection = nameCollection
            self.onBehalfOf = onBehalfOf
            self.optionalItems = optionalItems
            self.paymentIntentData = paymentIntentData
            self.paymentMethodCollection = paymentMethodCollection
            self.paymentMethodOptions = paymentMethodOptions
            self.paymentMethodTypes = paymentMethodTypes
            self.phoneNumberCollection = phoneNumberCollection
            self.restrictions = restrictions
            self.shippingAddressCollection = shippingAddressCollection
            self.shippingOptions = shippingOptions
            self.submitType = submitType
            self.subscriptionData = subscriptionData
            self.taxIdCollection = taxIdCollection
            self.transferData = transferData
        }
    }
}

extension StripeContracts6.PaymentLinks {
    public enum Reply {}
}

extension StripeContracts6.PaymentLinks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.PaymentLink]
        public var hasMore: Bool
        public let object: StripeContracts6.PaymentLinks.Reply.List.Object
        public var url: String

        public init(data: [Stripe.PaymentLink], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.PaymentLink], hasMore: Bool, object: StripeContracts6.PaymentLinks.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts6.PaymentLinks.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts6.PaymentLinks.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.PaymentLinks.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.AfterCompletion.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.AfterCompletion {
    @Form(keys: .snake)
    public struct HostedConfirmation: Hashable, Sendable, Form.Coded {
        public var customMessage: String?

        public init(customMessage: String? = nil) {
            self.customMessage = customMessage
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.AfterCompletion {
    @Form(keys: .snake)
    public struct Redirect: Hashable, Sendable, Form.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.AfterCompletion {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hostedConfirmation = "hosted_confirmation"
        case redirect
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.AutomaticTax.Liability.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.AutomaticTax.Liability {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.AutomaticTax {
    @Form(keys: .snake)
    public struct Liability: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts6.PaymentLinks.Request.Create.AutomaticTax.Liability.TypeValue
        public var account: String?

        public init(type: StripeContracts6.PaymentLinks.Request.Create.AutomaticTax.Liability.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.BillingAddressCollection {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.ConsentCollection.PaymentMethodReuseAgreement.Position {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.ConsentCollection.PaymentMethodReuseAgreement {
    public enum Position: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case hidden
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.ConsentCollection.Promotions {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.ConsentCollection.TermsOfService {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.ConsentCollection {
    @Form(keys: .snake)
    public struct PaymentMethodReuseAgreement: Hashable, Sendable, Form.Coded {
        public var position: StripeContracts6.PaymentLinks.Request.Create.ConsentCollection.PaymentMethodReuseAgreement.Position

        public init(position: StripeContracts6.PaymentLinks.Request.Create.ConsentCollection.PaymentMethodReuseAgreement.Position) {
            self.position = position
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.ConsentCollection {
    public enum Promotions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case none
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.ConsentCollection {
    public enum TermsOfService: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case required
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.CustomFields.Dropdown {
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

extension StripeContracts6.PaymentLinks.Request.Create.CustomFields.Label.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.CustomFields.Label {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case custom
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.CustomFields.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.CustomFields {
    @Form(keys: .snake)
    public struct Dropdown: Hashable, Sendable, Form.Coded {
        public var options: [StripeContracts6.PaymentLinks.Request.Create.CustomFields.Dropdown.Options]
        public var defaultValue: String?

        public init(options: [StripeContracts6.PaymentLinks.Request.Create.CustomFields.Dropdown.Options], defaultValue: String? = nil) {
            self.options = options
            self.defaultValue = defaultValue
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.CustomFields {
    @Form(keys: .snake)
    public struct Label: Hashable, Sendable, Form.Coded {
        public var custom: String
        public let type: StripeContracts6.PaymentLinks.Request.Create.CustomFields.Label.TypeValue

        public init(custom: String) {
            self.custom = custom
            self.type = .custom
        }

        private init(custom: String, type: StripeContracts6.PaymentLinks.Request.Create.CustomFields.Label.TypeValue) {
            self.custom = custom
            self.type = type
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.CustomFields {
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

extension StripeContracts6.PaymentLinks.Request.Create.CustomFields {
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

extension StripeContracts6.PaymentLinks.Request.Create.CustomFields {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dropdown
        case numeric
        case text
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.CustomText {
    @Form(keys: .snake)
    public struct AfterSubmit: Hashable, Sendable, Form.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.CustomText {
    @Form(keys: .snake)
    public struct ShippingAddress: Hashable, Sendable, Form.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.CustomText {
    @Form(keys: .snake)
    public struct Submit: Hashable, Sendable, Form.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.CustomText {
    @Form(keys: .snake)
    public struct TermsOfServiceAcceptance: Hashable, Sendable, Form.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.CustomerCreation {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation.InvoiceData.Issuer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation.InvoiceData.Issuer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation.InvoiceData.RenderingOptions.AmountTaxDisplay {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation.InvoiceData.RenderingOptions {
    public enum AmountTaxDisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case excludeTax = "exclude_tax"
        case includeInclusiveTax = "include_inclusive_tax"
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation.InvoiceData {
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

extension StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation.InvoiceData {
    @Form(keys: .snake)
    public struct Issuer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation.InvoiceData.Issuer.TypeValue
        public var account: String?

        public init(type: StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation.InvoiceData.Issuer.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation.InvoiceData {
    @Form(keys: .snake)
    public struct RenderingOptions: Hashable, Sendable, Form.Coded {
        public var amountTaxDisplay: Stripe.Change<StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation.InvoiceData.RenderingOptions.AmountTaxDisplay>?
        public var template: String?

        public init(amountTaxDisplay: Stripe.Change<StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation.InvoiceData.RenderingOptions.AmountTaxDisplay>? = nil, template: String? = nil) {
            self.amountTaxDisplay = amountTaxDisplay
            self.template = template
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation {
    @Form(keys: .snake)
    public struct InvoiceData: Hashable, Sendable, Form.Coded {
        public var accountTaxIds: Stripe.Change<[String]>?
        public var customFields: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation.InvoiceData.CustomFields]>?
        public var description: String?
        public var footer: String?
        public var issuer: StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation.InvoiceData.Issuer?
        public var metadata: Stripe.Change<[String: String]>?
        public var renderingOptions: Stripe.Change<StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation.InvoiceData.RenderingOptions>?

        public init(
            accountTaxIds: Stripe.Change<[String]>? = nil,
            customFields: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation.InvoiceData.CustomFields]>? = nil,
            description: String? = nil,
            footer: String? = nil,
            issuer: StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation.InvoiceData.Issuer? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            renderingOptions: Stripe.Change<StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation.InvoiceData.RenderingOptions>? = nil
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

extension StripeContracts6.PaymentLinks.Request.Create.LineItems.PriceData.ProductData {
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

extension StripeContracts6.PaymentLinks.Request.Create.LineItems.PriceData.Recurring.Interval {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.LineItems.PriceData.Recurring {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.LineItems.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.LineItems.PriceData {
    @Form(keys: .snake)
    public struct ProductData: Hashable, Sendable, Form.Coded {
        public var name: String
        public var description: String?
        public var images: [String]?
        public var metadata: [String: String]?
        public var taxCode: String?
        public var taxDetails: StripeContracts6.PaymentLinks.Request.Create.LineItems.PriceData.ProductData.TaxDetails?
        public var unitLabel: String?

        public init(
            name: String,
            description: String? = nil,
            images: [String]? = nil,
            metadata: [String: String]? = nil,
            taxCode: String? = nil,
            taxDetails: StripeContracts6.PaymentLinks.Request.Create.LineItems.PriceData.ProductData.TaxDetails? = nil,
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

extension StripeContracts6.PaymentLinks.Request.Create.LineItems.PriceData {
    @Form(keys: .snake)
    public struct Recurring: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts6.PaymentLinks.Request.Create.LineItems.PriceData.Recurring.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts6.PaymentLinks.Request.Create.LineItems.PriceData.Recurring.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.LineItems.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.LineItems {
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

extension StripeContracts6.PaymentLinks.Request.Create.LineItems {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String?
        public var productData: StripeContracts6.PaymentLinks.Request.Create.LineItems.PriceData.ProductData?
        public var recurring: StripeContracts6.PaymentLinks.Request.Create.LineItems.PriceData.Recurring?
        public var taxBehavior: StripeContracts6.PaymentLinks.Request.Create.LineItems.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String? = nil,
            productData: StripeContracts6.PaymentLinks.Request.Create.LineItems.PriceData.ProductData? = nil,
            recurring: StripeContracts6.PaymentLinks.Request.Create.LineItems.PriceData.Recurring? = nil,
            taxBehavior: StripeContracts6.PaymentLinks.Request.Create.LineItems.PriceData.TaxBehavior? = nil,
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

extension StripeContracts6.PaymentLinks.Request.Create.NameCollection {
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

extension StripeContracts6.PaymentLinks.Request.Create.NameCollection {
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

extension StripeContracts6.PaymentLinks.Request.Create.OptionalItems {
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

extension StripeContracts6.PaymentLinks.Request.Create.PaymentIntentData.CaptureMethod {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.PaymentIntentData.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.PaymentIntentData {
    public enum CaptureMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case automaticAsync = "automatic_async"
        case manual
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.PaymentIntentData {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.PaymentMethodCollection {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.PaymentMethodOptions.Card.Restrictions.BrandsBlocked {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.PaymentMethodOptions.Card.Restrictions {
    public enum BrandsBlocked: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case americanExpress = "american_express"
        case discoverGlobalNetwork = "discover_global_network"
        case mastercard
        case visa
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct Restrictions: Hashable, Sendable, Form.Coded {
        public var brandsBlocked: [StripeContracts6.PaymentLinks.Request.Create.PaymentMethodOptions.Card.Restrictions.BrandsBlocked]?

        public init(brandsBlocked: [StripeContracts6.PaymentLinks.Request.Create.PaymentMethodOptions.Card.Restrictions.BrandsBlocked]? = nil) {
            self.brandsBlocked = brandsBlocked
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var restrictions: StripeContracts6.PaymentLinks.Request.Create.PaymentMethodOptions.Card.Restrictions?

        public init(restrictions: StripeContracts6.PaymentLinks.Request.Create.PaymentMethodOptions.Card.Restrictions? = nil) {
            self.restrictions = restrictions
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.PaymentMethodTypes {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.Restrictions {
    @Form(keys: .snake)
    public struct CompletedSessions: Hashable, Sendable, Form.Coded {
        public var limit: Int64

        public init(limit: Int64) {
            self.limit = limit
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.ShippingAddressCollection.AllowedCountries {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.ShippingAddressCollection {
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

extension StripeContracts6.PaymentLinks.Request.Create.SubmitType {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.InvoiceSettings.Issuer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.InvoiceSettings.Issuer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.InvoiceSettings {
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

extension StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.InvoiceSettings {
    @Form(keys: .snake)
    public struct Issuer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.InvoiceSettings.Issuer.TypeValue
        public var account: String?

        public init(type: StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.InvoiceSettings.Issuer.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.TrialSettings.EndBehavior.MissingPaymentMethod {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.TrialSettings.EndBehavior {
    public enum MissingPaymentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cancel
        case createInvoice = "create_invoice"
        case pause
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.TrialSettings {
    @Form(keys: .snake)
    public struct EndBehavior: Hashable, Sendable, Form.Coded {
        public var missingPaymentMethod: StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.TrialSettings.EndBehavior.MissingPaymentMethod

        public init(missingPaymentMethod: StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.TrialSettings.EndBehavior.MissingPaymentMethod) {
            self.missingPaymentMethod = missingPaymentMethod
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.SubscriptionData {
    @Form(keys: .snake)
    public struct InvoiceSettings: Hashable, Sendable, Form.Coded {
        public var accountTaxIds: Stripe.Change<[String]>?
        public var customFields: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.InvoiceSettings.CustomFields]>?
        public var description: String?
        public var footer: String?
        public var issuer: StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.InvoiceSettings.Issuer?

        public init(
            accountTaxIds: Stripe.Change<[String]>? = nil,
            customFields: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.InvoiceSettings.CustomFields]>? = nil,
            description: String? = nil,
            footer: String? = nil,
            issuer: StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.InvoiceSettings.Issuer? = nil
        ) {
            self.accountTaxIds = accountTaxIds
            self.customFields = customFields
            self.description = description
            self.footer = footer
            self.issuer = issuer
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.SubscriptionData {
    @Form(keys: .snake)
    public struct TrialSettings: Hashable, Sendable, Form.Coded {
        public var endBehavior: StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.TrialSettings.EndBehavior

        public init(endBehavior: StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.TrialSettings.EndBehavior) {
            self.endBehavior = endBehavior
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create.TaxIdCollection.Required {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Create.TaxIdCollection {
    public enum Required: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ifSupported = "if_supported"
        case never
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    @Form(keys: .snake)
    public struct AfterCompletion: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts6.PaymentLinks.Request.Create.AfterCompletion.TypeValue
        public var hostedConfirmation: StripeContracts6.PaymentLinks.Request.Create.AfterCompletion.HostedConfirmation?
        public var redirect: StripeContracts6.PaymentLinks.Request.Create.AfterCompletion.Redirect?

        public init(
            type: StripeContracts6.PaymentLinks.Request.Create.AfterCompletion.TypeValue,
            hostedConfirmation: StripeContracts6.PaymentLinks.Request.Create.AfterCompletion.HostedConfirmation? = nil,
            redirect: StripeContracts6.PaymentLinks.Request.Create.AfterCompletion.Redirect? = nil
        ) {
            self.type = type
            self.hostedConfirmation = hostedConfirmation
            self.redirect = redirect
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    @Form(keys: .snake)
    public struct AutomaticTax: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var liability: StripeContracts6.PaymentLinks.Request.Create.AutomaticTax.Liability?

        public init(enabled: Bool, liability: StripeContracts6.PaymentLinks.Request.Create.AutomaticTax.Liability? = nil) {
            self.enabled = enabled
            self.liability = liability
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    public enum BillingAddressCollection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case required
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    @Form(keys: .snake)
    public struct ConsentCollection: Hashable, Sendable, Form.Coded {
        public var paymentMethodReuseAgreement: StripeContracts6.PaymentLinks.Request.Create.ConsentCollection.PaymentMethodReuseAgreement?
        public var promotions: StripeContracts6.PaymentLinks.Request.Create.ConsentCollection.Promotions?
        public var termsOfService: StripeContracts6.PaymentLinks.Request.Create.ConsentCollection.TermsOfService?

        public init(
            paymentMethodReuseAgreement: StripeContracts6.PaymentLinks.Request.Create.ConsentCollection.PaymentMethodReuseAgreement? = nil,
            promotions: StripeContracts6.PaymentLinks.Request.Create.ConsentCollection.Promotions? = nil,
            termsOfService: StripeContracts6.PaymentLinks.Request.Create.ConsentCollection.TermsOfService? = nil
        ) {
            self.paymentMethodReuseAgreement = paymentMethodReuseAgreement
            self.promotions = promotions
            self.termsOfService = termsOfService
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    @Form(keys: .snake)
    public struct CustomFields: Hashable, Sendable, Form.Coded {
        public var key: String
        public var label: StripeContracts6.PaymentLinks.Request.Create.CustomFields.Label
        public var type: StripeContracts6.PaymentLinks.Request.Create.CustomFields.TypeValue
        public var dropdown: StripeContracts6.PaymentLinks.Request.Create.CustomFields.Dropdown?
        public var numeric: StripeContracts6.PaymentLinks.Request.Create.CustomFields.Numeric?
        public var optional: Bool?
        public var text: StripeContracts6.PaymentLinks.Request.Create.CustomFields.Text?

        public init(
            key: String,
            label: StripeContracts6.PaymentLinks.Request.Create.CustomFields.Label,
            type: StripeContracts6.PaymentLinks.Request.Create.CustomFields.TypeValue,
            dropdown: StripeContracts6.PaymentLinks.Request.Create.CustomFields.Dropdown? = nil,
            numeric: StripeContracts6.PaymentLinks.Request.Create.CustomFields.Numeric? = nil,
            optional: Bool? = nil,
            text: StripeContracts6.PaymentLinks.Request.Create.CustomFields.Text? = nil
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

extension StripeContracts6.PaymentLinks.Request.Create {
    @Form(keys: .snake)
    public struct CustomText: Hashable, Sendable, Form.Coded {
        public var afterSubmit: Stripe.Change<StripeContracts6.PaymentLinks.Request.Create.CustomText.AfterSubmit>?
        public var shippingAddress: Stripe.Change<StripeContracts6.PaymentLinks.Request.Create.CustomText.ShippingAddress>?
        public var submit: Stripe.Change<StripeContracts6.PaymentLinks.Request.Create.CustomText.Submit>?
        public var termsOfServiceAcceptance: Stripe.Change<StripeContracts6.PaymentLinks.Request.Create.CustomText.TermsOfServiceAcceptance>?

        public init(
            afterSubmit: Stripe.Change<StripeContracts6.PaymentLinks.Request.Create.CustomText.AfterSubmit>? = nil,
            shippingAddress: Stripe.Change<StripeContracts6.PaymentLinks.Request.Create.CustomText.ShippingAddress>? = nil,
            submit: Stripe.Change<StripeContracts6.PaymentLinks.Request.Create.CustomText.Submit>? = nil,
            termsOfServiceAcceptance: Stripe.Change<StripeContracts6.PaymentLinks.Request.Create.CustomText.TermsOfServiceAcceptance>? = nil
        ) {
            self.afterSubmit = afterSubmit
            self.shippingAddress = shippingAddress
            self.submit = submit
            self.termsOfServiceAcceptance = termsOfServiceAcceptance
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    public enum CustomerCreation: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case ifRequired = "if_required"
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    @Form(keys: .snake)
    public struct InvoiceCreation: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var invoiceData: StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation.InvoiceData?

        public init(enabled: Bool, invoiceData: StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation.InvoiceData? = nil) {
            self.enabled = enabled
            self.invoiceData = invoiceData
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    @Form(keys: .snake)
    public struct LineItems: Hashable, Sendable, Form.Coded {
        public var quantity: Int64
        public var adjustableQuantity: StripeContracts6.PaymentLinks.Request.Create.LineItems.AdjustableQuantity?
        public var price: String?
        public var priceData: StripeContracts6.PaymentLinks.Request.Create.LineItems.PriceData?

        public init(
            quantity: Int64,
            adjustableQuantity: StripeContracts6.PaymentLinks.Request.Create.LineItems.AdjustableQuantity? = nil,
            price: String? = nil,
            priceData: StripeContracts6.PaymentLinks.Request.Create.LineItems.PriceData? = nil
        ) {
            self.quantity = quantity
            self.adjustableQuantity = adjustableQuantity
            self.price = price
            self.priceData = priceData
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    @Form(keys: .snake)
    public struct ManagedPayments: Hashable, Sendable, Form.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    @Form(keys: .snake)
    public struct NameCollection: Hashable, Sendable, Form.Coded {
        public var business: StripeContracts6.PaymentLinks.Request.Create.NameCollection.Business?
        public var individual: StripeContracts6.PaymentLinks.Request.Create.NameCollection.Individual?

        public init(business: StripeContracts6.PaymentLinks.Request.Create.NameCollection.Business? = nil, individual: StripeContracts6.PaymentLinks.Request.Create.NameCollection.Individual? = nil) {
            self.business = business
            self.individual = individual
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    @Form(keys: .snake)
    public struct OptionalItems: Hashable, Sendable, Form.Coded {
        public var price: String
        public var quantity: Int64
        public var adjustableQuantity: StripeContracts6.PaymentLinks.Request.Create.OptionalItems.AdjustableQuantity?

        public init(price: String, quantity: Int64, adjustableQuantity: StripeContracts6.PaymentLinks.Request.Create.OptionalItems.AdjustableQuantity? = nil) {
            self.price = price
            self.quantity = quantity
            self.adjustableQuantity = adjustableQuantity
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    @Form(keys: .snake)
    public struct PaymentIntentData: Hashable, Sendable, Form.Coded {
        public var captureMethod: Stripe.Change<StripeContracts6.PaymentLinks.Request.Create.PaymentIntentData.CaptureMethod>?
        public var description: String?
        public var metadata: [String: String]?
        public var setupFutureUsage: StripeContracts6.PaymentLinks.Request.Create.PaymentIntentData.SetupFutureUsage?
        public var statementDescriptor: String?
        public var statementDescriptorSuffix: String?
        public var transferGroup: String?

        public init(
            captureMethod: Stripe.Change<StripeContracts6.PaymentLinks.Request.Create.PaymentIntentData.CaptureMethod>? = nil,
            description: String? = nil,
            metadata: [String: String]? = nil,
            setupFutureUsage: StripeContracts6.PaymentLinks.Request.Create.PaymentIntentData.SetupFutureUsage? = nil,
            statementDescriptor: String? = nil,
            statementDescriptorSuffix: String? = nil,
            transferGroup: String? = nil
        ) {
            self.captureMethod = captureMethod
            self.description = description
            self.metadata = metadata
            self.setupFutureUsage = setupFutureUsage
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.transferGroup = transferGroup
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    public enum PaymentMethodCollection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case ifRequired = "if_required"
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    @Form(keys: .snake)
    public struct PaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var card: StripeContracts6.PaymentLinks.Request.Create.PaymentMethodOptions.Card?

        public init(card: StripeContracts6.PaymentLinks.Request.Create.PaymentMethodOptions.Card? = nil) {
            self.card = card
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    public enum PaymentMethodTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case affirm
        case afterpayClearpay = "afterpay_clearpay"
        case alipay
        case alma
        case auBecsDebit = "au_becs_debit"
        case bacsDebit = "bacs_debit"
        case bancontact
        case billie
        case bizum
        case blik
        case boleto
        case card
        case cashapp
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case klarna
        case konbini
        case link
        case mbWay = "mb_way"
        case mobilepay
        case multibanco
        case oxxo
        case p24
        case payByBank = "pay_by_bank"
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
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

extension StripeContracts6.PaymentLinks.Request.Create {
    @Form(keys: .snake)
    public struct PhoneNumberCollection: Hashable, Sendable, Form.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    @Form(keys: .snake)
    public struct Restrictions: Hashable, Sendable, Form.Coded {
        public var completedSessions: StripeContracts6.PaymentLinks.Request.Create.Restrictions.CompletedSessions

        public init(completedSessions: StripeContracts6.PaymentLinks.Request.Create.Restrictions.CompletedSessions) {
            self.completedSessions = completedSessions
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    @Form(keys: .snake)
    public struct ShippingAddressCollection: Hashable, Sendable, Form.Coded {
        public var allowedCountries: [StripeContracts6.PaymentLinks.Request.Create.ShippingAddressCollection.AllowedCountries]

        public init(allowedCountries: [StripeContracts6.PaymentLinks.Request.Create.ShippingAddressCollection.AllowedCountries]) {
            self.allowedCountries = allowedCountries
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    @Form(keys: .snake)
    public struct ShippingOptions: Hashable, Sendable, Form.Coded {
        public var shippingRate: String?

        public init(shippingRate: String? = nil) {
            self.shippingRate = shippingRate
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    public enum SubmitType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case book
        case donate
        case pay
        case subscribe
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    @Form(keys: .snake)
    public struct SubscriptionData: Hashable, Sendable, Form.Coded {
        public var description: String?
        public var invoiceSettings: StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.InvoiceSettings?
        public var metadata: [String: String]?
        public var trialPeriodDays: Int64?
        public var trialSettings: StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.TrialSettings?

        public init(
            description: String? = nil,
            invoiceSettings: StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.InvoiceSettings? = nil,
            metadata: [String: String]? = nil,
            trialPeriodDays: Int64? = nil,
            trialSettings: StripeContracts6.PaymentLinks.Request.Create.SubscriptionData.TrialSettings? = nil
        ) {
            self.description = description
            self.invoiceSettings = invoiceSettings
            self.metadata = metadata
            self.trialPeriodDays = trialPeriodDays
            self.trialSettings = trialSettings
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
    @Form(keys: .snake)
    public struct TaxIdCollection: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var required: StripeContracts6.PaymentLinks.Request.Create.TaxIdCollection.Required?

        public init(enabled: Bool, required: StripeContracts6.PaymentLinks.Request.Create.TaxIdCollection.Required? = nil) {
            self.enabled = enabled
            self.required = required
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Create {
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

extension StripeContracts6.PaymentLinks.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.PaymentLinks.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.AfterCompletion.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.AfterCompletion {
    @Form(keys: .snake)
    public struct HostedConfirmation: Hashable, Sendable, Form.Coded {
        public var customMessage: String?

        public init(customMessage: String? = nil) {
            self.customMessage = customMessage
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.AfterCompletion {
    @Form(keys: .snake)
    public struct Redirect: Hashable, Sendable, Form.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.AfterCompletion {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hostedConfirmation = "hosted_confirmation"
        case redirect
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.AutomaticTax.Liability.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.AutomaticTax.Liability {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.AutomaticTax {
    @Form(keys: .snake)
    public struct Liability: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts6.PaymentLinks.Request.Update.AutomaticTax.Liability.TypeValue
        public var account: String?

        public init(type: StripeContracts6.PaymentLinks.Request.Update.AutomaticTax.Liability.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.BillingAddressCollection {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.ConsentCollection.PaymentMethodReuseAgreement.Position {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.ConsentCollection.PaymentMethodReuseAgreement {
    public enum Position: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case hidden
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.ConsentCollection.Promotions {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.ConsentCollection.TermsOfService {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.ConsentCollection {
    @Form(keys: .snake)
    public struct PaymentMethodReuseAgreement: Hashable, Sendable, Form.Coded {
        public var position: StripeContracts6.PaymentLinks.Request.Update.ConsentCollection.PaymentMethodReuseAgreement.Position

        public init(position: StripeContracts6.PaymentLinks.Request.Update.ConsentCollection.PaymentMethodReuseAgreement.Position) {
            self.position = position
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.ConsentCollection {
    public enum Promotions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case none
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.ConsentCollection {
    public enum TermsOfService: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case required
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.CustomFields.Dropdown {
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

extension StripeContracts6.PaymentLinks.Request.Update.CustomFields.Label.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.CustomFields.Label {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case custom
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.CustomFields.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.CustomFields {
    @Form(keys: .snake)
    public struct Dropdown: Hashable, Sendable, Form.Coded {
        public var options: [StripeContracts6.PaymentLinks.Request.Update.CustomFields.Dropdown.Options]
        public var defaultValue: String?

        public init(options: [StripeContracts6.PaymentLinks.Request.Update.CustomFields.Dropdown.Options], defaultValue: String? = nil) {
            self.options = options
            self.defaultValue = defaultValue
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.CustomFields {
    @Form(keys: .snake)
    public struct Label: Hashable, Sendable, Form.Coded {
        public var custom: String
        public let type: StripeContracts6.PaymentLinks.Request.Update.CustomFields.Label.TypeValue

        public init(custom: String) {
            self.custom = custom
            self.type = .custom
        }

        private init(custom: String, type: StripeContracts6.PaymentLinks.Request.Update.CustomFields.Label.TypeValue) {
            self.custom = custom
            self.type = type
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.CustomFields {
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

extension StripeContracts6.PaymentLinks.Request.Update.CustomFields {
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

extension StripeContracts6.PaymentLinks.Request.Update.CustomFields {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dropdown
        case numeric
        case text
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.CustomText {
    @Form(keys: .snake)
    public struct AfterSubmit: Hashable, Sendable, Form.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.CustomText {
    @Form(keys: .snake)
    public struct ShippingAddress: Hashable, Sendable, Form.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.CustomText {
    @Form(keys: .snake)
    public struct Submit: Hashable, Sendable, Form.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.CustomText {
    @Form(keys: .snake)
    public struct TermsOfServiceAcceptance: Hashable, Sendable, Form.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.CustomerCreation {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation.InvoiceData.Issuer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation.InvoiceData.Issuer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation.InvoiceData.RenderingOptions.AmountTaxDisplay {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation.InvoiceData.RenderingOptions {
    public enum AmountTaxDisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case excludeTax = "exclude_tax"
        case includeInclusiveTax = "include_inclusive_tax"
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation.InvoiceData {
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

extension StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation.InvoiceData {
    @Form(keys: .snake)
    public struct Issuer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation.InvoiceData.Issuer.TypeValue
        public var account: String?

        public init(type: StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation.InvoiceData.Issuer.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation.InvoiceData {
    @Form(keys: .snake)
    public struct RenderingOptions: Hashable, Sendable, Form.Coded {
        public var amountTaxDisplay: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation.InvoiceData.RenderingOptions.AmountTaxDisplay>?
        public var template: String?

        public init(amountTaxDisplay: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation.InvoiceData.RenderingOptions.AmountTaxDisplay>? = nil, template: String? = nil) {
            self.amountTaxDisplay = amountTaxDisplay
            self.template = template
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation {
    @Form(keys: .snake)
    public struct InvoiceData: Hashable, Sendable, Form.Coded {
        public var accountTaxIds: Stripe.Change<[String]>?
        public var customFields: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation.InvoiceData.CustomFields]>?
        public var description: String?
        public var footer: String?
        public var issuer: StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation.InvoiceData.Issuer?
        public var metadata: Stripe.Change<[String: String]>?
        public var renderingOptions: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation.InvoiceData.RenderingOptions>?

        public init(
            accountTaxIds: Stripe.Change<[String]>? = nil,
            customFields: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation.InvoiceData.CustomFields]>? = nil,
            description: String? = nil,
            footer: String? = nil,
            issuer: StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation.InvoiceData.Issuer? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            renderingOptions: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation.InvoiceData.RenderingOptions>? = nil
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

extension StripeContracts6.PaymentLinks.Request.Update.LineItems {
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

extension StripeContracts6.PaymentLinks.Request.Update.NameCollection {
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

extension StripeContracts6.PaymentLinks.Request.Update.NameCollection {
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

extension StripeContracts6.PaymentLinks.Request.Update.OptionalItems {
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

extension StripeContracts6.PaymentLinks.Request.Update.PaymentIntentData.CaptureMethod {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.PaymentIntentData.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.PaymentIntentData {
    public enum CaptureMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case automaticAsync = "automatic_async"
        case manual
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.PaymentIntentData {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.PaymentMethodCollection {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.PaymentMethodOptions.Card.Restrictions.BrandsBlocked {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.PaymentMethodOptions.Card.Restrictions {
    public enum BrandsBlocked: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case americanExpress = "american_express"
        case discoverGlobalNetwork = "discover_global_network"
        case mastercard
        case visa
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct Restrictions: Hashable, Sendable, Form.Coded {
        public var brandsBlocked: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Update.PaymentMethodOptions.Card.Restrictions.BrandsBlocked]>?

        public init(brandsBlocked: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Update.PaymentMethodOptions.Card.Restrictions.BrandsBlocked]>? = nil) {
            self.brandsBlocked = brandsBlocked
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var restrictions: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.PaymentMethodOptions.Card.Restrictions>?

        public init(restrictions: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.PaymentMethodOptions.Card.Restrictions>? = nil) {
            self.restrictions = restrictions
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.PaymentMethodTypes {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.Restrictions {
    @Form(keys: .snake)
    public struct CompletedSessions: Hashable, Sendable, Form.Coded {
        public var limit: Int64

        public init(limit: Int64) {
            self.limit = limit
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.ShippingAddressCollection.AllowedCountries {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.ShippingAddressCollection {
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

extension StripeContracts6.PaymentLinks.Request.Update.SubmitType {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.InvoiceSettings.Issuer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.InvoiceSettings.Issuer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.InvoiceSettings {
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

extension StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.InvoiceSettings {
    @Form(keys: .snake)
    public struct Issuer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.InvoiceSettings.Issuer.TypeValue
        public var account: String?

        public init(type: StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.InvoiceSettings.Issuer.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.TrialSettings.EndBehavior.MissingPaymentMethod {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.TrialSettings.EndBehavior {
    public enum MissingPaymentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cancel
        case createInvoice = "create_invoice"
        case pause
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.TrialSettings {
    @Form(keys: .snake)
    public struct EndBehavior: Hashable, Sendable, Form.Coded {
        public var missingPaymentMethod: StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.TrialSettings.EndBehavior.MissingPaymentMethod

        public init(missingPaymentMethod: StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.TrialSettings.EndBehavior.MissingPaymentMethod) {
            self.missingPaymentMethod = missingPaymentMethod
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.SubscriptionData {
    @Form(keys: .snake)
    public struct InvoiceSettings: Hashable, Sendable, Form.Coded {
        public var accountTaxIds: Stripe.Change<[String]>?
        public var customFields: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.InvoiceSettings.CustomFields]>?
        public var description: String?
        public var footer: String?
        public var issuer: StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.InvoiceSettings.Issuer?

        public init(
            accountTaxIds: Stripe.Change<[String]>? = nil,
            customFields: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.InvoiceSettings.CustomFields]>? = nil,
            description: String? = nil,
            footer: String? = nil,
            issuer: StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.InvoiceSettings.Issuer? = nil
        ) {
            self.accountTaxIds = accountTaxIds
            self.customFields = customFields
            self.description = description
            self.footer = footer
            self.issuer = issuer
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.SubscriptionData {
    @Form(keys: .snake)
    public struct TrialSettings: Hashable, Sendable, Form.Coded {
        public var endBehavior: StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.TrialSettings.EndBehavior

        public init(endBehavior: StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.TrialSettings.EndBehavior) {
            self.endBehavior = endBehavior
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update.TaxIdCollection.Required {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentLinks.Request.Update.TaxIdCollection {
    public enum Required: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ifSupported = "if_supported"
        case never
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    @Form(keys: .snake)
    public struct AfterCompletion: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts6.PaymentLinks.Request.Update.AfterCompletion.TypeValue
        public var hostedConfirmation: StripeContracts6.PaymentLinks.Request.Update.AfterCompletion.HostedConfirmation?
        public var redirect: StripeContracts6.PaymentLinks.Request.Update.AfterCompletion.Redirect?

        public init(
            type: StripeContracts6.PaymentLinks.Request.Update.AfterCompletion.TypeValue,
            hostedConfirmation: StripeContracts6.PaymentLinks.Request.Update.AfterCompletion.HostedConfirmation? = nil,
            redirect: StripeContracts6.PaymentLinks.Request.Update.AfterCompletion.Redirect? = nil
        ) {
            self.type = type
            self.hostedConfirmation = hostedConfirmation
            self.redirect = redirect
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    @Form(keys: .snake)
    public struct AutomaticTax: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var liability: StripeContracts6.PaymentLinks.Request.Update.AutomaticTax.Liability?

        public init(enabled: Bool, liability: StripeContracts6.PaymentLinks.Request.Update.AutomaticTax.Liability? = nil) {
            self.enabled = enabled
            self.liability = liability
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    public enum BillingAddressCollection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case required
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    @Form(keys: .snake)
    public struct ConsentCollection: Hashable, Sendable, Form.Coded {
        public var paymentMethodReuseAgreement: StripeContracts6.PaymentLinks.Request.Update.ConsentCollection.PaymentMethodReuseAgreement?
        public var promotions: StripeContracts6.PaymentLinks.Request.Update.ConsentCollection.Promotions?
        public var termsOfService: StripeContracts6.PaymentLinks.Request.Update.ConsentCollection.TermsOfService?

        public init(
            paymentMethodReuseAgreement: StripeContracts6.PaymentLinks.Request.Update.ConsentCollection.PaymentMethodReuseAgreement? = nil,
            promotions: StripeContracts6.PaymentLinks.Request.Update.ConsentCollection.Promotions? = nil,
            termsOfService: StripeContracts6.PaymentLinks.Request.Update.ConsentCollection.TermsOfService? = nil
        ) {
            self.paymentMethodReuseAgreement = paymentMethodReuseAgreement
            self.promotions = promotions
            self.termsOfService = termsOfService
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    @Form(keys: .snake)
    public struct CustomFields: Hashable, Sendable, Form.Coded {
        public var key: String
        public var label: StripeContracts6.PaymentLinks.Request.Update.CustomFields.Label
        public var type: StripeContracts6.PaymentLinks.Request.Update.CustomFields.TypeValue
        public var dropdown: StripeContracts6.PaymentLinks.Request.Update.CustomFields.Dropdown?
        public var numeric: StripeContracts6.PaymentLinks.Request.Update.CustomFields.Numeric?
        public var optional: Bool?
        public var text: StripeContracts6.PaymentLinks.Request.Update.CustomFields.Text?

        public init(
            key: String,
            label: StripeContracts6.PaymentLinks.Request.Update.CustomFields.Label,
            type: StripeContracts6.PaymentLinks.Request.Update.CustomFields.TypeValue,
            dropdown: StripeContracts6.PaymentLinks.Request.Update.CustomFields.Dropdown? = nil,
            numeric: StripeContracts6.PaymentLinks.Request.Update.CustomFields.Numeric? = nil,
            optional: Bool? = nil,
            text: StripeContracts6.PaymentLinks.Request.Update.CustomFields.Text? = nil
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

extension StripeContracts6.PaymentLinks.Request.Update {
    @Form(keys: .snake)
    public struct CustomText: Hashable, Sendable, Form.Coded {
        public var afterSubmit: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.CustomText.AfterSubmit>?
        public var shippingAddress: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.CustomText.ShippingAddress>?
        public var submit: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.CustomText.Submit>?
        public var termsOfServiceAcceptance: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.CustomText.TermsOfServiceAcceptance>?

        public init(
            afterSubmit: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.CustomText.AfterSubmit>? = nil,
            shippingAddress: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.CustomText.ShippingAddress>? = nil,
            submit: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.CustomText.Submit>? = nil,
            termsOfServiceAcceptance: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.CustomText.TermsOfServiceAcceptance>? = nil
        ) {
            self.afterSubmit = afterSubmit
            self.shippingAddress = shippingAddress
            self.submit = submit
            self.termsOfServiceAcceptance = termsOfServiceAcceptance
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    public enum CustomerCreation: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case ifRequired = "if_required"
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    @Form(keys: .snake)
    public struct InvoiceCreation: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var invoiceData: StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation.InvoiceData?

        public init(enabled: Bool, invoiceData: StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation.InvoiceData? = nil) {
            self.enabled = enabled
            self.invoiceData = invoiceData
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    @Form(keys: .snake)
    public struct LineItems: Hashable, Sendable, Form.Coded {
        public var id: String
        public var adjustableQuantity: StripeContracts6.PaymentLinks.Request.Update.LineItems.AdjustableQuantity?
        public var quantity: Int64?

        public init(id: String, adjustableQuantity: StripeContracts6.PaymentLinks.Request.Update.LineItems.AdjustableQuantity? = nil, quantity: Int64? = nil) {
            self.id = id
            self.adjustableQuantity = adjustableQuantity
            self.quantity = quantity
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    @Form(keys: .snake)
    public struct NameCollection: Hashable, Sendable, Form.Coded {
        public var business: StripeContracts6.PaymentLinks.Request.Update.NameCollection.Business?
        public var individual: StripeContracts6.PaymentLinks.Request.Update.NameCollection.Individual?

        public init(business: StripeContracts6.PaymentLinks.Request.Update.NameCollection.Business? = nil, individual: StripeContracts6.PaymentLinks.Request.Update.NameCollection.Individual? = nil) {
            self.business = business
            self.individual = individual
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    @Form(keys: .snake)
    public struct OptionalItems: Hashable, Sendable, Form.Coded {
        public var price: String
        public var quantity: Int64
        public var adjustableQuantity: StripeContracts6.PaymentLinks.Request.Update.OptionalItems.AdjustableQuantity?

        public init(price: String, quantity: Int64, adjustableQuantity: StripeContracts6.PaymentLinks.Request.Update.OptionalItems.AdjustableQuantity? = nil) {
            self.price = price
            self.quantity = quantity
            self.adjustableQuantity = adjustableQuantity
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    @Form(keys: .snake)
    public struct PaymentIntentData: Hashable, Sendable, Form.Coded {
        public var captureMethod: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.PaymentIntentData.CaptureMethod>?
        public var description: Stripe.Change<String>?
        public var metadata: Stripe.Change<[String: String]>?
        public var setupFutureUsage: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.PaymentIntentData.SetupFutureUsage>?
        public var statementDescriptor: Stripe.Change<String>?
        public var statementDescriptorSuffix: Stripe.Change<String>?
        public var transferGroup: Stripe.Change<String>?

        public init(
            captureMethod: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.PaymentIntentData.CaptureMethod>? = nil,
            description: Stripe.Change<String>? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.PaymentIntentData.SetupFutureUsage>? = nil,
            statementDescriptor: Stripe.Change<String>? = nil,
            statementDescriptorSuffix: Stripe.Change<String>? = nil,
            transferGroup: Stripe.Change<String>? = nil
        ) {
            self.captureMethod = captureMethod
            self.description = description
            self.metadata = metadata
            self.setupFutureUsage = setupFutureUsage
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.transferGroup = transferGroup
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    public enum PaymentMethodCollection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case ifRequired = "if_required"
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    @Form(keys: .snake)
    public struct PaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var card: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.PaymentMethodOptions.Card>?

        public init(card: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.PaymentMethodOptions.Card>? = nil) {
            self.card = card
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    public enum PaymentMethodTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case affirm
        case afterpayClearpay = "afterpay_clearpay"
        case alipay
        case alma
        case auBecsDebit = "au_becs_debit"
        case bacsDebit = "bacs_debit"
        case bancontact
        case billie
        case bizum
        case blik
        case boleto
        case card
        case cashapp
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case klarna
        case konbini
        case link
        case mbWay = "mb_way"
        case mobilepay
        case multibanco
        case oxxo
        case p24
        case payByBank = "pay_by_bank"
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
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

extension StripeContracts6.PaymentLinks.Request.Update {
    @Form(keys: .snake)
    public struct PhoneNumberCollection: Hashable, Sendable, Form.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    @Form(keys: .snake)
    public struct Restrictions: Hashable, Sendable, Form.Coded {
        public var completedSessions: StripeContracts6.PaymentLinks.Request.Update.Restrictions.CompletedSessions

        public init(completedSessions: StripeContracts6.PaymentLinks.Request.Update.Restrictions.CompletedSessions) {
            self.completedSessions = completedSessions
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    @Form(keys: .snake)
    public struct ShippingAddressCollection: Hashable, Sendable, Form.Coded {
        public var allowedCountries: [StripeContracts6.PaymentLinks.Request.Update.ShippingAddressCollection.AllowedCountries]

        public init(allowedCountries: [StripeContracts6.PaymentLinks.Request.Update.ShippingAddressCollection.AllowedCountries]) {
            self.allowedCountries = allowedCountries
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    @Form(keys: .snake)
    public struct ShippingOptions: Hashable, Sendable, Form.Coded {
        public var shippingRate: String?

        public init(shippingRate: String? = nil) {
            self.shippingRate = shippingRate
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    public enum SubmitType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case book
        case donate
        case pay
        case subscribe
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    @Form(keys: .snake)
    public struct SubscriptionData: Hashable, Sendable, Form.Coded {
        public var invoiceSettings: StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.InvoiceSettings?
        public var metadata: Stripe.Change<[String: String]>?
        public var trialPeriodDays: Stripe.Change<Int64>?
        public var trialSettings: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.TrialSettings>?

        public init(
            invoiceSettings: StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.InvoiceSettings? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            trialPeriodDays: Stripe.Change<Int64>? = nil,
            trialSettings: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.SubscriptionData.TrialSettings>? = nil
        ) {
            self.invoiceSettings = invoiceSettings
            self.metadata = metadata
            self.trialPeriodDays = trialPeriodDays
            self.trialSettings = trialSettings
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    @Form(keys: .snake)
    public struct TaxIdCollection: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var required: StripeContracts6.PaymentLinks.Request.Update.TaxIdCollection.Required?

        public init(enabled: Bool, required: StripeContracts6.PaymentLinks.Request.Update.TaxIdCollection.Required? = nil) {
            self.enabled = enabled
            self.required = required
        }
    }
}

extension StripeContracts6.PaymentLinks.Request.Update {
    @Form(keys: .snake)
    public struct TransferData: Hashable, Sendable, Form.Coded {
        public var destination: String
        public var amount: Stripe.Change<Int64>?

        public init(destination: String, amount: Stripe.Change<Int64>? = nil) {
            self.destination = destination
            self.amount = amount
        }
    }
}
