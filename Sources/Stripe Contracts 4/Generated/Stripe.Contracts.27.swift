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
public import Stripe_Types_1
public import Stripe_Types_7

extension StripeContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoices: Invoices.Interface, Sendable {
        public protocol Interface {
            var createPreview: StripeContracts4.Invoices.CreatePreview { get }
            var search: StripeContracts4.Invoices.Search { get }
            var lines: StripeContracts4.Invoices.Lines { get }
            func list(_ query: StripeContracts4.Invoices.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts4.Invoices.Reply.List
            func create(_ headers: StripeContracts4.Invoices.Request.CreateHeaders, _ request: StripeContracts4.Invoices.Request.Create) async throws(Stripe.Failure) -> Stripe.Invoice
            func get(invoice: String, _ query: StripeContracts4.Invoices.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Invoice
            func update(invoice: String, _ headers: StripeContracts4.Invoices.Request.UpdateHeaders, _ request: StripeContracts4.Invoices.Request.Update) async throws(Stripe.Failure) -> Stripe.Invoice
            func delete(invoice: String) async throws(Stripe.Failure) -> Stripe.DeletedInvoice
            func addLines(
                invoice: String,
                _ headers: StripeContracts4.Invoices.Request.AddLinesHeaders,
                _ request: StripeContracts4.Invoices.Request.AddLines
            ) async throws(Stripe.Failure) -> Stripe.Invoice
            func attachPayment(
                invoice: String,
                _ headers: StripeContracts4.Invoices.Request.AttachPaymentHeaders,
                _ request: StripeContracts4.Invoices.Request.AttachPayment
            ) async throws(Stripe.Failure) -> Stripe.Invoice
            func finalize(
                invoice: String,
                _ headers: StripeContracts4.Invoices.Request.FinalizeHeaders,
                _ request: StripeContracts4.Invoices.Request.Finalize
            ) async throws(Stripe.Failure) -> Stripe.Invoice
            func markUncollectible(
                invoice: String,
                _ headers: StripeContracts4.Invoices.Request.MarkUncollectibleHeaders,
                _ request: StripeContracts4.Invoices.Request.MarkUncollectible
            ) async throws(Stripe.Failure) -> Stripe.Invoice
            func pay(invoice: String, _ headers: StripeContracts4.Invoices.Request.PayHeaders, _ request: StripeContracts4.Invoices.Request.Pay) async throws(Stripe.Failure) -> Stripe.Invoice
            func removeLines(
                invoice: String,
                _ headers: StripeContracts4.Invoices.Request.RemoveLinesHeaders,
                _ request: StripeContracts4.Invoices.Request.RemoveLines
            ) async throws(Stripe.Failure) -> Stripe.Invoice
            func send(invoice: String, _ headers: StripeContracts4.Invoices.Request.SendHeaders, _ request: StripeContracts4.Invoices.Request.Send) async throws(Stripe.Failure) -> Stripe.Invoice
            func updateLines(
                invoice: String,
                _ headers: StripeContracts4.Invoices.Request.UpdateLinesHeaders,
                _ request: StripeContracts4.Invoices.Request.UpdateLines
            ) async throws(Stripe.Failure) -> Stripe.Invoice
            func void(invoice: String, _ headers: StripeContracts4.Invoices.Request.VoidHeaders, _ request: StripeContracts4.Invoices.Request.Void) async throws(Stripe.Failure) -> Stripe.Invoice
        }
    }
}

extension StripeContracts4.Invoices: HTTP.Interface {}

extension StripeContracts4.Invoices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/invoices"
        HTTP.Query.form(StripeContracts4.Invoices.Request.ListQuery.self)
    }
}

extension StripeContracts4.Invoices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/invoices"
        HTTP.Header.record(StripeContracts4.Invoices.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts4.Invoices.Request.Create.self)
    }
}

extension StripeContracts4.Invoices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/invoices/search")
        "v1/invoices"
        \.invoice
        HTTP.Query.form(StripeContracts4.Invoices.Request.GetQuery.self)
    }
}

extension StripeContracts4.Invoices.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v1/invoices/create_preview")
        "v1/invoices"
        \.invoice
        HTTP.Header.record(StripeContracts4.Invoices.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts4.Invoices.Request.Update.self)
    }
}

extension StripeContracts4.Invoices.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/invoices"
        \.invoice
    }
}

extension StripeContracts4.Invoices.AddLines: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/invoices"
        \.invoice
        "add_lines"
        HTTP.Header.record(StripeContracts4.Invoices.Request.AddLinesHeaders.self)
        HTTP.Body.form(StripeContracts4.Invoices.Request.AddLines.self)
    }
}

extension StripeContracts4.Invoices.AttachPayment: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/invoices"
        \.invoice
        "attach_payment"
        HTTP.Header.record(StripeContracts4.Invoices.Request.AttachPaymentHeaders.self)
        HTTP.Body.form(StripeContracts4.Invoices.Request.AttachPayment.self)
    }
}

extension StripeContracts4.Invoices.Finalize: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/invoices"
        \.invoice
        "finalize"
        HTTP.Header.record(StripeContracts4.Invoices.Request.FinalizeHeaders.self)
        HTTP.Body.form(StripeContracts4.Invoices.Request.Finalize.self)
    }
}

extension StripeContracts4.Invoices.MarkUncollectible: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/invoices"
        \.invoice
        "mark_uncollectible"
        HTTP.Header.record(StripeContracts4.Invoices.Request.MarkUncollectibleHeaders.self)
        HTTP.Body.form(StripeContracts4.Invoices.Request.MarkUncollectible.self)
    }
}

extension StripeContracts4.Invoices.Pay: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/invoices"
        \.invoice
        "pay"
        HTTP.Header.record(StripeContracts4.Invoices.Request.PayHeaders.self)
        HTTP.Body.form(StripeContracts4.Invoices.Request.Pay.self)
    }
}

extension StripeContracts4.Invoices.RemoveLines: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/invoices"
        \.invoice
        "remove_lines"
        HTTP.Header.record(StripeContracts4.Invoices.Request.RemoveLinesHeaders.self)
        HTTP.Body.form(StripeContracts4.Invoices.Request.RemoveLines.self)
    }
}

extension StripeContracts4.Invoices.Send: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/invoices"
        \.invoice
        "send"
        HTTP.Header.record(StripeContracts4.Invoices.Request.SendHeaders.self)
        HTTP.Body.form(StripeContracts4.Invoices.Request.Send.self)
    }
}

extension StripeContracts4.Invoices.UpdateLines: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/invoices"
        \.invoice
        "update_lines"
        HTTP.Header.record(StripeContracts4.Invoices.Request.UpdateLinesHeaders.self)
        HTTP.Body.form(StripeContracts4.Invoices.Request.UpdateLines.self)
    }
}

extension StripeContracts4.Invoices.Void: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/invoices"
        \.invoice
        "void"
        HTTP.Header.record(StripeContracts4.Invoices.Request.VoidHeaders.self)
        HTTP.Body.form(StripeContracts4.Invoices.Request.Void.self)
    }
}

extension StripeContracts4.Invoices {
    public enum Request {}
}

extension StripeContracts4.Invoices.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var collectionMethod: StripeContracts4.Invoices.Request.ListQuery.CollectionMethod?
        public var created: StripeContracts4.Invoices.Request.ListQuery.Created?
        public var customer: String?
        public var customerAccount: String?
        public var dueDate: StripeContracts4.Invoices.Request.ListQuery.DueDate?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var status: StripeContracts4.Invoices.Request.ListQuery.Status?
        public var subscription: String?

        public init(
            collectionMethod: StripeContracts4.Invoices.Request.ListQuery.CollectionMethod? = nil,
            created: StripeContracts4.Invoices.Request.ListQuery.Created? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            dueDate: StripeContracts4.Invoices.Request.ListQuery.DueDate? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            status: StripeContracts4.Invoices.Request.ListQuery.Status? = nil,
            subscription: String? = nil
        ) {
            self.collectionMethod = collectionMethod
            self.created = created
            self.customer = customer
            self.customerAccount = customerAccount
            self.dueDate = dueDate
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
            self.subscription = subscription
        }
    }
}

extension StripeContracts4.Invoices.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var accountTaxIds: Stripe.Change<[String]>?
        public var applicationFeeAmount: Int64?
        public var autoAdvance: Bool?
        public var automaticTax: StripeContracts4.Invoices.Request.Create.AutomaticTax?
        public var automaticallyFinalizesAt: Int64?
        public var collectionMethod: StripeContracts4.Invoices.Request.Create.CollectionMethod?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var customFields: Stripe.Change<[StripeContracts4.Invoices.Request.Create.CustomFields]>?
        public var customer: String?
        public var customerAccount: String?
        public var daysUntilDue: Int64?
        public var defaultPaymentMethod: String?
        public var defaultSource: String?
        public var defaultTaxRates: [String]?
        public var description: String?
        public var discounts: Stripe.Change<[StripeContracts4.Invoices.Request.Create.Discounts]>?
        public var dueDate: Int64?
        public var effectiveAt: Int64?
        public var expand: [String]?
        public var footer: String?
        public var fromInvoice: StripeContracts4.Invoices.Request.Create.FromInvoice?
        public var issuer: StripeContracts4.Invoices.Request.Create.Issuer?
        public var metadata: Stripe.Change<[String: String]>?
        public var number: String?
        public var onBehalfOf: String?
        public var paymentSettings: StripeContracts4.Invoices.Request.Create.PaymentSettings?
        public var pendingInvoiceItemsBehavior: StripeContracts4.Invoices.Request.Create.PendingInvoiceItemsBehavior?
        public var rendering: StripeContracts4.Invoices.Request.Create.Rendering?
        public var shippingCost: StripeContracts4.Invoices.Request.Create.ShippingCost?
        public var shippingDetails: StripeContracts4.Invoices.Request.Create.ShippingDetails?
        public var statementDescriptor: String?
        public var subscription: String?
        public var transferData: StripeContracts4.Invoices.Request.Create.TransferData?

        @inline(never)
        public init(
            accountTaxIds: Stripe.Change<[String]>? = nil,
            applicationFeeAmount: Int64? = nil,
            autoAdvance: Bool? = nil,
            automaticTax: StripeContracts4.Invoices.Request.Create.AutomaticTax? = nil,
            automaticallyFinalizesAt: Int64? = nil,
            collectionMethod: StripeContracts4.Invoices.Request.Create.CollectionMethod? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            customFields: Stripe.Change<[StripeContracts4.Invoices.Request.Create.CustomFields]>? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            daysUntilDue: Int64? = nil,
            defaultPaymentMethod: String? = nil,
            defaultSource: String? = nil,
            defaultTaxRates: [String]? = nil,
            description: String? = nil,
            discounts: Stripe.Change<[StripeContracts4.Invoices.Request.Create.Discounts]>? = nil,
            dueDate: Int64? = nil,
            effectiveAt: Int64? = nil,
            expand: [String]? = nil,
            footer: String? = nil,
            fromInvoice: StripeContracts4.Invoices.Request.Create.FromInvoice? = nil,
            issuer: StripeContracts4.Invoices.Request.Create.Issuer? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            number: String? = nil,
            onBehalfOf: String? = nil,
            paymentSettings: StripeContracts4.Invoices.Request.Create.PaymentSettings? = nil,
            pendingInvoiceItemsBehavior: StripeContracts4.Invoices.Request.Create.PendingInvoiceItemsBehavior? = nil,
            rendering: StripeContracts4.Invoices.Request.Create.Rendering? = nil,
            shippingCost: StripeContracts4.Invoices.Request.Create.ShippingCost? = nil,
            shippingDetails: StripeContracts4.Invoices.Request.Create.ShippingDetails? = nil,
            statementDescriptor: String? = nil,
            subscription: String? = nil,
            transferData: StripeContracts4.Invoices.Request.Create.TransferData? = nil
        ) {
            self.accountTaxIds = accountTaxIds
            self.applicationFeeAmount = applicationFeeAmount
            self.autoAdvance = autoAdvance
            self.automaticTax = automaticTax
            self.automaticallyFinalizesAt = automaticallyFinalizesAt
            self.collectionMethod = collectionMethod
            self.currency = currency
            self.customFields = customFields
            self.customer = customer
            self.customerAccount = customerAccount
            self.daysUntilDue = daysUntilDue
            self.defaultPaymentMethod = defaultPaymentMethod
            self.defaultSource = defaultSource
            self.defaultTaxRates = defaultTaxRates
            self.description = description
            self.discounts = discounts
            self.dueDate = dueDate
            self.effectiveAt = effectiveAt
            self.expand = expand
            self.footer = footer
            self.fromInvoice = fromInvoice
            self.issuer = issuer
            self.metadata = metadata
            self.number = number
            self.onBehalfOf = onBehalfOf
            self.paymentSettings = paymentSettings
            self.pendingInvoiceItemsBehavior = pendingInvoiceItemsBehavior
            self.rendering = rendering
            self.shippingCost = shippingCost
            self.shippingDetails = shippingDetails
            self.statementDescriptor = statementDescriptor
            self.subscription = subscription
            self.transferData = transferData
        }
    }
}

extension StripeContracts4.Invoices.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.Invoices.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var accountTaxIds: Stripe.Change<[String]>?
        public var applicationFeeAmount: Int64?
        public var autoAdvance: Bool?
        public var automaticTax: StripeContracts4.Invoices.Request.Update.AutomaticTax?
        public var automaticallyFinalizesAt: Int64?
        public var collectionMethod: StripeContracts4.Invoices.Request.Update.CollectionMethod?
        public var customFields: Stripe.Change<[StripeContracts4.Invoices.Request.Update.CustomFields]>?
        public var daysUntilDue: Int64?
        public var defaultPaymentMethod: String?
        public var defaultSource: Stripe.Change<String>?
        public var defaultTaxRates: Stripe.Change<[String]>?
        public var description: String?
        public var discounts: Stripe.Change<[StripeContracts4.Invoices.Request.Update.Discounts]>?
        public var dueDate: Int64?
        public var effectiveAt: Stripe.Change<Int64>?
        public var expand: [String]?
        public var footer: String?
        public var issuer: StripeContracts4.Invoices.Request.Update.Issuer?
        public var metadata: Stripe.Change<[String: String]>?
        public var number: Stripe.Change<String>?
        public var onBehalfOf: Stripe.Change<String>?
        public var paymentSettings: StripeContracts4.Invoices.Request.Update.PaymentSettings?
        public var rendering: StripeContracts4.Invoices.Request.Update.Rendering?
        public var shippingCost: Stripe.Change<StripeContracts4.Invoices.Request.Update.ShippingCost>?
        public var shippingDetails: Stripe.Change<StripeContracts4.Invoices.Request.Update.ShippingDetails>?
        public var statementDescriptor: String?
        public var transferData: Stripe.Change<StripeContracts4.Invoices.Request.Update.TransferData>?

        @inline(never)
        public init(
            accountTaxIds: Stripe.Change<[String]>? = nil,
            applicationFeeAmount: Int64? = nil,
            autoAdvance: Bool? = nil,
            automaticTax: StripeContracts4.Invoices.Request.Update.AutomaticTax? = nil,
            automaticallyFinalizesAt: Int64? = nil,
            collectionMethod: StripeContracts4.Invoices.Request.Update.CollectionMethod? = nil,
            customFields: Stripe.Change<[StripeContracts4.Invoices.Request.Update.CustomFields]>? = nil,
            daysUntilDue: Int64? = nil,
            defaultPaymentMethod: String? = nil,
            defaultSource: Stripe.Change<String>? = nil,
            defaultTaxRates: Stripe.Change<[String]>? = nil,
            description: String? = nil,
            discounts: Stripe.Change<[StripeContracts4.Invoices.Request.Update.Discounts]>? = nil,
            dueDate: Int64? = nil,
            effectiveAt: Stripe.Change<Int64>? = nil,
            expand: [String]? = nil,
            footer: String? = nil,
            issuer: StripeContracts4.Invoices.Request.Update.Issuer? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            number: Stripe.Change<String>? = nil,
            onBehalfOf: Stripe.Change<String>? = nil,
            paymentSettings: StripeContracts4.Invoices.Request.Update.PaymentSettings? = nil,
            rendering: StripeContracts4.Invoices.Request.Update.Rendering? = nil,
            shippingCost: Stripe.Change<StripeContracts4.Invoices.Request.Update.ShippingCost>? = nil,
            shippingDetails: Stripe.Change<StripeContracts4.Invoices.Request.Update.ShippingDetails>? = nil,
            statementDescriptor: String? = nil,
            transferData: Stripe.Change<StripeContracts4.Invoices.Request.Update.TransferData>? = nil
        ) {
            self.accountTaxIds = accountTaxIds
            self.applicationFeeAmount = applicationFeeAmount
            self.autoAdvance = autoAdvance
            self.automaticTax = automaticTax
            self.automaticallyFinalizesAt = automaticallyFinalizesAt
            self.collectionMethod = collectionMethod
            self.customFields = customFields
            self.daysUntilDue = daysUntilDue
            self.defaultPaymentMethod = defaultPaymentMethod
            self.defaultSource = defaultSource
            self.defaultTaxRates = defaultTaxRates
            self.description = description
            self.discounts = discounts
            self.dueDate = dueDate
            self.effectiveAt = effectiveAt
            self.expand = expand
            self.footer = footer
            self.issuer = issuer
            self.metadata = metadata
            self.number = number
            self.onBehalfOf = onBehalfOf
            self.paymentSettings = paymentSettings
            self.rendering = rendering
            self.shippingCost = shippingCost
            self.shippingDetails = shippingDetails
            self.statementDescriptor = statementDescriptor
            self.transferData = transferData
        }
    }
}

extension StripeContracts4.Invoices.Request {
    public struct AddLinesHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request {
    @Form(keys: .snake)
    public struct AddLines: Hashable, Sendable, Form.Coded {
        public var lines: [StripeContracts4.Invoices.Request.AddLines.Lines]
        public var expand: [String]?
        public var invoiceMetadata: Stripe.Change<[String: String]>?

        public init(lines: [StripeContracts4.Invoices.Request.AddLines.Lines], expand: [String]? = nil, invoiceMetadata: Stripe.Change<[String: String]>? = nil) {
            self.lines = lines
            self.expand = expand
            self.invoiceMetadata = invoiceMetadata
        }
    }
}

extension StripeContracts4.Invoices.Request {
    public struct AttachPaymentHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request {
    @Form(keys: .snake)
    public struct AttachPayment: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var paymentIntent: String?
        public var paymentRecord: String?

        public init(expand: [String]? = nil, paymentIntent: String? = nil, paymentRecord: String? = nil) {
            self.expand = expand
            self.paymentIntent = paymentIntent
            self.paymentRecord = paymentRecord
        }
    }
}

extension StripeContracts4.Invoices.Request {
    public struct FinalizeHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request {
    @Form(keys: .snake)
    public struct Finalize: Hashable, Sendable, Form.Coded {
        public var autoAdvance: Bool?
        public var expand: [String]?

        public init(autoAdvance: Bool? = nil, expand: [String]? = nil) {
            self.autoAdvance = autoAdvance
            self.expand = expand
        }
    }
}

extension StripeContracts4.Invoices.Request {
    public struct MarkUncollectibleHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request {
    @Form(keys: .snake)
    public struct MarkUncollectible: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.Invoices.Request {
    public struct PayHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request {
    @Form(keys: .snake)
    public struct Pay: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var forgive: Bool?
        public var mandate: Stripe.Change<String>?
        public var offSession: Bool?
        public var paidOutOfBand: Bool?
        public var paymentMethod: String?
        public var source: String?

        public init(
            expand: [String]? = nil,
            forgive: Bool? = nil,
            mandate: Stripe.Change<String>? = nil,
            offSession: Bool? = nil,
            paidOutOfBand: Bool? = nil,
            paymentMethod: String? = nil,
            source: String? = nil
        ) {
            self.expand = expand
            self.forgive = forgive
            self.mandate = mandate
            self.offSession = offSession
            self.paidOutOfBand = paidOutOfBand
            self.paymentMethod = paymentMethod
            self.source = source
        }
    }
}

extension StripeContracts4.Invoices.Request {
    public struct RemoveLinesHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request {
    @Form(keys: .snake)
    public struct RemoveLines: Hashable, Sendable, Form.Coded {
        public var lines: [StripeContracts4.Invoices.Request.RemoveLines.Lines]
        public var expand: [String]?
        public var invoiceMetadata: Stripe.Change<[String: String]>?

        public init(lines: [StripeContracts4.Invoices.Request.RemoveLines.Lines], expand: [String]? = nil, invoiceMetadata: Stripe.Change<[String: String]>? = nil) {
            self.lines = lines
            self.expand = expand
            self.invoiceMetadata = invoiceMetadata
        }
    }
}

extension StripeContracts4.Invoices.Request {
    public struct SendHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request {
    @Form(keys: .snake)
    public struct Send: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.Invoices.Request {
    public struct UpdateLinesHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request {
    @Form(keys: .snake)
    public struct UpdateLines: Hashable, Sendable, Form.Coded {
        public var lines: [StripeContracts4.Invoices.Request.UpdateLines.Lines]
        public var expand: [String]?
        public var invoiceMetadata: Stripe.Change<[String: String]>?

        public init(lines: [StripeContracts4.Invoices.Request.UpdateLines.Lines], expand: [String]? = nil, invoiceMetadata: Stripe.Change<[String: String]>? = nil) {
            self.lines = lines
            self.expand = expand
            self.invoiceMetadata = invoiceMetadata
        }
    }
}

extension StripeContracts4.Invoices.Request {
    public struct VoidHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request {
    @Form(keys: .snake)
    public struct Void: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.Invoices {
    public enum Reply {}
}

extension StripeContracts4.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Invoice]
        public var hasMore: Bool
        public let object: StripeContracts4.Invoices.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Invoice], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Invoice], hasMore: Bool, object: StripeContracts4.Invoices.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts4.Invoices.Request.ListQuery.CollectionMethod {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts4.Invoices.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts4.Invoices.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts4.Invoices.Request.ListQuery.Created {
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

extension StripeContracts4.Invoices.Request.ListQuery.DueDate {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts4.Invoices.Request.ListQuery.DueDate.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts4.Invoices.Request.ListQuery.DueDate.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts4.Invoices.Request.ListQuery.DueDate {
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

extension StripeContracts4.Invoices.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.ListQuery {
    public enum CollectionMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargeAutomatically = "charge_automatically"
        case sendInvoice = "send_invoice"
    }
}

extension StripeContracts4.Invoices.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts4.Invoices.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts4.Invoices.Request.ListQuery {
    public indirect enum DueDate: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts4.Invoices.Request.ListQuery.DueDate.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts4.Invoices.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case draft
        case open
        case paid
        case uncollectible
        case void
    }
}

extension StripeContracts4.Invoices.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts4.Invoices.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Invoices.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.AutomaticTax.Liability.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.AutomaticTax.Liability {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts4.Invoices.Request.Create.AutomaticTax {
    @Form(keys: .snake)
    public struct Liability: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.Request.Create.AutomaticTax.Liability.TypeValue
        public var account: String?

        public init(type: StripeContracts4.Invoices.Request.Create.AutomaticTax.Liability.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.CollectionMethod {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.FromInvoice.Action {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.FromInvoice {
    public enum Action: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case revision
    }
}

extension StripeContracts4.Invoices.Request.Create.Issuer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.Issuer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum TransactionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case business
        case personal
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var transactionType: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType?

        public init(transactionType: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType? = nil) {
            self.transactionType = transactionType
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Bancontact.PreferredLanguage {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Bancontact {
    public enum PreferredLanguage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case de
        case en
        case fr
        case nl
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails {
    @Form(keys: .snake)
    public struct RegisteredAddress: Hashable, Sendable, Form.Coded {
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

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails {
    public enum RegistrationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chEin = "ch_ein"
        case deHrb = "de_hrb"
        case dkCvr = "dk_cvr"
        case esCif = "es_cif"
        case fiTunnus = "fi_tunnus"
        case frSiren = "fr_siren"
        case frSiret = "fr_siret"
        case itRea = "it_rea"
        case nlKvk = "nl_kvk"
        case noOrgNumber = "no_org_number"
        case noPno = "no_pno"
        case seOrgNumber = "se_org_number"
        case sePno = "se_pno"
        case ukCrn = "uk_crn"
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Billie {
    @Form(keys: .snake)
    public struct CompanyDetails: Hashable, Sendable, Form.Coded {
        public var registeredAddress: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails.RegisteredAddress>?
        public var registeredName: String?
        public var registrationNumber: String?
        public var registrationType: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType>?
        public var vat: String?

        public init(
            registeredAddress: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails.RegisteredAddress>? = nil,
            registeredName: String? = nil,
            registrationNumber: String? = nil,
            registrationType: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType>? = nil,
            vat: String? = nil
        ) {
            self.registeredAddress = registeredAddress
            self.registeredName = registeredName
            self.registrationNumber = registrationNumber
            self.registrationType = registrationType
            self.vat = vat
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Card.Installments.Plan.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Card.Installments.Plan {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bonus
        case fixedCount = "fixed_count"
        case revolving
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Card.Installments {
    @Form(keys: .snake)
    public struct Plan: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Card.Installments.Plan.TypeValue
        public var count: Int64?
        public var interval: String?

        public init(type: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Card.Installments.Plan.TypeValue, count: Int64? = nil, interval: String? = nil) {
            self.type = type
            self.count = count
            self.interval = interval
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Card.RequestThreeDSecure {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct Installments: Hashable, Sendable, Form.Coded {
        public var enabled: Bool?
        public var plan: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Card.Installments.Plan>?

        public init(enabled: Bool? = nil, plan: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Card.Installments.Plan>? = nil) {
            self.enabled = enabled
            self.plan = plan
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Card {
    public enum RequestThreeDSecure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case automatic
        case challenge
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.CustomerBalance.BankTransfer {
    @Form(keys: .snake)
    public struct EuBankTransfer: Hashable, Sendable, Form.Coded {
        public var country: String

        public init(country: String) {
            self.country = country
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.CustomerBalance {
    @Form(keys: .snake)
    public struct BankTransfer: Hashable, Sendable, Form.Coded {
        public var euBankTransfer: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.CustomerBalance.BankTransfer.EuBankTransfer?
        public var type: String?

        public init(euBankTransfer: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.CustomerBalance.BankTransfer.EuBankTransfer? = nil, type: String? = nil) {
            self.euBankTransfer = euBankTransfer
            self.type = type
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions.Purpose {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions {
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

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Payto {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var purpose: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions.Purpose?

        public init(amount: Int64? = nil, purpose: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions.Purpose? = nil) {
            self.amount = amount
            self.purpose = purpose
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Pix.AmountIncludesIof {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Pix {
    public enum AmountIncludesIof: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case never
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Upi {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(
            amount: Int64? = nil,
            amountType: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions.AmountType? = nil,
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

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters {
    public enum AccountSubcategories: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    @Form(keys: .snake)
    public struct Filters: Hashable, Sendable, Form.Coded {
        public var accountSubcategories: [StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories]?

        public init(accountSubcategories: [StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories]? = nil) {
            self.accountSubcategories = accountSubcategories
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Permissions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case paymentMethod = "payment_method"
        case transactions
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Prefetch: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case transactions
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct FinancialConnections: Hashable, Sendable, Form.Coded {
        public var filters: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters?
        public var permissions: [StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]?
        public var prefetch: [StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]?

        public init(
            filters: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters? = nil,
            permissions: [StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]? = nil,
            prefetch: [StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]? = nil
        ) {
            self.filters = filters
            self.permissions = permissions
            self.prefetch = prefetch
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AcssDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions?
        public var verificationMethod: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit.VerificationMethod?

        public init(
            mandateOptions: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions? = nil,
            verificationMethod: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit.VerificationMethod? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Bancontact: Hashable, Sendable, Form.Coded {
        public var preferredLanguage: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Bancontact.PreferredLanguage?

        public init(preferredLanguage: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Bancontact.PreferredLanguage? = nil) {
            self.preferredLanguage = preferredLanguage
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Billie: Hashable, Sendable, Form.Coded {
        public var companyDetails: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails>?
        public var reference: String?

        public init(companyDetails: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails>? = nil, reference: String? = nil) {
            self.companyDetails = companyDetails
            self.reference = reference
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var installments: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Card.Installments?
        public var requestThreeDSecure: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Card.RequestThreeDSecure?

        public init(
            installments: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Card.Installments? = nil,
            requestThreeDSecure: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Card.RequestThreeDSecure? = nil
        ) {
            self.installments = installments
            self.requestThreeDSecure = requestThreeDSecure
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct CustomerBalance: Hashable, Sendable, Form.Coded {
        public var bankTransfer: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.CustomerBalance.BankTransfer?
        public var fundingType: String?

        public init(bankTransfer: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.CustomerBalance.BankTransfer? = nil, fundingType: String? = nil) {
            self.bankTransfer = bankTransfer
            self.fundingType = fundingType
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Payto: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions?

        public init(mandateOptions: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Pix: Hashable, Sendable, Form.Coded {
        public var amountIncludesIof: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Pix.AmountIncludesIof?
        public var expiresAfterSeconds: Int64?

        public init(amountIncludesIof: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Pix.AmountIncludesIof? = nil, expiresAfterSeconds: Int64? = nil) {
            self.amountIncludesIof = amountIncludesIof
            self.expiresAfterSeconds = expiresAfterSeconds
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions?

        public init(mandateOptions: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var financialConnections: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections?
        public var verificationMethod: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.VerificationMethod?

        public init(
            financialConnections: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections? = nil,
            verificationMethod: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.VerificationMethod? = nil
        ) {
            self.financialConnections = financialConnections
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodTypes {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings {
    @Form(keys: .snake)
    public struct PaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var acssDebit: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit>?
        public var bancontact: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Bancontact>?
        public var billie: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Billie>?
        public var blik: Stripe.Change<[String: String]>?
        public var card: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Card>?
        public var customerBalance: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.CustomerBalance>?
        public var konbini: Stripe.Change<[String: String]>?
        public var payto: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Payto>?
        public var pix: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Pix>?
        public var sepaDebit: Stripe.Change<[String: String]>?
        public var upi: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Upi>?
        public var usBankAccount: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount>?

        public init(
            acssDebit: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit>? = nil,
            bancontact: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Bancontact>? = nil,
            billie: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Billie>? = nil,
            blik: Stripe.Change<[String: String]>? = nil,
            card: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Card>? = nil,
            customerBalance: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.CustomerBalance>? = nil,
            konbini: Stripe.Change<[String: String]>? = nil,
            payto: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Payto>? = nil,
            pix: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Pix>? = nil,
            sepaDebit: Stripe.Change<[String: String]>? = nil,
            upi: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.Upi>? = nil,
            usBankAccount: Stripe.Change<StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount>? = nil
        ) {
            self.acssDebit = acssDebit
            self.bancontact = bancontact
            self.billie = billie
            self.blik = blik
            self.card = card
            self.customerBalance = customerBalance
            self.konbini = konbini
            self.payto = payto
            self.pix = pix
            self.sepaDebit = sepaDebit
            self.upi = upi
            self.usBankAccount = usBankAccount
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.PaymentSettings {
    public enum PaymentMethodTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case achCreditTransfer = "ach_credit_transfer"
        case achDebit = "ach_debit"
        case acssDebit = "acss_debit"
        case affirm
        case alipay
        case amazonPay = "amazon_pay"
        case auBecsDebit = "au_becs_debit"
        case bacsDebit = "bacs_debit"
        case bancontact
        case billie
        case blik
        case boleto
        case card
        case cashapp
        case crypto
        case custom
        case customerBalance = "customer_balance"
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case jpCreditTransfer = "jp_credit_transfer"
        case kakaoPay = "kakao_pay"
        case klarna
        case konbini
        case krCard = "kr_card"
        case link
        case mbWay = "mb_way"
        case multibanco
        case naverPay = "naver_pay"
        case nzBankAccount = "nz_bank_account"
        case p24
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case payto
        case pix
        case promptpay
        case revolutPay = "revolut_pay"
        case satispay
        case sepaCreditTransfer = "sepa_credit_transfer"
        case sepaDebit = "sepa_debit"
        case sequra
        case sofort
        case swish
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case wechatPay = "wechat_pay"
    }
}

extension StripeContracts4.Invoices.Request.Create.PendingInvoiceItemsBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.Rendering.AmountTaxDisplay {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.Rendering.Pdf.PageSize {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.Rendering.Pdf {
    public enum PageSize: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case a4
        case auto
        case letter
    }
}

extension StripeContracts4.Invoices.Request.Create.Rendering {
    public enum AmountTaxDisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case excludeTax = "exclude_tax"
        case includeInclusiveTax = "include_inclusive_tax"
    }
}

extension StripeContracts4.Invoices.Request.Create.Rendering {
    @Form(keys: .snake)
    public struct Pdf: Hashable, Sendable, Form.Coded {
        public var pageSize: StripeContracts4.Invoices.Request.Create.Rendering.Pdf.PageSize?

        public init(pageSize: StripeContracts4.Invoices.Request.Create.Rendering.Pdf.PageSize? = nil) {
            self.pageSize = pageSize
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.DeliveryEstimate.Maximum.Unit {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.DeliveryEstimate.Maximum {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case businessDay = "business_day"
        case day
        case hour
        case month
        case week
    }
}

extension StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.DeliveryEstimate.Minimum.Unit {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.DeliveryEstimate.Minimum {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case businessDay = "business_day"
        case day
        case hour
        case month
        case week
    }
}

extension StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.DeliveryEstimate {
    @Form(keys: .snake)
    public struct Maximum: Hashable, Sendable, Form.Coded {
        public var unit: StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.DeliveryEstimate.Maximum.Unit
        public var value: Int64

        public init(unit: StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.DeliveryEstimate.Maximum.Unit, value: Int64) {
            self.unit = unit
            self.value = value
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.DeliveryEstimate {
    @Form(keys: .snake)
    public struct Minimum: Hashable, Sendable, Form.Coded {
        public var unit: StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.DeliveryEstimate.Minimum.Unit
        public var value: Int64

        public init(unit: StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.DeliveryEstimate.Minimum.Unit, value: Int64) {
            self.unit = unit
            self.value = value
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.FixedAmount.CurrencyOptions.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.FixedAmount.CurrencyOptions {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.FixedAmount {
    @Form(keys: .snake)
    public struct CurrencyOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var taxBehavior: StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.FixedAmount.CurrencyOptions.TaxBehavior?

        public init(amount: Int64, taxBehavior: StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.FixedAmount.CurrencyOptions.TaxBehavior? = nil) {
            self.amount = amount
            self.taxBehavior = taxBehavior
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData {
    @Form(keys: .snake)
    public struct DeliveryEstimate: Hashable, Sendable, Form.Coded {
        public var maximum: StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.DeliveryEstimate.Maximum?
        public var minimum: StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.DeliveryEstimate.Minimum?

        public init(
            maximum: StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.DeliveryEstimate.Maximum? = nil,
            minimum: StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.DeliveryEstimate.Minimum? = nil
        ) {
            self.maximum = maximum
            self.minimum = minimum
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData {
    @Form(keys: .snake)
    public struct FixedAmount: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var currencyOptions: [String: StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.FixedAmount.CurrencyOptions]?

        public init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            currencyOptions: [String: StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.FixedAmount.CurrencyOptions]? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.currencyOptions = currencyOptions
        }
    }
}

extension StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts4.Invoices.Request.Create.ShippingCost {
    @Form(keys: .snake)
    public struct ShippingRateData: Hashable, Sendable, Form.Coded {
        public var displayName: String
        public var deliveryEstimate: StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.DeliveryEstimate?
        public var fixedAmount: StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.FixedAmount?
        public var metadata: [String: String]?
        public var taxBehavior: StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.TaxBehavior?
        public var taxCode: String?
        public var type: String?

        public init(
            displayName: String,
            deliveryEstimate: StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.DeliveryEstimate? = nil,
            fixedAmount: StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.FixedAmount? = nil,
            metadata: [String: String]? = nil,
            taxBehavior: StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData.TaxBehavior? = nil,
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

extension StripeContracts4.Invoices.Request.Create.ShippingDetails {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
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

extension StripeContracts4.Invoices.Request.Create {
    @Form(keys: .snake)
    public struct AutomaticTax: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var liability: StripeContracts4.Invoices.Request.Create.AutomaticTax.Liability?

        public init(enabled: Bool, liability: StripeContracts4.Invoices.Request.Create.AutomaticTax.Liability? = nil) {
            self.enabled = enabled
            self.liability = liability
        }
    }
}

extension StripeContracts4.Invoices.Request.Create {
    public enum CollectionMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargeAutomatically = "charge_automatically"
        case sendInvoice = "send_invoice"
    }
}

extension StripeContracts4.Invoices.Request.Create {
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

extension StripeContracts4.Invoices.Request.Create {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var coupon: String?
        public var discount: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, discount: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.discount = discount
            self.promotionCode = promotionCode
        }
    }
}

extension StripeContracts4.Invoices.Request.Create {
    @Form(keys: .snake)
    public struct FromInvoice: Hashable, Sendable, Form.Coded {
        public let action: StripeContracts4.Invoices.Request.Create.FromInvoice.Action
        public var invoice: String

        public init(invoice: String) {
            self.invoice = invoice
            self.action = .revision
        }

        private init(action: StripeContracts4.Invoices.Request.Create.FromInvoice.Action, invoice: String) {
            self.action = action
            self.invoice = invoice
        }
    }
}

extension StripeContracts4.Invoices.Request.Create {
    @Form(keys: .snake)
    public struct Issuer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.Request.Create.Issuer.TypeValue
        public var account: String?

        public init(type: StripeContracts4.Invoices.Request.Create.Issuer.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts4.Invoices.Request.Create {
    @Form(keys: .snake)
    public struct PaymentSettings: Hashable, Sendable, Form.Coded {
        public var defaultMandate: Stripe.Change<String>?
        public var paymentMethodOptions: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions?
        public var paymentMethodTypes: Stripe.Change<[StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodTypes]>?

        @inline(never)
        public init(
            defaultMandate: Stripe.Change<String>? = nil,
            paymentMethodOptions: StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodOptions? = nil,
            paymentMethodTypes: Stripe.Change<[StripeContracts4.Invoices.Request.Create.PaymentSettings.PaymentMethodTypes]>? = nil
        ) {
            self.defaultMandate = defaultMandate
            self.paymentMethodOptions = paymentMethodOptions
            self.paymentMethodTypes = paymentMethodTypes
        }
    }
}

extension StripeContracts4.Invoices.Request.Create {
    public enum PendingInvoiceItemsBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclude
        case include
    }
}

extension StripeContracts4.Invoices.Request.Create {
    @Form(keys: .snake)
    public struct Rendering: Hashable, Sendable, Form.Coded {
        public var amountTaxDisplay: Stripe.Change<StripeContracts4.Invoices.Request.Create.Rendering.AmountTaxDisplay>?
        public var pdf: StripeContracts4.Invoices.Request.Create.Rendering.Pdf?
        public var template: String?
        public var templateVersion: Stripe.Change<Int64>?

        public init(
            amountTaxDisplay: Stripe.Change<StripeContracts4.Invoices.Request.Create.Rendering.AmountTaxDisplay>? = nil,
            pdf: StripeContracts4.Invoices.Request.Create.Rendering.Pdf? = nil,
            template: String? = nil,
            templateVersion: Stripe.Change<Int64>? = nil
        ) {
            self.amountTaxDisplay = amountTaxDisplay
            self.pdf = pdf
            self.template = template
            self.templateVersion = templateVersion
        }
    }
}

extension StripeContracts4.Invoices.Request.Create {
    @Form(keys: .snake)
    public struct ShippingCost: Hashable, Sendable, Form.Coded {
        public var shippingRate: String?
        public var shippingRateData: StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData?

        public init(shippingRate: String? = nil, shippingRateData: StripeContracts4.Invoices.Request.Create.ShippingCost.ShippingRateData? = nil) {
            self.shippingRate = shippingRate
            self.shippingRateData = shippingRateData
        }
    }
}

extension StripeContracts4.Invoices.Request.Create {
    @Form(keys: .snake)
    public struct ShippingDetails: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts4.Invoices.Request.Create.ShippingDetails.Address
        public var name: String
        public var phone: Stripe.Change<String>?

        public init(address: StripeContracts4.Invoices.Request.Create.ShippingDetails.Address, name: String, phone: Stripe.Change<String>? = nil) {
            self.address = address
            self.name = name
            self.phone = phone
        }
    }
}

extension StripeContracts4.Invoices.Request.Create {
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

extension StripeContracts4.Invoices.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Invoices.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.AutomaticTax.Liability.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.AutomaticTax.Liability {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts4.Invoices.Request.Update.AutomaticTax {
    @Form(keys: .snake)
    public struct Liability: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.Request.Update.AutomaticTax.Liability.TypeValue
        public var account: String?

        public init(type: StripeContracts4.Invoices.Request.Update.AutomaticTax.Liability.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.CollectionMethod {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.Issuer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.Issuer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum TransactionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case business
        case personal
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var transactionType: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType?

        public init(transactionType: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType? = nil) {
            self.transactionType = transactionType
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Bancontact.PreferredLanguage {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Bancontact {
    public enum PreferredLanguage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case de
        case en
        case fr
        case nl
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails {
    @Form(keys: .snake)
    public struct RegisteredAddress: Hashable, Sendable, Form.Coded {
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

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails {
    public enum RegistrationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chEin = "ch_ein"
        case deHrb = "de_hrb"
        case dkCvr = "dk_cvr"
        case esCif = "es_cif"
        case fiTunnus = "fi_tunnus"
        case frSiren = "fr_siren"
        case frSiret = "fr_siret"
        case itRea = "it_rea"
        case nlKvk = "nl_kvk"
        case noOrgNumber = "no_org_number"
        case noPno = "no_pno"
        case seOrgNumber = "se_org_number"
        case sePno = "se_pno"
        case ukCrn = "uk_crn"
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Billie {
    @Form(keys: .snake)
    public struct CompanyDetails: Hashable, Sendable, Form.Coded {
        public var registeredAddress: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails.RegisteredAddress>?
        public var registeredName: String?
        public var registrationNumber: String?
        public var registrationType: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType>?
        public var vat: String?

        public init(
            registeredAddress: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails.RegisteredAddress>? = nil,
            registeredName: String? = nil,
            registrationNumber: String? = nil,
            registrationType: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType>? = nil,
            vat: String? = nil
        ) {
            self.registeredAddress = registeredAddress
            self.registeredName = registeredName
            self.registrationNumber = registrationNumber
            self.registrationType = registrationType
            self.vat = vat
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Card.Installments.Plan.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Card.Installments.Plan {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bonus
        case fixedCount = "fixed_count"
        case revolving
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Card.Installments {
    @Form(keys: .snake)
    public struct Plan: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Card.Installments.Plan.TypeValue
        public var count: Int64?
        public var interval: String?

        public init(type: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Card.Installments.Plan.TypeValue, count: Int64? = nil, interval: String? = nil) {
            self.type = type
            self.count = count
            self.interval = interval
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Card.RequestThreeDSecure {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct Installments: Hashable, Sendable, Form.Coded {
        public var enabled: Bool?
        public var plan: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Card.Installments.Plan>?

        public init(enabled: Bool? = nil, plan: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Card.Installments.Plan>? = nil) {
            self.enabled = enabled
            self.plan = plan
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Card {
    public enum RequestThreeDSecure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case automatic
        case challenge
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.CustomerBalance.BankTransfer {
    @Form(keys: .snake)
    public struct EuBankTransfer: Hashable, Sendable, Form.Coded {
        public var country: String

        public init(country: String) {
            self.country = country
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.CustomerBalance {
    @Form(keys: .snake)
    public struct BankTransfer: Hashable, Sendable, Form.Coded {
        public var euBankTransfer: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.CustomerBalance.BankTransfer.EuBankTransfer?
        public var type: String?

        public init(euBankTransfer: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.CustomerBalance.BankTransfer.EuBankTransfer? = nil, type: String? = nil) {
            self.euBankTransfer = euBankTransfer
            self.type = type
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions.Purpose {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions {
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

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Payto {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var purpose: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions.Purpose?

        public init(amount: Int64? = nil, purpose: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions.Purpose? = nil) {
            self.amount = amount
            self.purpose = purpose
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Pix.AmountIncludesIof {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Pix {
    public enum AmountIncludesIof: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case never
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Upi {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(
            amount: Int64? = nil,
            amountType: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions.AmountType? = nil,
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

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters {
    public enum AccountSubcategories: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    @Form(keys: .snake)
    public struct Filters: Hashable, Sendable, Form.Coded {
        public var accountSubcategories: [StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories]?

        public init(accountSubcategories: [StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories]? = nil) {
            self.accountSubcategories = accountSubcategories
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Permissions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case paymentMethod = "payment_method"
        case transactions
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Prefetch: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case transactions
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct FinancialConnections: Hashable, Sendable, Form.Coded {
        public var filters: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters?
        public var permissions: [StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]?
        public var prefetch: [StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]?

        public init(
            filters: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters? = nil,
            permissions: [StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]? = nil,
            prefetch: [StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]? = nil
        ) {
            self.filters = filters
            self.permissions = permissions
            self.prefetch = prefetch
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AcssDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions?
        public var verificationMethod: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit.VerificationMethod?

        public init(
            mandateOptions: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions? = nil,
            verificationMethod: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit.VerificationMethod? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Bancontact: Hashable, Sendable, Form.Coded {
        public var preferredLanguage: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Bancontact.PreferredLanguage?

        public init(preferredLanguage: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Bancontact.PreferredLanguage? = nil) {
            self.preferredLanguage = preferredLanguage
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Billie: Hashable, Sendable, Form.Coded {
        public var companyDetails: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails>?
        public var reference: String?

        public init(companyDetails: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails>? = nil, reference: String? = nil) {
            self.companyDetails = companyDetails
            self.reference = reference
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var installments: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Card.Installments?
        public var requestThreeDSecure: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Card.RequestThreeDSecure?

        public init(
            installments: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Card.Installments? = nil,
            requestThreeDSecure: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Card.RequestThreeDSecure? = nil
        ) {
            self.installments = installments
            self.requestThreeDSecure = requestThreeDSecure
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct CustomerBalance: Hashable, Sendable, Form.Coded {
        public var bankTransfer: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.CustomerBalance.BankTransfer?
        public var fundingType: String?

        public init(bankTransfer: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.CustomerBalance.BankTransfer? = nil, fundingType: String? = nil) {
            self.bankTransfer = bankTransfer
            self.fundingType = fundingType
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Payto: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions?

        public init(mandateOptions: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Pix: Hashable, Sendable, Form.Coded {
        public var amountIncludesIof: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Pix.AmountIncludesIof?
        public var expiresAfterSeconds: Int64?

        public init(amountIncludesIof: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Pix.AmountIncludesIof? = nil, expiresAfterSeconds: Int64? = nil) {
            self.amountIncludesIof = amountIncludesIof
            self.expiresAfterSeconds = expiresAfterSeconds
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions?

        public init(mandateOptions: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var financialConnections: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections?
        public var verificationMethod: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.VerificationMethod?

        public init(
            financialConnections: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections? = nil,
            verificationMethod: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.VerificationMethod? = nil
        ) {
            self.financialConnections = financialConnections
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodTypes {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings {
    @Form(keys: .snake)
    public struct PaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var acssDebit: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit>?
        public var bancontact: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Bancontact>?
        public var billie: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Billie>?
        public var blik: Stripe.Change<[String: String]>?
        public var card: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Card>?
        public var customerBalance: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.CustomerBalance>?
        public var konbini: Stripe.Change<[String: String]>?
        public var payto: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Payto>?
        public var pix: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Pix>?
        public var sepaDebit: Stripe.Change<[String: String]>?
        public var upi: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Upi>?
        public var usBankAccount: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount>?

        public init(
            acssDebit: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit>? = nil,
            bancontact: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Bancontact>? = nil,
            billie: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Billie>? = nil,
            blik: Stripe.Change<[String: String]>? = nil,
            card: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Card>? = nil,
            customerBalance: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.CustomerBalance>? = nil,
            konbini: Stripe.Change<[String: String]>? = nil,
            payto: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Payto>? = nil,
            pix: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Pix>? = nil,
            sepaDebit: Stripe.Change<[String: String]>? = nil,
            upi: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.Upi>? = nil,
            usBankAccount: Stripe.Change<StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount>? = nil
        ) {
            self.acssDebit = acssDebit
            self.bancontact = bancontact
            self.billie = billie
            self.blik = blik
            self.card = card
            self.customerBalance = customerBalance
            self.konbini = konbini
            self.payto = payto
            self.pix = pix
            self.sepaDebit = sepaDebit
            self.upi = upi
            self.usBankAccount = usBankAccount
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.PaymentSettings {
    public enum PaymentMethodTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case achCreditTransfer = "ach_credit_transfer"
        case achDebit = "ach_debit"
        case acssDebit = "acss_debit"
        case affirm
        case alipay
        case amazonPay = "amazon_pay"
        case auBecsDebit = "au_becs_debit"
        case bacsDebit = "bacs_debit"
        case bancontact
        case billie
        case blik
        case boleto
        case card
        case cashapp
        case crypto
        case custom
        case customerBalance = "customer_balance"
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case jpCreditTransfer = "jp_credit_transfer"
        case kakaoPay = "kakao_pay"
        case klarna
        case konbini
        case krCard = "kr_card"
        case link
        case mbWay = "mb_way"
        case multibanco
        case naverPay = "naver_pay"
        case nzBankAccount = "nz_bank_account"
        case p24
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case payto
        case pix
        case promptpay
        case revolutPay = "revolut_pay"
        case satispay
        case sepaCreditTransfer = "sepa_credit_transfer"
        case sepaDebit = "sepa_debit"
        case sequra
        case sofort
        case swish
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case wechatPay = "wechat_pay"
    }
}

extension StripeContracts4.Invoices.Request.Update.Rendering.AmountTaxDisplay {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.Rendering.Pdf.PageSize {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.Rendering.Pdf {
    public enum PageSize: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case a4
        case auto
        case letter
    }
}

extension StripeContracts4.Invoices.Request.Update.Rendering {
    public enum AmountTaxDisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case excludeTax = "exclude_tax"
        case includeInclusiveTax = "include_inclusive_tax"
    }
}

extension StripeContracts4.Invoices.Request.Update.Rendering {
    @Form(keys: .snake)
    public struct Pdf: Hashable, Sendable, Form.Coded {
        public var pageSize: StripeContracts4.Invoices.Request.Update.Rendering.Pdf.PageSize?

        public init(pageSize: StripeContracts4.Invoices.Request.Update.Rendering.Pdf.PageSize? = nil) {
            self.pageSize = pageSize
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.DeliveryEstimate.Maximum.Unit {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.DeliveryEstimate.Maximum {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case businessDay = "business_day"
        case day
        case hour
        case month
        case week
    }
}

extension StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.DeliveryEstimate.Minimum.Unit {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.DeliveryEstimate.Minimum {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case businessDay = "business_day"
        case day
        case hour
        case month
        case week
    }
}

extension StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.DeliveryEstimate {
    @Form(keys: .snake)
    public struct Maximum: Hashable, Sendable, Form.Coded {
        public var unit: StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.DeliveryEstimate.Maximum.Unit
        public var value: Int64

        public init(unit: StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.DeliveryEstimate.Maximum.Unit, value: Int64) {
            self.unit = unit
            self.value = value
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.DeliveryEstimate {
    @Form(keys: .snake)
    public struct Minimum: Hashable, Sendable, Form.Coded {
        public var unit: StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.DeliveryEstimate.Minimum.Unit
        public var value: Int64

        public init(unit: StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.DeliveryEstimate.Minimum.Unit, value: Int64) {
            self.unit = unit
            self.value = value
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.FixedAmount.CurrencyOptions.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.FixedAmount.CurrencyOptions {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.FixedAmount {
    @Form(keys: .snake)
    public struct CurrencyOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var taxBehavior: StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.FixedAmount.CurrencyOptions.TaxBehavior?

        public init(amount: Int64, taxBehavior: StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.FixedAmount.CurrencyOptions.TaxBehavior? = nil) {
            self.amount = amount
            self.taxBehavior = taxBehavior
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData {
    @Form(keys: .snake)
    public struct DeliveryEstimate: Hashable, Sendable, Form.Coded {
        public var maximum: StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.DeliveryEstimate.Maximum?
        public var minimum: StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.DeliveryEstimate.Minimum?

        public init(
            maximum: StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.DeliveryEstimate.Maximum? = nil,
            minimum: StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.DeliveryEstimate.Minimum? = nil
        ) {
            self.maximum = maximum
            self.minimum = minimum
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData {
    @Form(keys: .snake)
    public struct FixedAmount: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var currencyOptions: [String: StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.FixedAmount.CurrencyOptions]?

        public init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            currencyOptions: [String: StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.FixedAmount.CurrencyOptions]? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.currencyOptions = currencyOptions
        }
    }
}

extension StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts4.Invoices.Request.Update.ShippingCost {
    @Form(keys: .snake)
    public struct ShippingRateData: Hashable, Sendable, Form.Coded {
        public var displayName: String
        public var deliveryEstimate: StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.DeliveryEstimate?
        public var fixedAmount: StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.FixedAmount?
        public var metadata: [String: String]?
        public var taxBehavior: StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.TaxBehavior?
        public var taxCode: String?
        public var type: String?

        public init(
            displayName: String,
            deliveryEstimate: StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.DeliveryEstimate? = nil,
            fixedAmount: StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.FixedAmount? = nil,
            metadata: [String: String]? = nil,
            taxBehavior: StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData.TaxBehavior? = nil,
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

extension StripeContracts4.Invoices.Request.Update.ShippingDetails {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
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

extension StripeContracts4.Invoices.Request.Update {
    @Form(keys: .snake)
    public struct AutomaticTax: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var liability: StripeContracts4.Invoices.Request.Update.AutomaticTax.Liability?

        public init(enabled: Bool, liability: StripeContracts4.Invoices.Request.Update.AutomaticTax.Liability? = nil) {
            self.enabled = enabled
            self.liability = liability
        }
    }
}

extension StripeContracts4.Invoices.Request.Update {
    public enum CollectionMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargeAutomatically = "charge_automatically"
        case sendInvoice = "send_invoice"
    }
}

extension StripeContracts4.Invoices.Request.Update {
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

extension StripeContracts4.Invoices.Request.Update {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var coupon: String?
        public var discount: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, discount: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.discount = discount
            self.promotionCode = promotionCode
        }
    }
}

extension StripeContracts4.Invoices.Request.Update {
    @Form(keys: .snake)
    public struct Issuer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.Request.Update.Issuer.TypeValue
        public var account: String?

        public init(type: StripeContracts4.Invoices.Request.Update.Issuer.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts4.Invoices.Request.Update {
    @Form(keys: .snake)
    public struct PaymentSettings: Hashable, Sendable, Form.Coded {
        public var defaultMandate: Stripe.Change<String>?
        public var paymentMethodOptions: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions?
        public var paymentMethodTypes: Stripe.Change<[StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodTypes]>?

        @inline(never)
        public init(
            defaultMandate: Stripe.Change<String>? = nil,
            paymentMethodOptions: StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodOptions? = nil,
            paymentMethodTypes: Stripe.Change<[StripeContracts4.Invoices.Request.Update.PaymentSettings.PaymentMethodTypes]>? = nil
        ) {
            self.defaultMandate = defaultMandate
            self.paymentMethodOptions = paymentMethodOptions
            self.paymentMethodTypes = paymentMethodTypes
        }
    }
}

extension StripeContracts4.Invoices.Request.Update {
    @Form(keys: .snake)
    public struct Rendering: Hashable, Sendable, Form.Coded {
        public var amountTaxDisplay: Stripe.Change<StripeContracts4.Invoices.Request.Update.Rendering.AmountTaxDisplay>?
        public var pdf: StripeContracts4.Invoices.Request.Update.Rendering.Pdf?
        public var template: String?
        public var templateVersion: Stripe.Change<Int64>?

        public init(
            amountTaxDisplay: Stripe.Change<StripeContracts4.Invoices.Request.Update.Rendering.AmountTaxDisplay>? = nil,
            pdf: StripeContracts4.Invoices.Request.Update.Rendering.Pdf? = nil,
            template: String? = nil,
            templateVersion: Stripe.Change<Int64>? = nil
        ) {
            self.amountTaxDisplay = amountTaxDisplay
            self.pdf = pdf
            self.template = template
            self.templateVersion = templateVersion
        }
    }
}

extension StripeContracts4.Invoices.Request.Update {
    @Form(keys: .snake)
    public struct ShippingCost: Hashable, Sendable, Form.Coded {
        public var shippingRate: String?
        public var shippingRateData: StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData?

        public init(shippingRate: String? = nil, shippingRateData: StripeContracts4.Invoices.Request.Update.ShippingCost.ShippingRateData? = nil) {
            self.shippingRate = shippingRate
            self.shippingRateData = shippingRateData
        }
    }
}

extension StripeContracts4.Invoices.Request.Update {
    @Form(keys: .snake)
    public struct ShippingDetails: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts4.Invoices.Request.Update.ShippingDetails.Address
        public var name: String
        public var phone: Stripe.Change<String>?

        public init(address: StripeContracts4.Invoices.Request.Update.ShippingDetails.Address, name: String, phone: Stripe.Change<String>? = nil) {
            self.address = address
            self.name = name
            self.phone = phone
        }
    }
}

extension StripeContracts4.Invoices.Request.Update {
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

extension StripeContracts4.Invoices.Request.AddLinesHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Invoices.Request.AddLinesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request.AddLines.Lines.PriceData.ProductData {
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

extension StripeContracts4.Invoices.Request.AddLines.Lines.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.AddLines.Lines.PriceData {
    @Form(keys: .snake)
    public struct ProductData: Hashable, Sendable, Form.Coded {
        public var name: String
        public var description: String?
        public var images: [String]?
        public var metadata: [String: String]?
        public var taxCode: String?
        public var taxDetails: StripeContracts4.Invoices.Request.AddLines.Lines.PriceData.ProductData.TaxDetails?
        public var unitLabel: String?

        public init(
            name: String,
            description: String? = nil,
            images: [String]? = nil,
            metadata: [String: String]? = nil,
            taxCode: String? = nil,
            taxDetails: StripeContracts4.Invoices.Request.AddLines.Lines.PriceData.ProductData.TaxDetails? = nil,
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

extension StripeContracts4.Invoices.Request.AddLines.Lines.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts4.Invoices.Request.AddLines.Lines.TaxAmounts.TaxRateData.JurisdictionLevel {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.AddLines.Lines.TaxAmounts.TaxRateData.TaxType {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.AddLines.Lines.TaxAmounts.TaxRateData {
    public enum JurisdictionLevel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case city
        case country
        case county
        case district
        case multiple
        case state
    }
}

extension StripeContracts4.Invoices.Request.AddLines.Lines.TaxAmounts.TaxRateData {
    public enum TaxType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case admissionsTax = "admissions_tax"
        case amusementTax = "amusement_tax"
        case attendanceTax = "attendance_tax"
        case communicationsTax = "communications_tax"
        case digitalExciseTax = "digital_excise_tax"
        case entertainmentTax = "entertainment_tax"
        case getFund = "get_fund"
        case grossReceiptsTax = "gross_receipts_tax"
        case gst
        case hospitalityTax = "hospitality_tax"
        case hst
        case igst
        case jct
        case leaseTax = "lease_tax"
        case luxuryTax = "luxury_tax"
        case massTransitParkingTax = "mass_transit_parking_tax"
        case nhil
        case parkingTax = "parking_tax"
        case pst
        case qst
        case resortTax = "resort_tax"
        case retailDeliveryFee = "retail_delivery_fee"
        case rst
        case salesTax = "sales_tax"
        case serviceTax = "service_tax"
        case tourismTax = "tourism_tax"
        case utilityUsersTax = "utility_users_tax"
        case vat
    }
}

extension StripeContracts4.Invoices.Request.AddLines.Lines.TaxAmounts.TaxabilityReason {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.AddLines.Lines.TaxAmounts {
    @Form(keys: .snake)
    public struct TaxRateData: Hashable, Sendable, Form.Coded {
        public var displayName: String
        public var inclusive: Bool
        public var percentage: Double
        public var country: String?
        public var description: String?
        public var jurisdiction: String?
        public var jurisdictionLevel: StripeContracts4.Invoices.Request.AddLines.Lines.TaxAmounts.TaxRateData.JurisdictionLevel?
        public var state: String?
        public var taxType: StripeContracts4.Invoices.Request.AddLines.Lines.TaxAmounts.TaxRateData.TaxType?

        public init(
            displayName: String,
            inclusive: Bool,
            percentage: Double,
            country: String? = nil,
            description: String? = nil,
            jurisdiction: String? = nil,
            jurisdictionLevel: StripeContracts4.Invoices.Request.AddLines.Lines.TaxAmounts.TaxRateData.JurisdictionLevel? = nil,
            state: String? = nil,
            taxType: StripeContracts4.Invoices.Request.AddLines.Lines.TaxAmounts.TaxRateData.TaxType? = nil
        ) {
            self.displayName = displayName
            self.inclusive = inclusive
            self.percentage = percentage
            self.country = country
            self.description = description
            self.jurisdiction = jurisdiction
            self.jurisdictionLevel = jurisdictionLevel
            self.state = state
            self.taxType = taxType
        }
    }
}

extension StripeContracts4.Invoices.Request.AddLines.Lines.TaxAmounts {
    public enum TaxabilityReason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customerExempt = "customer_exempt"
        case notCollecting = "not_collecting"
        case notSubjectToTax = "not_subject_to_tax"
        case notSupported = "not_supported"
        case portionProductExempt = "portion_product_exempt"
        case portionReducedRated = "portion_reduced_rated"
        case portionStandardRated = "portion_standard_rated"
        case productExempt = "product_exempt"
        case productExemptHoliday = "product_exempt_holiday"
        case proportionallyRated = "proportionally_rated"
        case reducedRated = "reduced_rated"
        case reverseCharge = "reverse_charge"
        case standardRated = "standard_rated"
        case taxableBasisReduced = "taxable_basis_reduced"
        case zeroRated = "zero_rated"
    }
}

extension StripeContracts4.Invoices.Request.AddLines.Lines {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var coupon: String?
        public var discount: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, discount: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.discount = discount
            self.promotionCode = promotionCode
        }
    }
}

extension StripeContracts4.Invoices.Request.AddLines.Lines {
    @Form(keys: .snake)
    public struct Period: Hashable, Sendable, Form.Coded {
        public var end: Int64
        public var start: Int64

        public init(end: Int64, start: Int64) {
            self.end = end
            self.start = start
        }
    }
}

extension StripeContracts4.Invoices.Request.AddLines.Lines {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String?
        public var productData: StripeContracts4.Invoices.Request.AddLines.Lines.PriceData.ProductData?
        public var taxBehavior: StripeContracts4.Invoices.Request.AddLines.Lines.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String? = nil,
            productData: StripeContracts4.Invoices.Request.AddLines.Lines.PriceData.ProductData? = nil,
            taxBehavior: StripeContracts4.Invoices.Request.AddLines.Lines.PriceData.TaxBehavior? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.currency = currency
            self.product = product
            self.productData = productData
            self.taxBehavior = taxBehavior
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts4.Invoices.Request.AddLines.Lines {
    @Form(keys: .snake)
    public struct Pricing: Hashable, Sendable, Form.Coded {
        public var price: String?

        public init(price: String? = nil) {
            self.price = price
        }
    }
}

extension StripeContracts4.Invoices.Request.AddLines.Lines {
    @Form(keys: .snake)
    public struct TaxAmounts: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var taxRateData: StripeContracts4.Invoices.Request.AddLines.Lines.TaxAmounts.TaxRateData
        public var taxableAmount: Int64
        public var taxabilityReason: StripeContracts4.Invoices.Request.AddLines.Lines.TaxAmounts.TaxabilityReason?

        public init(
            amount: Int64,
            taxRateData: StripeContracts4.Invoices.Request.AddLines.Lines.TaxAmounts.TaxRateData,
            taxableAmount: Int64,
            taxabilityReason: StripeContracts4.Invoices.Request.AddLines.Lines.TaxAmounts.TaxabilityReason? = nil
        ) {
            self.amount = amount
            self.taxRateData = taxRateData
            self.taxableAmount = taxableAmount
            self.taxabilityReason = taxabilityReason
        }
    }
}

extension StripeContracts4.Invoices.Request.AddLines {
    @Form(keys: .snake)
    public struct Lines: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var description: String?
        public var discountable: Bool?
        public var discounts: Stripe.Change<[StripeContracts4.Invoices.Request.AddLines.Lines.Discounts]>?
        public var invoiceItem: String?
        public var metadata: Stripe.Change<[String: String]>?
        public var period: StripeContracts4.Invoices.Request.AddLines.Lines.Period?
        public var priceData: StripeContracts4.Invoices.Request.AddLines.Lines.PriceData?
        public var pricing: StripeContracts4.Invoices.Request.AddLines.Lines.Pricing?
        public var quantity: Int64?
        public var quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var taxAmounts: Stripe.Change<[StripeContracts4.Invoices.Request.AddLines.Lines.TaxAmounts]>?
        public var taxRates: Stripe.Change<[String]>?

        public init(
            amount: Int64? = nil,
            description: String? = nil,
            discountable: Bool? = nil,
            discounts: Stripe.Change<[StripeContracts4.Invoices.Request.AddLines.Lines.Discounts]>? = nil,
            invoiceItem: String? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            period: StripeContracts4.Invoices.Request.AddLines.Lines.Period? = nil,
            priceData: StripeContracts4.Invoices.Request.AddLines.Lines.PriceData? = nil,
            pricing: StripeContracts4.Invoices.Request.AddLines.Lines.Pricing? = nil,
            quantity: Int64? = nil,
            quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            taxAmounts: Stripe.Change<[StripeContracts4.Invoices.Request.AddLines.Lines.TaxAmounts]>? = nil,
            taxRates: Stripe.Change<[String]>? = nil
        ) {
            self.amount = amount
            self.description = description
            self.discountable = discountable
            self.discounts = discounts
            self.invoiceItem = invoiceItem
            self.metadata = metadata
            self.period = period
            self.priceData = priceData
            self.pricing = pricing
            self.quantity = quantity
            self.quantityDecimal = quantityDecimal
            self.taxAmounts = taxAmounts
            self.taxRates = taxRates
        }
    }
}

extension StripeContracts4.Invoices.Request.AttachPaymentHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Invoices.Request.AttachPaymentHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request.FinalizeHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Invoices.Request.FinalizeHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request.MarkUncollectibleHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Invoices.Request.MarkUncollectibleHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request.PayHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Invoices.Request.PayHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request.RemoveLinesHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Invoices.Request.RemoveLinesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request.RemoveLines.Lines.Behavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.RemoveLines.Lines {
    public enum Behavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case delete
        case unassign
    }
}

extension StripeContracts4.Invoices.Request.RemoveLines {
    @Form(keys: .snake)
    public struct Lines: Hashable, Sendable, Form.Coded {
        public var behavior: StripeContracts4.Invoices.Request.RemoveLines.Lines.Behavior
        public var id: String

        public init(behavior: StripeContracts4.Invoices.Request.RemoveLines.Lines.Behavior, id: String) {
            self.behavior = behavior
            self.id = id
        }
    }
}

extension StripeContracts4.Invoices.Request.SendHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Invoices.Request.SendHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request.UpdateLinesHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Invoices.Request.UpdateLinesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Request.UpdateLines.Lines.PriceData.ProductData {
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

extension StripeContracts4.Invoices.Request.UpdateLines.Lines.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.UpdateLines.Lines.PriceData {
    @Form(keys: .snake)
    public struct ProductData: Hashable, Sendable, Form.Coded {
        public var name: String
        public var description: String?
        public var images: [String]?
        public var metadata: [String: String]?
        public var taxCode: String?
        public var taxDetails: StripeContracts4.Invoices.Request.UpdateLines.Lines.PriceData.ProductData.TaxDetails?
        public var unitLabel: String?

        public init(
            name: String,
            description: String? = nil,
            images: [String]? = nil,
            metadata: [String: String]? = nil,
            taxCode: String? = nil,
            taxDetails: StripeContracts4.Invoices.Request.UpdateLines.Lines.PriceData.ProductData.TaxDetails? = nil,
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

extension StripeContracts4.Invoices.Request.UpdateLines.Lines.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts4.Invoices.Request.UpdateLines.Lines.TaxAmounts.TaxRateData.JurisdictionLevel {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.UpdateLines.Lines.TaxAmounts.TaxRateData.TaxType {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.UpdateLines.Lines.TaxAmounts.TaxRateData {
    public enum JurisdictionLevel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case city
        case country
        case county
        case district
        case multiple
        case state
    }
}

extension StripeContracts4.Invoices.Request.UpdateLines.Lines.TaxAmounts.TaxRateData {
    public enum TaxType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case admissionsTax = "admissions_tax"
        case amusementTax = "amusement_tax"
        case attendanceTax = "attendance_tax"
        case communicationsTax = "communications_tax"
        case digitalExciseTax = "digital_excise_tax"
        case entertainmentTax = "entertainment_tax"
        case getFund = "get_fund"
        case grossReceiptsTax = "gross_receipts_tax"
        case gst
        case hospitalityTax = "hospitality_tax"
        case hst
        case igst
        case jct
        case leaseTax = "lease_tax"
        case luxuryTax = "luxury_tax"
        case massTransitParkingTax = "mass_transit_parking_tax"
        case nhil
        case parkingTax = "parking_tax"
        case pst
        case qst
        case resortTax = "resort_tax"
        case retailDeliveryFee = "retail_delivery_fee"
        case rst
        case salesTax = "sales_tax"
        case serviceTax = "service_tax"
        case tourismTax = "tourism_tax"
        case utilityUsersTax = "utility_users_tax"
        case vat
    }
}

extension StripeContracts4.Invoices.Request.UpdateLines.Lines.TaxAmounts.TaxabilityReason {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Request.UpdateLines.Lines.TaxAmounts {
    @Form(keys: .snake)
    public struct TaxRateData: Hashable, Sendable, Form.Coded {
        public var displayName: String
        public var inclusive: Bool
        public var percentage: Double
        public var country: String?
        public var description: String?
        public var jurisdiction: String?
        public var jurisdictionLevel: StripeContracts4.Invoices.Request.UpdateLines.Lines.TaxAmounts.TaxRateData.JurisdictionLevel?
        public var state: String?
        public var taxType: StripeContracts4.Invoices.Request.UpdateLines.Lines.TaxAmounts.TaxRateData.TaxType?

        public init(
            displayName: String,
            inclusive: Bool,
            percentage: Double,
            country: String? = nil,
            description: String? = nil,
            jurisdiction: String? = nil,
            jurisdictionLevel: StripeContracts4.Invoices.Request.UpdateLines.Lines.TaxAmounts.TaxRateData.JurisdictionLevel? = nil,
            state: String? = nil,
            taxType: StripeContracts4.Invoices.Request.UpdateLines.Lines.TaxAmounts.TaxRateData.TaxType? = nil
        ) {
            self.displayName = displayName
            self.inclusive = inclusive
            self.percentage = percentage
            self.country = country
            self.description = description
            self.jurisdiction = jurisdiction
            self.jurisdictionLevel = jurisdictionLevel
            self.state = state
            self.taxType = taxType
        }
    }
}

extension StripeContracts4.Invoices.Request.UpdateLines.Lines.TaxAmounts {
    public enum TaxabilityReason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customerExempt = "customer_exempt"
        case notCollecting = "not_collecting"
        case notSubjectToTax = "not_subject_to_tax"
        case notSupported = "not_supported"
        case portionProductExempt = "portion_product_exempt"
        case portionReducedRated = "portion_reduced_rated"
        case portionStandardRated = "portion_standard_rated"
        case productExempt = "product_exempt"
        case productExemptHoliday = "product_exempt_holiday"
        case proportionallyRated = "proportionally_rated"
        case reducedRated = "reduced_rated"
        case reverseCharge = "reverse_charge"
        case standardRated = "standard_rated"
        case taxableBasisReduced = "taxable_basis_reduced"
        case zeroRated = "zero_rated"
    }
}

extension StripeContracts4.Invoices.Request.UpdateLines.Lines {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var coupon: String?
        public var discount: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, discount: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.discount = discount
            self.promotionCode = promotionCode
        }
    }
}

extension StripeContracts4.Invoices.Request.UpdateLines.Lines {
    @Form(keys: .snake)
    public struct Period: Hashable, Sendable, Form.Coded {
        public var end: Int64
        public var start: Int64

        public init(end: Int64, start: Int64) {
            self.end = end
            self.start = start
        }
    }
}

extension StripeContracts4.Invoices.Request.UpdateLines.Lines {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String?
        public var productData: StripeContracts4.Invoices.Request.UpdateLines.Lines.PriceData.ProductData?
        public var taxBehavior: StripeContracts4.Invoices.Request.UpdateLines.Lines.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String? = nil,
            productData: StripeContracts4.Invoices.Request.UpdateLines.Lines.PriceData.ProductData? = nil,
            taxBehavior: StripeContracts4.Invoices.Request.UpdateLines.Lines.PriceData.TaxBehavior? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.currency = currency
            self.product = product
            self.productData = productData
            self.taxBehavior = taxBehavior
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts4.Invoices.Request.UpdateLines.Lines {
    @Form(keys: .snake)
    public struct Pricing: Hashable, Sendable, Form.Coded {
        public var price: String?

        public init(price: String? = nil) {
            self.price = price
        }
    }
}

extension StripeContracts4.Invoices.Request.UpdateLines.Lines {
    @Form(keys: .snake)
    public struct TaxAmounts: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var taxRateData: StripeContracts4.Invoices.Request.UpdateLines.Lines.TaxAmounts.TaxRateData
        public var taxableAmount: Int64
        public var taxabilityReason: StripeContracts4.Invoices.Request.UpdateLines.Lines.TaxAmounts.TaxabilityReason?

        public init(
            amount: Int64,
            taxRateData: StripeContracts4.Invoices.Request.UpdateLines.Lines.TaxAmounts.TaxRateData,
            taxableAmount: Int64,
            taxabilityReason: StripeContracts4.Invoices.Request.UpdateLines.Lines.TaxAmounts.TaxabilityReason? = nil
        ) {
            self.amount = amount
            self.taxRateData = taxRateData
            self.taxableAmount = taxableAmount
            self.taxabilityReason = taxabilityReason
        }
    }
}

extension StripeContracts4.Invoices.Request.UpdateLines {
    @Form(keys: .snake)
    public struct Lines: Hashable, Sendable, Form.Coded {
        public var id: String
        public var amount: Int64?
        public var description: String?
        public var discountable: Bool?
        public var discounts: Stripe.Change<[StripeContracts4.Invoices.Request.UpdateLines.Lines.Discounts]>?
        public var metadata: Stripe.Change<[String: String]>?
        public var period: StripeContracts4.Invoices.Request.UpdateLines.Lines.Period?
        public var priceData: StripeContracts4.Invoices.Request.UpdateLines.Lines.PriceData?
        public var pricing: StripeContracts4.Invoices.Request.UpdateLines.Lines.Pricing?
        public var quantity: Int64?
        public var quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var taxAmounts: Stripe.Change<[StripeContracts4.Invoices.Request.UpdateLines.Lines.TaxAmounts]>?
        public var taxRates: Stripe.Change<[String]>?

        public init(
            id: String,
            amount: Int64? = nil,
            description: String? = nil,
            discountable: Bool? = nil,
            discounts: Stripe.Change<[StripeContracts4.Invoices.Request.UpdateLines.Lines.Discounts]>? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            period: StripeContracts4.Invoices.Request.UpdateLines.Lines.Period? = nil,
            priceData: StripeContracts4.Invoices.Request.UpdateLines.Lines.PriceData? = nil,
            pricing: StripeContracts4.Invoices.Request.UpdateLines.Lines.Pricing? = nil,
            quantity: Int64? = nil,
            quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            taxAmounts: Stripe.Change<[StripeContracts4.Invoices.Request.UpdateLines.Lines.TaxAmounts]>? = nil,
            taxRates: Stripe.Change<[String]>? = nil
        ) {
            self.id = id
            self.amount = amount
            self.description = description
            self.discountable = discountable
            self.discounts = discounts
            self.metadata = metadata
            self.period = period
            self.priceData = priceData
            self.pricing = pricing
            self.quantity = quantity
            self.quantityDecimal = quantityDecimal
            self.taxAmounts = taxAmounts
            self.taxRates = taxRates
        }
    }
}

extension StripeContracts4.Invoices.Request.VoidHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Invoices.Request.VoidHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
