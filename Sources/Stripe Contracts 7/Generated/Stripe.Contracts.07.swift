public import Coder
import Coder_Macros
public import Form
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
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_7

extension StripeContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SetupIntents: SetupIntents.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts7.SetupIntents.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts7.SetupIntents.Reply.List
            func create(_ headers: StripeContracts7.SetupIntents.Request.CreateHeaders, _ request: StripeContracts7.SetupIntents.Request.Create) async throws(Stripe.Failure) -> Stripe.SetupIntent
            func get(intent: String, _ query: StripeContracts7.SetupIntents.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.SetupIntent
            func update(
                intent: String,
                _ headers: StripeContracts7.SetupIntents.Request.UpdateHeaders,
                _ request: StripeContracts7.SetupIntents.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.SetupIntent
            func cancel(
                intent: String,
                _ headers: StripeContracts7.SetupIntents.Request.CancelHeaders,
                _ request: StripeContracts7.SetupIntents.Request.Cancel
            ) async throws(Stripe.Failure) -> Stripe.SetupIntent
            func confirm(
                intent: String,
                _ headers: StripeContracts7.SetupIntents.Request.ConfirmHeaders,
                _ request: StripeContracts7.SetupIntents.Request.Confirm
            ) async throws(Stripe.Failure) -> Stripe.SetupIntent
            func verifyMicrodeposits(
                intent: String,
                _ headers: StripeContracts7.SetupIntents.Request.VerifyMicrodepositsHeaders,
                _ request: StripeContracts7.SetupIntents.Request.VerifyMicrodeposits
            ) async throws(Stripe.Failure) -> Stripe.SetupIntent
        }
    }
}

extension StripeContracts7.SetupIntents: HTTP.Interface {}

extension StripeContracts7.SetupIntents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/setup_intents"
        HTTP.Query.form(StripeContracts7.SetupIntents.Request.ListQuery.self)
    }
}

extension StripeContracts7.SetupIntents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/setup_intents"
        HTTP.Header.record(StripeContracts7.SetupIntents.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts7.SetupIntents.Request.Create.self)
    }
}

extension StripeContracts7.SetupIntents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/setup_intents"
        \.intent
        HTTP.Query.form(StripeContracts7.SetupIntents.Request.GetQuery.self)
    }
}

extension StripeContracts7.SetupIntents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/setup_intents"
        \.intent
        HTTP.Header.record(StripeContracts7.SetupIntents.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts7.SetupIntents.Request.Update.self)
    }
}

extension StripeContracts7.SetupIntents.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/setup_intents"
        \.intent
        "cancel"
        HTTP.Header.record(StripeContracts7.SetupIntents.Request.CancelHeaders.self)
        HTTP.Body.form(StripeContracts7.SetupIntents.Request.Cancel.self)
    }
}

extension StripeContracts7.SetupIntents.Confirm: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/setup_intents"
        \.intent
        "confirm"
        HTTP.Header.record(StripeContracts7.SetupIntents.Request.ConfirmHeaders.self)
        HTTP.Body.form(StripeContracts7.SetupIntents.Request.Confirm.self)
    }
}

extension StripeContracts7.SetupIntents.VerifyMicrodeposits: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/setup_intents"
        \.intent
        "verify_microdeposits"
        HTTP.Header.record(StripeContracts7.SetupIntents.Request.VerifyMicrodepositsHeaders.self)
        HTTP.Body.form(StripeContracts7.SetupIntents.Request.VerifyMicrodeposits.self)
    }
}

extension StripeContracts7.SetupIntents {
    public enum Request {}
}

extension StripeContracts7.SetupIntents.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var attachToSelf: Bool?
        public var created: StripeContracts7.SetupIntents.Request.ListQuery.Created?
        public var customer: String?
        public var customerAccount: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var paymentMethod: String?
        public var startingAfter: String?

        public init(
            attachToSelf: Bool? = nil,
            created: StripeContracts7.SetupIntents.Request.ListQuery.Created? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            paymentMethod: String? = nil,
            startingAfter: String? = nil
        ) {
            self.attachToSelf = attachToSelf
            self.created = created
            self.customer = customer
            self.customerAccount = customerAccount
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.paymentMethod = paymentMethod
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts7.SetupIntents.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.SetupIntents.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var allowedPaymentMethodTypes: [StripeContracts7.SetupIntents.Request.Create.AllowedPaymentMethodTypes]?
        public var attachToSelf: Bool?
        public var automaticPaymentMethods: StripeContracts7.SetupIntents.Request.Create.AutomaticPaymentMethods?
        public var confirm: Bool?
        public var confirmationToken: String?
        public var customer: String?
        public var customerAccount: String?
        public var description: String?
        public var excludedPaymentMethodTypes: [StripeContracts7.SetupIntents.Request.Create.ExcludedPaymentMethodTypes]?
        public var expand: [String]?
        public var flowDirections: [StripeContracts7.SetupIntents.Request.Create.FlowDirections]?
        public var mandateData: Stripe.Change<StripeContracts7.SetupIntents.Request.Create.MandateData>?
        public var metadata: [String: String]?
        public var onBehalfOf: String?
        public var paymentMethod: String?
        public var paymentMethodConfiguration: String?
        public var paymentMethodData: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData?
        public var paymentMethodOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions?
        public var radarOptions: StripeContracts7.SetupIntents.Request.Create.RadarOptions?
        public var returnUrl: String?
        public var singleUse: StripeContracts7.SetupIntents.Request.Create.SingleUse?
        public var usage: StripeContracts7.SetupIntents.Request.Create.Usage?
        public var useStripeSdk: Bool?

        @inline(never)
        public init(
            allowedPaymentMethodTypes: [StripeContracts7.SetupIntents.Request.Create.AllowedPaymentMethodTypes]? = nil,
            attachToSelf: Bool? = nil,
            automaticPaymentMethods: StripeContracts7.SetupIntents.Request.Create.AutomaticPaymentMethods? = nil,
            confirm: Bool? = nil,
            confirmationToken: String? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            description: String? = nil,
            excludedPaymentMethodTypes: [StripeContracts7.SetupIntents.Request.Create.ExcludedPaymentMethodTypes]? = nil,
            expand: [String]? = nil,
            flowDirections: [StripeContracts7.SetupIntents.Request.Create.FlowDirections]? = nil,
            mandateData: Stripe.Change<StripeContracts7.SetupIntents.Request.Create.MandateData>? = nil,
            metadata: [String: String]? = nil,
            onBehalfOf: String? = nil,
            paymentMethod: String? = nil,
            paymentMethodConfiguration: String? = nil,
            paymentMethodData: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData? = nil,
            paymentMethodOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions? = nil,
            radarOptions: StripeContracts7.SetupIntents.Request.Create.RadarOptions? = nil,
            returnUrl: String? = nil,
            singleUse: StripeContracts7.SetupIntents.Request.Create.SingleUse? = nil,
            usage: StripeContracts7.SetupIntents.Request.Create.Usage? = nil,
            useStripeSdk: Bool? = nil
        ) {
            self.allowedPaymentMethodTypes = allowedPaymentMethodTypes
            self.attachToSelf = attachToSelf
            self.automaticPaymentMethods = automaticPaymentMethods
            self.confirm = confirm
            self.confirmationToken = confirmationToken
            self.customer = customer
            self.customerAccount = customerAccount
            self.description = description
            self.excludedPaymentMethodTypes = excludedPaymentMethodTypes
            self.expand = expand
            self.flowDirections = flowDirections
            self.mandateData = mandateData
            self.metadata = metadata
            self.onBehalfOf = onBehalfOf
            self.paymentMethod = paymentMethod
            self.paymentMethodConfiguration = paymentMethodConfiguration
            self.paymentMethodData = paymentMethodData
            self.paymentMethodOptions = paymentMethodOptions
            self.radarOptions = radarOptions
            self.returnUrl = returnUrl
            self.singleUse = singleUse
            self.usage = usage
            self.useStripeSdk = useStripeSdk
        }
    }
}

extension StripeContracts7.SetupIntents.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var clientSecret: String?
        public var expand: [String]?

        public init(clientSecret: String? = nil, expand: [String]? = nil) {
            self.clientSecret = clientSecret
            self.expand = expand
        }
    }
}

extension StripeContracts7.SetupIntents.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.SetupIntents.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var allowedPaymentMethodTypes: Stripe.Change<[StripeContracts7.SetupIntents.Request.Update.AllowedPaymentMethodTypes]>?
        public var attachToSelf: Bool?
        public var customer: String?
        public var customerAccount: String?
        public var description: String?
        public var excludedPaymentMethodTypes: Stripe.Change<[StripeContracts7.SetupIntents.Request.Update.ExcludedPaymentMethodTypes]>?
        public var expand: [String]?
        public var flowDirections: [StripeContracts7.SetupIntents.Request.Update.FlowDirections]?
        public var metadata: Stripe.Change<[String: String]>?
        public var paymentMethod: String?
        public var paymentMethodConfiguration: String?
        public var paymentMethodData: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData?
        public var paymentMethodOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions?

        @inline(never)
        public init(
            allowedPaymentMethodTypes: Stripe.Change<[StripeContracts7.SetupIntents.Request.Update.AllowedPaymentMethodTypes]>? = nil,
            attachToSelf: Bool? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            description: String? = nil,
            excludedPaymentMethodTypes: Stripe.Change<[StripeContracts7.SetupIntents.Request.Update.ExcludedPaymentMethodTypes]>? = nil,
            expand: [String]? = nil,
            flowDirections: [StripeContracts7.SetupIntents.Request.Update.FlowDirections]? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            paymentMethod: String? = nil,
            paymentMethodConfiguration: String? = nil,
            paymentMethodData: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData? = nil,
            paymentMethodOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions? = nil
        ) {
            self.allowedPaymentMethodTypes = allowedPaymentMethodTypes
            self.attachToSelf = attachToSelf
            self.customer = customer
            self.customerAccount = customerAccount
            self.description = description
            self.excludedPaymentMethodTypes = excludedPaymentMethodTypes
            self.expand = expand
            self.flowDirections = flowDirections
            self.metadata = metadata
            self.paymentMethod = paymentMethod
            self.paymentMethodConfiguration = paymentMethodConfiguration
            self.paymentMethodData = paymentMethodData
            self.paymentMethodOptions = paymentMethodOptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.SetupIntents.Request {
    @Form(keys: .snake)
    public struct Cancel: Hashable, Sendable, Form.Coded {
        public var cancellationReason: StripeContracts7.SetupIntents.Request.Cancel.CancellationReason?
        public var expand: [String]?

        public init(cancellationReason: StripeContracts7.SetupIntents.Request.Cancel.CancellationReason? = nil, expand: [String]? = nil) {
            self.cancellationReason = cancellationReason
            self.expand = expand
        }
    }
}

extension StripeContracts7.SetupIntents.Request {
    public struct ConfirmHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.SetupIntents.Request {
    @Form(keys: .snake)
    public struct Confirm: Hashable, Sendable, Form.Coded {
        public var allowedPaymentMethodTypes: [StripeContracts7.SetupIntents.Request.Confirm.AllowedPaymentMethodTypes]?
        public var clientSecret: String?
        public var confirmationToken: String?
        public var expand: [String]?
        public var mandateData: Stripe.Change<StripeContracts7.SetupIntents.Request.Confirm.MandateData>?
        public var paymentMethod: String?
        public var paymentMethodData: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData?
        public var paymentMethodOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions?
        public var radarOptions: StripeContracts7.SetupIntents.Request.Confirm.RadarOptions?
        public var returnUrl: String?
        public var useStripeSdk: Bool?

        @inline(never)
        public init(
            allowedPaymentMethodTypes: [StripeContracts7.SetupIntents.Request.Confirm.AllowedPaymentMethodTypes]? = nil,
            clientSecret: String? = nil,
            confirmationToken: String? = nil,
            expand: [String]? = nil,
            mandateData: Stripe.Change<StripeContracts7.SetupIntents.Request.Confirm.MandateData>? = nil,
            paymentMethod: String? = nil,
            paymentMethodData: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData? = nil,
            paymentMethodOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions? = nil,
            radarOptions: StripeContracts7.SetupIntents.Request.Confirm.RadarOptions? = nil,
            returnUrl: String? = nil,
            useStripeSdk: Bool? = nil
        ) {
            self.allowedPaymentMethodTypes = allowedPaymentMethodTypes
            self.clientSecret = clientSecret
            self.confirmationToken = confirmationToken
            self.expand = expand
            self.mandateData = mandateData
            self.paymentMethod = paymentMethod
            self.paymentMethodData = paymentMethodData
            self.paymentMethodOptions = paymentMethodOptions
            self.radarOptions = radarOptions
            self.returnUrl = returnUrl
            self.useStripeSdk = useStripeSdk
        }
    }
}

extension StripeContracts7.SetupIntents.Request {
    public struct VerifyMicrodepositsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.SetupIntents.Request {
    @Form(keys: .snake)
    public struct VerifyMicrodeposits: Hashable, Sendable, Form.Coded {
        public var amounts: [Int64]?
        public var clientSecret: String?
        public var descriptorCode: String?
        public var expand: [String]?

        public init(amounts: [Int64]? = nil, clientSecret: String? = nil, descriptorCode: String? = nil, expand: [String]? = nil) {
            self.amounts = amounts
            self.clientSecret = clientSecret
            self.descriptorCode = descriptorCode
            self.expand = expand
        }
    }
}

extension StripeContracts7.SetupIntents {
    public enum Reply {}
}

extension StripeContracts7.SetupIntents.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.SetupIntent]
        public var hasMore: Bool
        public let object: StripeContracts7.SetupIntents.Reply.List.Object
        public var url: String

        public init(data: [Stripe.SetupIntent], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.SetupIntent], hasMore: Bool, object: StripeContracts7.SetupIntents.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts7.SetupIntents.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts7.SetupIntents.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts7.SetupIntents.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts7.SetupIntents.Request.ListQuery.Created {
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

extension StripeContracts7.SetupIntents.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts7.SetupIntents.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts7.SetupIntents.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts7.SetupIntents.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.SetupIntents.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.AllowedPaymentMethodTypes {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.AutomaticPaymentMethods.AllowRedirects {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.AutomaticPaymentMethods {
    public enum AllowRedirects: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case never
    }
}

extension StripeContracts7.SetupIntents.Request.Create.ExcludedPaymentMethodTypes {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.FlowDirections {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.MandateData.CustomerAcceptance.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.MandateData.CustomerAcceptance {
    @Form(keys: .snake)
    public struct Online: Hashable, Sendable, Form.Coded {
        public var ipAddress: String
        public var userAgent: String

        public init(ipAddress: String, userAgent: String) {
            self.ipAddress = ipAddress
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.MandateData.CustomerAcceptance {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offline
        case online
    }
}

extension StripeContracts7.SetupIntents.Request.Create.MandateData {
    @Form(keys: .snake)
    public struct CustomerAcceptance: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SetupIntents.Request.Create.MandateData.CustomerAcceptance.TypeValue
        public var acceptedAt: Int64?
        public var offline: [String: String]?
        public var online: StripeContracts7.SetupIntents.Request.Create.MandateData.CustomerAcceptance.Online?

        public init(
            type: StripeContracts7.SetupIntents.Request.Create.MandateData.CustomerAcceptance.TypeValue,
            acceptedAt: Int64? = nil,
            offline: [String: String]? = nil,
            online: StripeContracts7.SetupIntents.Request.Create.MandateData.CustomerAcceptance.Online? = nil
        ) {
            self.type = type
            self.acceptedAt = acceptedAt
            self.offline = offline
            self.online = online
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.AllowRedisplay {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.BillingDetails {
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

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Eps.Bank {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Eps {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case arzteUndApothekerBank = "arzte_und_apotheker_bank"
        case austrianAnadiBankAg = "austrian_anadi_bank_ag"
        case bankAustria = "bank_austria"
        case bankhausCarlSpangler = "bankhaus_carl_spangler"
        case bankhausSchelhammerUndSchatteraAg = "bankhaus_schelhammer_und_schattera_ag"
        case bawagPskAg = "bawag_psk_ag"
        case bksBankAg = "bks_bank_ag"
        case brullKallmusBankAg = "brull_kallmus_bank_ag"
        case btvVierLanderBank = "btv_vier_lander_bank"
        case capitalBankGraweGruppeAg = "capital_bank_grawe_gruppe_ag"
        case deutscheBankAg = "deutsche_bank_ag"
        case dolomitenbank
        case easybankAg = "easybank_ag"
        case ersteBankUndSparkassen = "erste_bank_und_sparkassen"
        case hypoAlpeadriabankInternationalAg = "hypo_alpeadriabank_international_ag"
        case hypoBankBurgenlandAktiengesellschaft = "hypo_bank_burgenland_aktiengesellschaft"
        case hypoNoeLbFurNiederosterreichUWien = "hypo_noe_lb_fur_niederosterreich_u_wien"
        case hypoOberosterreichSalzburgSteiermark = "hypo_oberosterreich_salzburg_steiermark"
        case hypoTirolBankAg = "hypo_tirol_bank_ag"
        case hypoVorarlbergBankAg = "hypo_vorarlberg_bank_ag"
        case marchfelderBank = "marchfelder_bank"
        case oberbankAg = "oberbank_ag"
        case raiffeisenBankengruppeOsterreich = "raiffeisen_bankengruppe_osterreich"
        case schoellerbankAg = "schoellerbank_ag"
        case spardaBankWien = "sparda_bank_wien"
        case volksbankGruppe = "volksbank_gruppe"
        case volkskreditbankAg = "volkskreditbank_ag"
        case vrBankBraunau = "vr_bank_braunau"
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Fpx.Bank {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Fpx {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case affinBank = "affin_bank"
        case agrobank
        case allianceBank = "alliance_bank"
        case ambank
        case bankIslam = "bank_islam"
        case bankMuamalat = "bank_muamalat"
        case bankOfChina = "bank_of_china"
        case bankRakyat = "bank_rakyat"
        case bnpParibas = "bnp_paribas"
        case bsn
        case cimb
        case citibank
        case deutscheBank = "deutsche_bank"
        case hongLeongBank = "hong_leong_bank"
        case hsbc
        case kfh
        case maybank2e
        case maybank2u
        case mbsbBank = "mbsb_bank"
        case ocbc
        case pbEnterprise = "pb_enterprise"
        case publicBank = "public_bank"
        case rhb
        case standardChartered = "standard_chartered"
        case uob
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Ideal.Bank {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Ideal {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case abnAmro = "abn_amro"
        case adyen
        case asnBank = "asn_bank"
        case bunq
        case buut
        case finom
        case handelsbanken
        case ing
        case knab
        case mollie
        case moneyou
        case n26
        case nn
        case rabobank
        case regiobank
        case revolut
        case snsBank = "sns_bank"
        case triodosBank = "triodos_bank"
        case vanLanschot = "van_lanschot"
        case yoursafe
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Klarna {
    @Form(keys: .snake)
    public struct Dob: Hashable, Sendable, Form.Coded {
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

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.NaverPay.Funding {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.NaverPay {
    public enum Funding: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case points
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.P24.Bank {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.P24 {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case aliorBank = "alior_bank"
        case bankMillennium = "bank_millennium"
        case bankNowyBfgSa = "bank_nowy_bfg_sa"
        case bankPekaoSa = "bank_pekao_sa"
        case bankiSpbdzielcze = "banki_spbdzielcze"
        case blik
        case bnpParibas = "bnp_paribas"
        case boz
        case citiHandlowy = "citi_handlowy"
        case creditAgricole = "credit_agricole"
        case envelobank
        case etransferPocztowy24 = "etransfer_pocztowy24"
        case getinBank = "getin_bank"
        case ideabank
        case ing
        case inteligo
        case mbankMtransfer = "mbank_mtransfer"
        case nestPrzelew = "nest_przelew"
        case noblePay = "noble_pay"
        case pbacZIpko = "pbac_z_ipko"
        case plusBank = "plus_bank"
        case santanderPrzelew24 = "santander_przelew24"
        case tmobileUsbugiBankowe = "tmobile_usbugi_bankowe"
        case toyotaBank = "toyota_bank"
        case velobank
        case volkswagenBank = "volkswagen_bank"
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Sofort.Country {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Sofort {
    public enum Country: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case at = "AT"
        case be = "BE"
        case de = "DE"
        case es = "ES"
        case it = "IT"
        case nl = "NL"
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Upi.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Upi.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Upi {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Upi.MandateOptions.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(
            amount: Int64? = nil,
            amountType: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Upi.MandateOptions.AmountType? = nil,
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

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.UsBankAccount.AccountHolderType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.UsBankAccount.AccountType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.UsBankAccount {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case individual
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.UsBankAccount {
    public enum AccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct AcssDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var institutionNumber: String
        public var transitNumber: String

        public init(accountNumber: String, institutionNumber: String, transitNumber: String) {
            self.accountNumber = accountNumber
            self.institutionNumber = institutionNumber
            self.transitNumber = transitNumber
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData {
    public enum AllowRedisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case limited
        case unspecified
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct AuBecsDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var bsbNumber: String

        public init(accountNumber: String, bsbNumber: String) {
            self.accountNumber = accountNumber
            self.bsbNumber = bsbNumber
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct BacsDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String?
        public var sortCode: String?

        public init(accountNumber: String? = nil, sortCode: String? = nil) {
            self.accountNumber = accountNumber
            self.sortCode = sortCode
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct BillingDetails: Hashable, Sendable, Form.Coded {
        public var address: Stripe.Change<StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.BillingDetails.Address>?
        public var email: Stripe.Change<String>?
        public var name: Stripe.Change<String>?
        public var phone: Stripe.Change<String>?
        public var taxId: String?

        public init(
            address: Stripe.Change<StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.BillingDetails.Address>? = nil,
            email: Stripe.Change<String>? = nil,
            name: Stripe.Change<String>? = nil,
            phone: Stripe.Change<String>? = nil,
            taxId: String? = nil
        ) {
            self.address = address
            self.email = email
            self.name = name
            self.phone = phone
            self.taxId = taxId
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Boleto: Hashable, Sendable, Form.Coded {
        public var taxId: String

        public init(taxId: String) {
            self.taxId = taxId
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Eps: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Eps.Bank?

        public init(bank: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Eps.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Fpx: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Fpx.Bank

        public init(bank: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Fpx.Bank) {
            self.bank = bank
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Ideal: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Ideal.Bank?

        public init(bank: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Ideal.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var dob: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Klarna.Dob?

        public init(dob: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Klarna.Dob? = nil) {
            self.dob = dob
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct NaverPay: Hashable, Sendable, Form.Coded {
        public var funding: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.NaverPay.Funding?

        public init(funding: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.NaverPay.Funding? = nil) {
            self.funding = funding
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct NzBankAccount: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var bankCode: String
        public var branchCode: String
        public var suffix: String
        public var accountHolderName: String?
        public var reference: String?

        public init(accountNumber: String, bankCode: String, branchCode: String, suffix: String, accountHolderName: String? = nil, reference: String? = nil) {
            self.accountNumber = accountNumber
            self.bankCode = bankCode
            self.branchCode = branchCode
            self.suffix = suffix
            self.accountHolderName = accountHolderName
            self.reference = reference
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct P24: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.P24.Bank?

        public init(bank: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.P24.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Payto: Hashable, Sendable, Form.Coded {
        public var accountNumber: String?
        public var bsbNumber: String?
        public var payId: String?

        public init(accountNumber: String? = nil, bsbNumber: String? = nil, payId: String? = nil) {
            self.accountNumber = accountNumber
            self.bsbNumber = bsbNumber
            self.payId = payId
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct RadarOptions: Hashable, Sendable, Form.Coded {
        public var session: String?

        public init(session: String? = nil) {
            self.session = session
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct SepaDebit: Hashable, Sendable, Form.Coded {
        public var iban: String

        public init(iban: String) {
            self.iban = iban
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Sofort: Hashable, Sendable, Form.Coded {
        public var country: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Sofort.Country

        public init(country: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Sofort.Country) {
            self.country = country
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Upi.MandateOptions?

        public init(mandateOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Upi.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var accountHolderType: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.UsBankAccount.AccountHolderType?
        public var accountNumber: String?
        public var accountType: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.UsBankAccount.AccountType?
        public var financialConnectionsAccount: String?
        public var routingNumber: String?
        public var token: String?

        public init(
            accountHolderType: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.UsBankAccount.AccountHolderType? = nil,
            accountNumber: String? = nil,
            accountType: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.UsBankAccount.AccountType? = nil,
            financialConnectionsAccount: String? = nil,
            routingNumber: String? = nil,
            token: String? = nil
        ) {
            self.accountHolderType = accountHolderType
            self.accountNumber = accountNumber
            self.accountType = accountType
            self.financialConnectionsAccount = financialConnectionsAccount
            self.routingNumber = routingNumber
            self.token = token
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit.Currency {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.DefaultFor {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum DefaultFor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoice
        case subscription
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum PaymentSchedule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case combined
        case interval
        case sporadic
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum TransactionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case business
        case personal
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit {
    public enum Currency: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cad
        case usd
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var customMandateUrl: Stripe.Change<String>?
        public var defaultFor: [StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.DefaultFor]?
        public var intervalDescription: String?
        public var paymentSchedule: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule?
        public var transactionType: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType?

        public init(
            customMandateUrl: Stripe.Change<String>? = nil,
            defaultFor: [StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.DefaultFor]? = nil,
            intervalDescription: String? = nil,
            paymentSchedule: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule? = nil,
            transactionType: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType? = nil
        ) {
            self.customMandateUrl = customMandateUrl
            self.defaultFor = defaultFor
            self.intervalDescription = intervalDescription
            self.paymentSchedule = paymentSchedule
            self.transactionType = transactionType
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.BacsDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var referencePrefix: Stripe.Change<String>?

        public init(referencePrefix: Stripe.Change<String>? = nil) {
            self.referencePrefix = referencePrefix
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Blik {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var expiresAt: Int64?

        public init(expiresAt: Int64? = nil) {
            self.expiresAt = expiresAt
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.MandateOptions.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.MandateOptions {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case sporadic
        case week
        case year
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.Network {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.RequestThreeDSecure {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.SetupCredentialUsage {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.AresTransStatus {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.ElectronicCommerceIndicator {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires.CbAvalgo {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires {
    public enum CbAvalgo: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _0 = "0"
        case _1 = "1"
        case _2 = "2"
        case _3 = "3"
        case _4 = "4"
        case a = "A"
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions {
    @Form(keys: .snake)
    public struct CartesBancaires: Hashable, Sendable, Form.Coded {
        public var cbAvalgo: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires.CbAvalgo
        public var cbExemption: String?
        public var cbScore: Int64?

        public init(
            cbAvalgo: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires.CbAvalgo,
            cbExemption: String? = nil,
            cbScore: Int64? = nil
        ) {
            self.cbAvalgo = cbAvalgo
            self.cbExemption = cbExemption
            self.cbScore = cbScore
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.Version {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure {
    public enum AresTransStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case a = "A"
        case c = "C"
        case i = "I"
        case n = "N"
        case r = "R"
        case u = "U"
        case y = "Y"
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure {
    public enum ElectronicCommerceIndicator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _01 = "01"
        case _02 = "02"
        case _05 = "05"
        case _06 = "06"
        case _07 = "07"
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure {
    @Form(keys: .snake)
    public struct NetworkOptions: Hashable, Sendable, Form.Coded {
        public var cartesBancaires: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires?

        public init(cartesBancaires: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires? = nil) {
            self.cartesBancaires = cartesBancaires
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure {
    public enum Version: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _102 = "1.0.2"
        case _210 = "2.1.0"
        case _220 = "2.2.0"
        case _230 = "2.3.0"
        case _231 = "2.3.1"
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var amountType: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.MandateOptions.AmountType
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var interval: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.MandateOptions.Interval
        public var reference: String
        public var startDate: Int64
        public var description: String?
        public var endDate: Int64?
        public var intervalCount: Int64?
        public var supportedTypes: [String]?

        public init(
            amount: Int64,
            amountType: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.MandateOptions.AmountType,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            interval: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.MandateOptions.Interval,
            reference: String,
            startDate: Int64,
            description: String? = nil,
            endDate: Int64? = nil,
            intervalCount: Int64? = nil,
            supportedTypes: [String]? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.currency = currency
            self.interval = interval
            self.reference = reference
            self.startDate = startDate
            self.description = description
            self.endDate = endDate
            self.intervalCount = intervalCount
            self.supportedTypes = supportedTypes
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card {
    public enum Network: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case amex
        case cartesBancaires = "cartes_bancaires"
        case diners
        case discover
        case eftposAu = "eftpos_au"
        case girocard
        case interac
        case jcb
        case link
        case mastercard
        case unionpay
        case unknown
        case visa
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card {
    public enum RequestThreeDSecure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case automatic
        case challenge
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card {
    public enum SetupCredentialUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case installment
        case recurring
        case unscheduled
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct ThreeDSecure: Hashable, Sendable, Form.Coded {
        public var aresTransStatus: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.AresTransStatus?
        public var cryptogram: String?
        public var electronicCommerceIndicator: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.ElectronicCommerceIndicator?
        public var networkOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions?
        public var requestorChallengeIndicator: String?
        public var transactionId: String?
        public var version: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.Version?

        public init(
            aresTransStatus: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.AresTransStatus? = nil,
            cryptogram: String? = nil,
            electronicCommerceIndicator: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.ElectronicCommerceIndicator? = nil,
            networkOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions? = nil,
            requestorChallengeIndicator: String? = nil,
            transactionId: String? = nil,
            version: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.Version? = nil
        ) {
            self.aresTransStatus = aresTransStatus
            self.cryptogram = cryptogram
            self.electronicCommerceIndicator = electronicCommerceIndicator
            self.networkOptions = networkOptions
            self.requestorChallengeIndicator = requestorChallengeIndicator
            self.transactionId = transactionId
            self.version = version
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna.OnDemand.PurchaseInterval {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna.OnDemand {
    public enum PurchaseInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna.PreferredLocale {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna.Subscriptions.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna.Subscriptions {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna.Subscriptions {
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

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna {
    @Form(keys: .snake)
    public struct OnDemand: Hashable, Sendable, Form.Coded {
        public var averageAmount: Int64?
        public var maximumAmount: Int64?
        public var minimumAmount: Int64?
        public var purchaseInterval: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna.OnDemand.PurchaseInterval?
        public var purchaseIntervalCount: Int64?

        public init(
            averageAmount: Int64? = nil,
            maximumAmount: Int64? = nil,
            minimumAmount: Int64? = nil,
            purchaseInterval: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna.OnDemand.PurchaseInterval? = nil,
            purchaseIntervalCount: Int64? = nil
        ) {
            self.averageAmount = averageAmount
            self.maximumAmount = maximumAmount
            self.minimumAmount = minimumAmount
            self.purchaseInterval = purchaseInterval
            self.purchaseIntervalCount = purchaseIntervalCount
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna {
    public enum PreferredLocale: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case csCz = "cs-CZ"
        case daDk = "da-DK"
        case deAt = "de-AT"
        case deCh = "de-CH"
        case deDe = "de-DE"
        case elGr = "el-GR"
        case enAt = "en-AT"
        case enAu = "en-AU"
        case enBe = "en-BE"
        case enCa = "en-CA"
        case enCh = "en-CH"
        case enCz = "en-CZ"
        case enDe = "en-DE"
        case enDk = "en-DK"
        case enEs = "en-ES"
        case enFi = "en-FI"
        case enFr = "en-FR"
        case enGb = "en-GB"
        case enGr = "en-GR"
        case enIe = "en-IE"
        case enIt = "en-IT"
        case enNl = "en-NL"
        case enNo = "en-NO"
        case enNz = "en-NZ"
        case enPl = "en-PL"
        case enPt = "en-PT"
        case enRo = "en-RO"
        case enSe = "en-SE"
        case enUs = "en-US"
        case esEs = "es-ES"
        case esUs = "es-US"
        case fiFi = "fi-FI"
        case frBe = "fr-BE"
        case frCa = "fr-CA"
        case frCh = "fr-CH"
        case frFr = "fr-FR"
        case itCh = "it-CH"
        case itIt = "it-IT"
        case nbNo = "nb-NO"
        case nlBe = "nl-BE"
        case nlNl = "nl-NL"
        case plPl = "pl-PL"
        case ptPt = "pt-PT"
        case roRo = "ro-RO"
        case svFi = "sv-FI"
        case svSe = "sv-SE"
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna {
    @Form(keys: .snake)
    public struct Subscriptions: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna.Subscriptions.Interval
        public var nextBilling: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna.Subscriptions.NextBilling
        public var reference: String
        public var intervalCount: Int64?
        public var name: String?

        public init(
            interval: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna.Subscriptions.Interval,
            nextBilling: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna.Subscriptions.NextBilling,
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

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions.Purpose {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions {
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

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions {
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

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Payto {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Stripe.Change<Int64>?
        public var amountType: Stripe.Change<StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions.AmountType>?
        public var endDate: Stripe.Change<String>?
        public var paymentSchedule: Stripe.Change<StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule>?
        public var paymentsPerPeriod: Stripe.Change<Int64>?
        public var purpose: Stripe.Change<StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions.Purpose>?
        public var startDate: Stripe.Change<String>?

        public init(
            amount: Stripe.Change<Int64>? = nil,
            amountType: Stripe.Change<StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions.AmountType>? = nil,
            endDate: Stripe.Change<String>? = nil,
            paymentSchedule: Stripe.Change<StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule>? = nil,
            paymentsPerPeriod: Stripe.Change<Int64>? = nil,
            purpose: Stripe.Change<StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions.Purpose>? = nil,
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

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions {
    public enum AmountIncludesIof: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case never
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions {
    public enum PaymentSchedule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case halfyearly
        case monthly
        case quarterly
        case weekly
        case yearly
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Pix {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountIncludesIof: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof?
        public var amountType: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions.AmountType?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var endDate: String?
        public var paymentSchedule: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule?
        public var reference: String?
        public var startDate: String?

        public init(
            amount: Int64? = nil,
            amountIncludesIof: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof? = nil,
            amountType: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions.AmountType? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            endDate: String? = nil,
            paymentSchedule: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule? = nil,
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

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.SepaDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var referencePrefix: Stripe.Change<String>?

        public init(referencePrefix: Stripe.Change<String>? = nil) {
            self.referencePrefix = referencePrefix
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Upi.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Upi.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Upi.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Upi {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Upi.MandateOptions.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(
            amount: Int64? = nil,
            amountType: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Upi.MandateOptions.AmountType? = nil,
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

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Upi {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters {
    public enum AccountSubcategories: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    @Form(keys: .snake)
    public struct Filters: Hashable, Sendable, Form.Coded {
        public var accountSubcategories: [StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories]?

        public init(accountSubcategories: [StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories]? = nil) {
            self.accountSubcategories = accountSubcategories
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Permissions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case paymentMethod = "payment_method"
        case transactions
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Prefetch: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case transactions
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.Networks.Requested {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.Networks {
    public enum Requested: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ach
        case usDomesticWire = "us_domestic_wire"
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct FinancialConnections: Hashable, Sendable, Form.Coded {
        public var filters: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters?
        public var permissions: [StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]?
        public var prefetch: [StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]?
        public var returnUrl: String?

        public init(
            filters: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters? = nil,
            permissions: [StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]? = nil,
            prefetch: [StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]? = nil,
            returnUrl: String? = nil
        ) {
            self.filters = filters
            self.permissions = permissions
            self.prefetch = prefetch
            self.returnUrl = returnUrl
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var collectionMethod: String?

        public init(collectionMethod: String? = nil) {
            self.collectionMethod = collectionMethod
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct Networks: Hashable, Sendable, Form.Coded {
        public var requested: [StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.Networks.Requested]?

        public init(requested: [StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.Networks.Requested]? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AcssDebit: Hashable, Sendable, Form.Coded {
        public var currency: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit.Currency?
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions?
        public var verificationMethod: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit.VerificationMethod?

        public init(
            currency: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit.Currency? = nil,
            mandateOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions? = nil,
            verificationMethod: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit.VerificationMethod? = nil
        ) {
            self.currency = currency
            self.mandateOptions = mandateOptions
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct BacsDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.BacsDebit.MandateOptions?

        public init(mandateOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.BacsDebit.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Blik: Hashable, Sendable, Form.Coded {
        public var code: String?
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Blik.MandateOptions?

        public init(code: String? = nil, mandateOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Blik.MandateOptions? = nil) {
            self.code = code
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.MandateOptions?
        public var network: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.Network?
        public var requestThreeDSecure: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.RequestThreeDSecure?
        public var setupCredentialUsage: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.SetupCredentialUsage?
        public var threeDSecure: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure?

        public init(
            mandateOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.MandateOptions? = nil,
            network: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.Network? = nil,
            requestThreeDSecure: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.RequestThreeDSecure? = nil,
            setupCredentialUsage: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.SetupCredentialUsage? = nil,
            threeDSecure: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.network = network
            self.requestThreeDSecure = requestThreeDSecure
            self.setupCredentialUsage = setupCredentialUsage
            self.threeDSecure = threeDSecure
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var onDemand: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna.OnDemand?
        public var preferredLocale: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna.PreferredLocale?
        public var subscriptions: Stripe.Change<[StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna.Subscriptions]>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            onDemand: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna.OnDemand? = nil,
            preferredLocale: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna.PreferredLocale? = nil,
            subscriptions: Stripe.Change<[StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna.Subscriptions]>? = nil
        ) {
            self.currency = currency
            self.onDemand = onDemand
            self.preferredLocale = preferredLocale
            self.subscriptions = subscriptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Paypal: Hashable, Sendable, Form.Coded {
        public var billingAgreementId: String?

        public init(billingAgreementId: String? = nil) {
            self.billingAgreementId = billingAgreementId
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Payto: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions?

        public init(mandateOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Pix: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions?

        public init(mandateOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct SepaDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.SepaDebit.MandateOptions?

        public init(mandateOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.SepaDebit.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Upi.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Upi.SetupFutureUsage>?

        public init(
            mandateOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Upi.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Upi.SetupFutureUsage>? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var financialConnections: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections?
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.MandateOptions?
        public var networks: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.Networks?
        public var verificationMethod: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.VerificationMethod?

        public init(
            financialConnections: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections? = nil,
            mandateOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.MandateOptions? = nil,
            networks: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.Networks? = nil,
            verificationMethod: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount.VerificationMethod? = nil
        ) {
            self.financialConnections = financialConnections
            self.mandateOptions = mandateOptions
            self.networks = networks
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create.Usage {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Create {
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
        case bokuPromptpay = "boku_promptpay"
        case boleto
        case capchasePay = "capchase_pay"
        case card
        case cardPresent = "card_present"
        case cashapp
        case checkScan = "check_scan"
        case clickToPay = "click_to_pay"
        case crypto
        case customerBalance = "customer_balance"
        case demoPay = "demo_pay"
        case duitnow
        case dummyAuthPush = "dummy_auth_push"
        case dummyPassthroughCard = "dummy_passthrough_card"
        case edenred
        case eps
        case fpx
        case gcash
        case getbalance
        case giftCard = "gift_card"
        case giropay
        case gopay
        case grabpay
        case idBankTransfer = "id_bank_transfer"
        case ideal
        case interacPresent = "interac_present"
        case kakaoPay = "kakao_pay"
        case klarna
        case knet
        case konbini
        case krCard = "kr_card"
        case krMarket = "kr_market"
        case kriya
        case link
        case mbWay = "mb_way"
        case mobilepay
        case momo
        case mondu
        case multibanco
        case naverPay = "naver_pay"
        case netbanking
        case ngBank = "ng_bank"
        case ngBankTransfer = "ng_bank_transfer"
        case ngCard = "ng_card"
        case ngMarket = "ng_market"
        case ngUssd = "ng_ussd"
        case ngWallet = "ng_wallet"
        case nzBankAccount = "nz_bank_account"
        case octopus
        case oxxo
        case p24
        case paperCheck = "paper_check"
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case qris
        case rechnung
        case revolutPay = "revolut_pay"
        case samsungPay = "samsung_pay"
        case satispay
        case scalapay
        case sepaDebit = "sepa_debit"
        case sequra
        case shopPay = "shop_pay"
        case shopeepay
        case sofort
        case southKoreaMarket = "south_korea_market"
        case stripeBalance = "stripe_balance"
        case sunbit
        case swish
        case tamara
        case testPay = "test_pay"
        case touchNGo = "touch_n_go"
        case truemoney
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case usCashVoucher = "us_cash_voucher"
        case vipps
        case wechatPay = "wechat_pay"
        case wero
        case zip
    }
}

extension StripeContracts7.SetupIntents.Request.Create {
    @Form(keys: .snake)
    public struct AutomaticPaymentMethods: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var allowRedirects: StripeContracts7.SetupIntents.Request.Create.AutomaticPaymentMethods.AllowRedirects?

        public init(enabled: Bool, allowRedirects: StripeContracts7.SetupIntents.Request.Create.AutomaticPaymentMethods.AllowRedirects? = nil) {
            self.enabled = enabled
            self.allowRedirects = allowRedirects
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create {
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

extension StripeContracts7.SetupIntents.Request.Create {
    public enum FlowDirections: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inbound
        case outbound
    }
}

extension StripeContracts7.SetupIntents.Request.Create {
    @Form(keys: .snake)
    public struct MandateData: Hashable, Sendable, Form.Coded {
        public var customerAcceptance: StripeContracts7.SetupIntents.Request.Create.MandateData.CustomerAcceptance

        public init(customerAcceptance: StripeContracts7.SetupIntents.Request.Create.MandateData.CustomerAcceptance) {
            self.customerAcceptance = customerAcceptance
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create {
    @Form(keys: .snake)
    public struct PaymentMethodData: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.TypeValue
        public var acssDebit: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.AcssDebit?
        public var affirm: [String: String]?
        public var afterpayClearpay: [String: String]?
        public var alipay: [String: String]?
        public var allowRedisplay: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.AllowRedisplay?
        public var alma: [String: String]?
        public var amazonPay: [String: String]?
        public var auBecsDebit: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.AuBecsDebit?
        public var bacsDebit: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.BacsDebit?
        public var bancontact: [String: String]?
        public var billie: [String: String]?
        public var billingDetails: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.BillingDetails?
        public var bizum: [String: String]?
        public var blik: [String: String]?
        public var boleto: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Boleto?
        public var cashapp: [String: String]?
        public var crypto: [String: String]?
        public var customerBalance: [String: String]?
        public var eps: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Eps?
        public var fpx: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Fpx?
        public var giropay: [String: String]?
        public var grabpay: [String: String]?
        public var ideal: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Ideal?
        public var interacPresent: [String: String]?
        public var kakaoPay: [String: String]?
        public var klarna: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Klarna?
        public var konbini: [String: String]?
        public var krCard: [String: String]?
        public var link: [String: String]?
        public var mbWay: [String: String]?
        public var metadata: [String: String]?
        public var mobilepay: [String: String]?
        public var multibanco: [String: String]?
        public var naverPay: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.NaverPay?
        public var nzBankAccount: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.NzBankAccount?
        public var oxxo: [String: String]?
        public var p24: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.P24?
        public var payByBank: [String: String]?
        public var payco: [String: String]?
        public var paynow: [String: String]?
        public var paypal: [String: String]?
        public var paypay: [String: String]?
        public var payto: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Payto?
        public var pix: [String: String]?
        public var promptpay: [String: String]?
        public var radarOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.RadarOptions?
        public var revolutPay: [String: String]?
        public var samsungPay: [String: String]?
        public var satispay: [String: String]?
        public var scalapay: [String: String]?
        public var sepaDebit: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.SepaDebit?
        public var sequra: [String: String]?
        public var sofort: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Sofort?
        public var sunbit: [String: String]?
        public var swish: [String: String]?
        public var twint: [String: String]?
        public var upi: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Upi?
        public var usBankAccount: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.UsBankAccount?
        public var wechatPay: [String: String]?
        public var wero: [String: String]?
        public var zip: [String: String]?

        @inline(never)
        public init(
            type: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.TypeValue,
            acssDebit: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.AcssDebit? = nil,
            affirm: [String: String]? = nil,
            afterpayClearpay: [String: String]? = nil,
            alipay: [String: String]? = nil,
            allowRedisplay: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.AllowRedisplay? = nil,
            alma: [String: String]? = nil,
            amazonPay: [String: String]? = nil,
            auBecsDebit: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.AuBecsDebit? = nil,
            bacsDebit: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.BacsDebit? = nil,
            bancontact: [String: String]? = nil,
            billie: [String: String]? = nil,
            billingDetails: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.BillingDetails? = nil,
            bizum: [String: String]? = nil,
            blik: [String: String]? = nil,
            boleto: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Boleto? = nil,
            cashapp: [String: String]? = nil,
            crypto: [String: String]? = nil,
            customerBalance: [String: String]? = nil,
            eps: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Eps? = nil,
            fpx: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Fpx? = nil,
            giropay: [String: String]? = nil,
            grabpay: [String: String]? = nil,
            ideal: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Ideal? = nil,
            interacPresent: [String: String]? = nil,
            kakaoPay: [String: String]? = nil,
            klarna: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Klarna? = nil,
            konbini: [String: String]? = nil,
            krCard: [String: String]? = nil,
            link: [String: String]? = nil,
            mbWay: [String: String]? = nil,
            metadata: [String: String]? = nil,
            mobilepay: [String: String]? = nil,
            multibanco: [String: String]? = nil,
            naverPay: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.NaverPay? = nil,
            nzBankAccount: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.NzBankAccount? = nil,
            oxxo: [String: String]? = nil,
            p24: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.P24? = nil,
            payByBank: [String: String]? = nil,
            payco: [String: String]? = nil,
            paynow: [String: String]? = nil,
            paypal: [String: String]? = nil,
            paypay: [String: String]? = nil,
            payto: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Payto? = nil,
            pix: [String: String]? = nil,
            promptpay: [String: String]? = nil,
            radarOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.RadarOptions? = nil,
            revolutPay: [String: String]? = nil,
            samsungPay: [String: String]? = nil,
            satispay: [String: String]? = nil,
            scalapay: [String: String]? = nil,
            sepaDebit: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.SepaDebit? = nil,
            sequra: [String: String]? = nil,
            sofort: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Sofort? = nil,
            sunbit: [String: String]? = nil,
            swish: [String: String]? = nil,
            twint: [String: String]? = nil,
            upi: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.Upi? = nil,
            usBankAccount: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData.UsBankAccount? = nil,
            wechatPay: [String: String]? = nil,
            wero: [String: String]? = nil,
            zip: [String: String]? = nil
        ) {
            self.type = type
            self.acssDebit = acssDebit
            self.affirm = affirm
            self.afterpayClearpay = afterpayClearpay
            self.alipay = alipay
            self.allowRedisplay = allowRedisplay
            self.alma = alma
            self.amazonPay = amazonPay
            self.auBecsDebit = auBecsDebit
            self.bacsDebit = bacsDebit
            self.bancontact = bancontact
            self.billie = billie
            self.billingDetails = billingDetails
            self.bizum = bizum
            self.blik = blik
            self.boleto = boleto
            self.cashapp = cashapp
            self.crypto = crypto
            self.customerBalance = customerBalance
            self.eps = eps
            self.fpx = fpx
            self.giropay = giropay
            self.grabpay = grabpay
            self.ideal = ideal
            self.interacPresent = interacPresent
            self.kakaoPay = kakaoPay
            self.klarna = klarna
            self.konbini = konbini
            self.krCard = krCard
            self.link = link
            self.mbWay = mbWay
            self.metadata = metadata
            self.mobilepay = mobilepay
            self.multibanco = multibanco
            self.naverPay = naverPay
            self.nzBankAccount = nzBankAccount
            self.oxxo = oxxo
            self.p24 = p24
            self.payByBank = payByBank
            self.payco = payco
            self.paynow = paynow
            self.paypal = paypal
            self.paypay = paypay
            self.payto = payto
            self.pix = pix
            self.promptpay = promptpay
            self.radarOptions = radarOptions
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
            self.wero = wero
            self.zip = zip
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create {
    @Form(keys: .snake)
    public struct PaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var acssDebit: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit?
        public var amazonPay: [String: String]?
        public var bacsDebit: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.BacsDebit?
        public var bizum: [String: String]?
        public var blik: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Blik?
        public var card: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card?
        public var cardPresent: [String: String]?
        public var klarna: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna?
        public var link: [String: String]?
        public var paypal: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Paypal?
        public var payto: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Payto?
        public var pix: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Pix?
        public var sepaDebit: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.SepaDebit?
        public var upi: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Upi?
        public var usBankAccount: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount?

        @inline(never)
        public init(
            acssDebit: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.AcssDebit? = nil,
            amazonPay: [String: String]? = nil,
            bacsDebit: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.BacsDebit? = nil,
            bizum: [String: String]? = nil,
            blik: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Blik? = nil,
            card: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Card? = nil,
            cardPresent: [String: String]? = nil,
            klarna: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Klarna? = nil,
            link: [String: String]? = nil,
            paypal: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Paypal? = nil,
            payto: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Payto? = nil,
            pix: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Pix? = nil,
            sepaDebit: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.SepaDebit? = nil,
            upi: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.Upi? = nil,
            usBankAccount: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions.UsBankAccount? = nil
        ) {
            self.acssDebit = acssDebit
            self.amazonPay = amazonPay
            self.bacsDebit = bacsDebit
            self.bizum = bizum
            self.blik = blik
            self.card = card
            self.cardPresent = cardPresent
            self.klarna = klarna
            self.link = link
            self.paypal = paypal
            self.payto = payto
            self.pix = pix
            self.sepaDebit = sepaDebit
            self.upi = upi
            self.usBankAccount = usBankAccount
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create {
    @Form(keys: .snake)
    public struct RadarOptions: Hashable, Sendable, Form.Coded {
        public var isFreeTrial: Bool?

        public init(isFreeTrial: Bool? = nil) {
            self.isFreeTrial = isFreeTrial
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create {
    @Form(keys: .snake)
    public struct SingleUse: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>

        public init(amount: Int64, currency: Coder::Coder.Text<ISO.`4217`.Code>) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Create {
    public enum Usage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts7.SetupIntents.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.SetupIntents.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.AllowedPaymentMethodTypes {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.ExcludedPaymentMethodTypes {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.FlowDirections {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.AllowRedisplay {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.BillingDetails {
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

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Eps.Bank {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Eps {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case arzteUndApothekerBank = "arzte_und_apotheker_bank"
        case austrianAnadiBankAg = "austrian_anadi_bank_ag"
        case bankAustria = "bank_austria"
        case bankhausCarlSpangler = "bankhaus_carl_spangler"
        case bankhausSchelhammerUndSchatteraAg = "bankhaus_schelhammer_und_schattera_ag"
        case bawagPskAg = "bawag_psk_ag"
        case bksBankAg = "bks_bank_ag"
        case brullKallmusBankAg = "brull_kallmus_bank_ag"
        case btvVierLanderBank = "btv_vier_lander_bank"
        case capitalBankGraweGruppeAg = "capital_bank_grawe_gruppe_ag"
        case deutscheBankAg = "deutsche_bank_ag"
        case dolomitenbank
        case easybankAg = "easybank_ag"
        case ersteBankUndSparkassen = "erste_bank_und_sparkassen"
        case hypoAlpeadriabankInternationalAg = "hypo_alpeadriabank_international_ag"
        case hypoBankBurgenlandAktiengesellschaft = "hypo_bank_burgenland_aktiengesellschaft"
        case hypoNoeLbFurNiederosterreichUWien = "hypo_noe_lb_fur_niederosterreich_u_wien"
        case hypoOberosterreichSalzburgSteiermark = "hypo_oberosterreich_salzburg_steiermark"
        case hypoTirolBankAg = "hypo_tirol_bank_ag"
        case hypoVorarlbergBankAg = "hypo_vorarlberg_bank_ag"
        case marchfelderBank = "marchfelder_bank"
        case oberbankAg = "oberbank_ag"
        case raiffeisenBankengruppeOsterreich = "raiffeisen_bankengruppe_osterreich"
        case schoellerbankAg = "schoellerbank_ag"
        case spardaBankWien = "sparda_bank_wien"
        case volksbankGruppe = "volksbank_gruppe"
        case volkskreditbankAg = "volkskreditbank_ag"
        case vrBankBraunau = "vr_bank_braunau"
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Fpx.Bank {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Fpx {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case affinBank = "affin_bank"
        case agrobank
        case allianceBank = "alliance_bank"
        case ambank
        case bankIslam = "bank_islam"
        case bankMuamalat = "bank_muamalat"
        case bankOfChina = "bank_of_china"
        case bankRakyat = "bank_rakyat"
        case bnpParibas = "bnp_paribas"
        case bsn
        case cimb
        case citibank
        case deutscheBank = "deutsche_bank"
        case hongLeongBank = "hong_leong_bank"
        case hsbc
        case kfh
        case maybank2e
        case maybank2u
        case mbsbBank = "mbsb_bank"
        case ocbc
        case pbEnterprise = "pb_enterprise"
        case publicBank = "public_bank"
        case rhb
        case standardChartered = "standard_chartered"
        case uob
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Ideal.Bank {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Ideal {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case abnAmro = "abn_amro"
        case adyen
        case asnBank = "asn_bank"
        case bunq
        case buut
        case finom
        case handelsbanken
        case ing
        case knab
        case mollie
        case moneyou
        case n26
        case nn
        case rabobank
        case regiobank
        case revolut
        case snsBank = "sns_bank"
        case triodosBank = "triodos_bank"
        case vanLanschot = "van_lanschot"
        case yoursafe
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Klarna {
    @Form(keys: .snake)
    public struct Dob: Hashable, Sendable, Form.Coded {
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

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.NaverPay.Funding {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.NaverPay {
    public enum Funding: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case points
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.P24.Bank {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.P24 {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case aliorBank = "alior_bank"
        case bankMillennium = "bank_millennium"
        case bankNowyBfgSa = "bank_nowy_bfg_sa"
        case bankPekaoSa = "bank_pekao_sa"
        case bankiSpbdzielcze = "banki_spbdzielcze"
        case blik
        case bnpParibas = "bnp_paribas"
        case boz
        case citiHandlowy = "citi_handlowy"
        case creditAgricole = "credit_agricole"
        case envelobank
        case etransferPocztowy24 = "etransfer_pocztowy24"
        case getinBank = "getin_bank"
        case ideabank
        case ing
        case inteligo
        case mbankMtransfer = "mbank_mtransfer"
        case nestPrzelew = "nest_przelew"
        case noblePay = "noble_pay"
        case pbacZIpko = "pbac_z_ipko"
        case plusBank = "plus_bank"
        case santanderPrzelew24 = "santander_przelew24"
        case tmobileUsbugiBankowe = "tmobile_usbugi_bankowe"
        case toyotaBank = "toyota_bank"
        case velobank
        case volkswagenBank = "volkswagen_bank"
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Sofort.Country {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Sofort {
    public enum Country: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case at = "AT"
        case be = "BE"
        case de = "DE"
        case es = "ES"
        case it = "IT"
        case nl = "NL"
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Upi.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Upi.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Upi {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Upi.MandateOptions.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(
            amount: Int64? = nil,
            amountType: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Upi.MandateOptions.AmountType? = nil,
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

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.UsBankAccount.AccountHolderType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.UsBankAccount.AccountType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.UsBankAccount {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case individual
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.UsBankAccount {
    public enum AccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct AcssDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var institutionNumber: String
        public var transitNumber: String

        public init(accountNumber: String, institutionNumber: String, transitNumber: String) {
            self.accountNumber = accountNumber
            self.institutionNumber = institutionNumber
            self.transitNumber = transitNumber
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData {
    public enum AllowRedisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case limited
        case unspecified
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct AuBecsDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var bsbNumber: String

        public init(accountNumber: String, bsbNumber: String) {
            self.accountNumber = accountNumber
            self.bsbNumber = bsbNumber
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct BacsDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String?
        public var sortCode: String?

        public init(accountNumber: String? = nil, sortCode: String? = nil) {
            self.accountNumber = accountNumber
            self.sortCode = sortCode
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct BillingDetails: Hashable, Sendable, Form.Coded {
        public var address: Stripe.Change<StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.BillingDetails.Address>?
        public var email: Stripe.Change<String>?
        public var name: Stripe.Change<String>?
        public var phone: Stripe.Change<String>?
        public var taxId: String?

        public init(
            address: Stripe.Change<StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.BillingDetails.Address>? = nil,
            email: Stripe.Change<String>? = nil,
            name: Stripe.Change<String>? = nil,
            phone: Stripe.Change<String>? = nil,
            taxId: String? = nil
        ) {
            self.address = address
            self.email = email
            self.name = name
            self.phone = phone
            self.taxId = taxId
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct Boleto: Hashable, Sendable, Form.Coded {
        public var taxId: String

        public init(taxId: String) {
            self.taxId = taxId
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct Eps: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Eps.Bank?

        public init(bank: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Eps.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct Fpx: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Fpx.Bank

        public init(bank: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Fpx.Bank) {
            self.bank = bank
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct Ideal: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Ideal.Bank?

        public init(bank: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Ideal.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var dob: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Klarna.Dob?

        public init(dob: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Klarna.Dob? = nil) {
            self.dob = dob
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct NaverPay: Hashable, Sendable, Form.Coded {
        public var funding: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.NaverPay.Funding?

        public init(funding: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.NaverPay.Funding? = nil) {
            self.funding = funding
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct NzBankAccount: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var bankCode: String
        public var branchCode: String
        public var suffix: String
        public var accountHolderName: String?
        public var reference: String?

        public init(accountNumber: String, bankCode: String, branchCode: String, suffix: String, accountHolderName: String? = nil, reference: String? = nil) {
            self.accountNumber = accountNumber
            self.bankCode = bankCode
            self.branchCode = branchCode
            self.suffix = suffix
            self.accountHolderName = accountHolderName
            self.reference = reference
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct P24: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.P24.Bank?

        public init(bank: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.P24.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct Payto: Hashable, Sendable, Form.Coded {
        public var accountNumber: String?
        public var bsbNumber: String?
        public var payId: String?

        public init(accountNumber: String? = nil, bsbNumber: String? = nil, payId: String? = nil) {
            self.accountNumber = accountNumber
            self.bsbNumber = bsbNumber
            self.payId = payId
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct RadarOptions: Hashable, Sendable, Form.Coded {
        public var session: String?

        public init(session: String? = nil) {
            self.session = session
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct SepaDebit: Hashable, Sendable, Form.Coded {
        public var iban: String

        public init(iban: String) {
            self.iban = iban
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct Sofort: Hashable, Sendable, Form.Coded {
        public var country: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Sofort.Country

        public init(country: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Sofort.Country) {
            self.country = country
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Upi.MandateOptions?

        public init(mandateOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Upi.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var accountHolderType: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.UsBankAccount.AccountHolderType?
        public var accountNumber: String?
        public var accountType: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.UsBankAccount.AccountType?
        public var financialConnectionsAccount: String?
        public var routingNumber: String?
        public var token: String?

        public init(
            accountHolderType: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.UsBankAccount.AccountHolderType? = nil,
            accountNumber: String? = nil,
            accountType: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.UsBankAccount.AccountType? = nil,
            financialConnectionsAccount: String? = nil,
            routingNumber: String? = nil,
            token: String? = nil
        ) {
            self.accountHolderType = accountHolderType
            self.accountNumber = accountNumber
            self.accountType = accountType
            self.financialConnectionsAccount = financialConnectionsAccount
            self.routingNumber = routingNumber
            self.token = token
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit.Currency {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions.DefaultFor {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum DefaultFor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoice
        case subscription
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum PaymentSchedule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case combined
        case interval
        case sporadic
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum TransactionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case business
        case personal
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit {
    public enum Currency: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cad
        case usd
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var customMandateUrl: Stripe.Change<String>?
        public var defaultFor: [StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions.DefaultFor]?
        public var intervalDescription: String?
        public var paymentSchedule: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule?
        public var transactionType: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType?

        public init(
            customMandateUrl: Stripe.Change<String>? = nil,
            defaultFor: [StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions.DefaultFor]? = nil,
            intervalDescription: String? = nil,
            paymentSchedule: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule? = nil,
            transactionType: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType? = nil
        ) {
            self.customMandateUrl = customMandateUrl
            self.defaultFor = defaultFor
            self.intervalDescription = intervalDescription
            self.paymentSchedule = paymentSchedule
            self.transactionType = transactionType
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.BacsDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var referencePrefix: Stripe.Change<String>?

        public init(referencePrefix: Stripe.Change<String>? = nil) {
            self.referencePrefix = referencePrefix
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Blik {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var expiresAt: Int64?

        public init(expiresAt: Int64? = nil) {
            self.expiresAt = expiresAt
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.MandateOptions.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.MandateOptions {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case sporadic
        case week
        case year
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.Network {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.RequestThreeDSecure {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.SetupCredentialUsage {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.AresTransStatus {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.ElectronicCommerceIndicator {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires.CbAvalgo {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires {
    public enum CbAvalgo: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _0 = "0"
        case _1 = "1"
        case _2 = "2"
        case _3 = "3"
        case _4 = "4"
        case a = "A"
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions {
    @Form(keys: .snake)
    public struct CartesBancaires: Hashable, Sendable, Form.Coded {
        public var cbAvalgo: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires.CbAvalgo
        public var cbExemption: String?
        public var cbScore: Int64?

        public init(
            cbAvalgo: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires.CbAvalgo,
            cbExemption: String? = nil,
            cbScore: Int64? = nil
        ) {
            self.cbAvalgo = cbAvalgo
            self.cbExemption = cbExemption
            self.cbScore = cbScore
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.Version {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure {
    public enum AresTransStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case a = "A"
        case c = "C"
        case i = "I"
        case n = "N"
        case r = "R"
        case u = "U"
        case y = "Y"
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure {
    public enum ElectronicCommerceIndicator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _01 = "01"
        case _02 = "02"
        case _05 = "05"
        case _06 = "06"
        case _07 = "07"
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure {
    @Form(keys: .snake)
    public struct NetworkOptions: Hashable, Sendable, Form.Coded {
        public var cartesBancaires: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires?

        public init(cartesBancaires: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires? = nil) {
            self.cartesBancaires = cartesBancaires
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure {
    public enum Version: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _102 = "1.0.2"
        case _210 = "2.1.0"
        case _220 = "2.2.0"
        case _230 = "2.3.0"
        case _231 = "2.3.1"
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var amountType: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.MandateOptions.AmountType
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var interval: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.MandateOptions.Interval
        public var reference: String
        public var startDate: Int64
        public var description: String?
        public var endDate: Int64?
        public var intervalCount: Int64?
        public var supportedTypes: [String]?

        public init(
            amount: Int64,
            amountType: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.MandateOptions.AmountType,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            interval: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.MandateOptions.Interval,
            reference: String,
            startDate: Int64,
            description: String? = nil,
            endDate: Int64? = nil,
            intervalCount: Int64? = nil,
            supportedTypes: [String]? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.currency = currency
            self.interval = interval
            self.reference = reference
            self.startDate = startDate
            self.description = description
            self.endDate = endDate
            self.intervalCount = intervalCount
            self.supportedTypes = supportedTypes
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card {
    public enum Network: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case amex
        case cartesBancaires = "cartes_bancaires"
        case diners
        case discover
        case eftposAu = "eftpos_au"
        case girocard
        case interac
        case jcb
        case link
        case mastercard
        case unionpay
        case unknown
        case visa
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card {
    public enum RequestThreeDSecure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case automatic
        case challenge
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card {
    public enum SetupCredentialUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case installment
        case recurring
        case unscheduled
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct ThreeDSecure: Hashable, Sendable, Form.Coded {
        public var aresTransStatus: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.AresTransStatus?
        public var cryptogram: String?
        public var electronicCommerceIndicator: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.ElectronicCommerceIndicator?
        public var networkOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions?
        public var requestorChallengeIndicator: String?
        public var transactionId: String?
        public var version: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.Version?

        public init(
            aresTransStatus: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.AresTransStatus? = nil,
            cryptogram: String? = nil,
            electronicCommerceIndicator: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.ElectronicCommerceIndicator? = nil,
            networkOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions? = nil,
            requestorChallengeIndicator: String? = nil,
            transactionId: String? = nil,
            version: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.Version? = nil
        ) {
            self.aresTransStatus = aresTransStatus
            self.cryptogram = cryptogram
            self.electronicCommerceIndicator = electronicCommerceIndicator
            self.networkOptions = networkOptions
            self.requestorChallengeIndicator = requestorChallengeIndicator
            self.transactionId = transactionId
            self.version = version
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna.OnDemand.PurchaseInterval {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna.OnDemand {
    public enum PurchaseInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna.PreferredLocale {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna.Subscriptions.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna.Subscriptions {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna.Subscriptions {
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

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna {
    @Form(keys: .snake)
    public struct OnDemand: Hashable, Sendable, Form.Coded {
        public var averageAmount: Int64?
        public var maximumAmount: Int64?
        public var minimumAmount: Int64?
        public var purchaseInterval: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna.OnDemand.PurchaseInterval?
        public var purchaseIntervalCount: Int64?

        public init(
            averageAmount: Int64? = nil,
            maximumAmount: Int64? = nil,
            minimumAmount: Int64? = nil,
            purchaseInterval: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna.OnDemand.PurchaseInterval? = nil,
            purchaseIntervalCount: Int64? = nil
        ) {
            self.averageAmount = averageAmount
            self.maximumAmount = maximumAmount
            self.minimumAmount = minimumAmount
            self.purchaseInterval = purchaseInterval
            self.purchaseIntervalCount = purchaseIntervalCount
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna {
    public enum PreferredLocale: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case csCz = "cs-CZ"
        case daDk = "da-DK"
        case deAt = "de-AT"
        case deCh = "de-CH"
        case deDe = "de-DE"
        case elGr = "el-GR"
        case enAt = "en-AT"
        case enAu = "en-AU"
        case enBe = "en-BE"
        case enCa = "en-CA"
        case enCh = "en-CH"
        case enCz = "en-CZ"
        case enDe = "en-DE"
        case enDk = "en-DK"
        case enEs = "en-ES"
        case enFi = "en-FI"
        case enFr = "en-FR"
        case enGb = "en-GB"
        case enGr = "en-GR"
        case enIe = "en-IE"
        case enIt = "en-IT"
        case enNl = "en-NL"
        case enNo = "en-NO"
        case enNz = "en-NZ"
        case enPl = "en-PL"
        case enPt = "en-PT"
        case enRo = "en-RO"
        case enSe = "en-SE"
        case enUs = "en-US"
        case esEs = "es-ES"
        case esUs = "es-US"
        case fiFi = "fi-FI"
        case frBe = "fr-BE"
        case frCa = "fr-CA"
        case frCh = "fr-CH"
        case frFr = "fr-FR"
        case itCh = "it-CH"
        case itIt = "it-IT"
        case nbNo = "nb-NO"
        case nlBe = "nl-BE"
        case nlNl = "nl-NL"
        case plPl = "pl-PL"
        case ptPt = "pt-PT"
        case roRo = "ro-RO"
        case svFi = "sv-FI"
        case svSe = "sv-SE"
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna {
    @Form(keys: .snake)
    public struct Subscriptions: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna.Subscriptions.Interval
        public var nextBilling: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna.Subscriptions.NextBilling
        public var reference: String
        public var intervalCount: Int64?
        public var name: String?

        public init(
            interval: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna.Subscriptions.Interval,
            nextBilling: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna.Subscriptions.NextBilling,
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

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions.Purpose {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions {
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

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions {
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

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Payto {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Stripe.Change<Int64>?
        public var amountType: Stripe.Change<StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions.AmountType>?
        public var endDate: Stripe.Change<String>?
        public var paymentSchedule: Stripe.Change<StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule>?
        public var paymentsPerPeriod: Stripe.Change<Int64>?
        public var purpose: Stripe.Change<StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions.Purpose>?
        public var startDate: Stripe.Change<String>?

        public init(
            amount: Stripe.Change<Int64>? = nil,
            amountType: Stripe.Change<StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions.AmountType>? = nil,
            endDate: Stripe.Change<String>? = nil,
            paymentSchedule: Stripe.Change<StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule>? = nil,
            paymentsPerPeriod: Stripe.Change<Int64>? = nil,
            purpose: Stripe.Change<StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions.Purpose>? = nil,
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

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions {
    public enum AmountIncludesIof: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case never
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions {
    public enum PaymentSchedule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case halfyearly
        case monthly
        case quarterly
        case weekly
        case yearly
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Pix {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountIncludesIof: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof?
        public var amountType: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions.AmountType?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var endDate: String?
        public var paymentSchedule: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule?
        public var reference: String?
        public var startDate: String?

        public init(
            amount: Int64? = nil,
            amountIncludesIof: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof? = nil,
            amountType: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions.AmountType? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            endDate: String? = nil,
            paymentSchedule: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule? = nil,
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

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.SepaDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var referencePrefix: Stripe.Change<String>?

        public init(referencePrefix: Stripe.Change<String>? = nil) {
            self.referencePrefix = referencePrefix
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Upi.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Upi.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Upi.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Upi {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Upi.MandateOptions.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(
            amount: Int64? = nil,
            amountType: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Upi.MandateOptions.AmountType? = nil,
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

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Upi {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters {
    public enum AccountSubcategories: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    @Form(keys: .snake)
    public struct Filters: Hashable, Sendable, Form.Coded {
        public var accountSubcategories: [StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories]?

        public init(accountSubcategories: [StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories]? = nil) {
            self.accountSubcategories = accountSubcategories
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Permissions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case paymentMethod = "payment_method"
        case transactions
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Prefetch: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case transactions
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.Networks.Requested {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.Networks {
    public enum Requested: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ach
        case usDomesticWire = "us_domestic_wire"
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct FinancialConnections: Hashable, Sendable, Form.Coded {
        public var filters: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters?
        public var permissions: [StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]?
        public var prefetch: [StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]?
        public var returnUrl: String?

        public init(
            filters: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters? = nil,
            permissions: [StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]? = nil,
            prefetch: [StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]? = nil,
            returnUrl: String? = nil
        ) {
            self.filters = filters
            self.permissions = permissions
            self.prefetch = prefetch
            self.returnUrl = returnUrl
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var collectionMethod: String?

        public init(collectionMethod: String? = nil) {
            self.collectionMethod = collectionMethod
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct Networks: Hashable, Sendable, Form.Coded {
        public var requested: [StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.Networks.Requested]?

        public init(requested: [StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.Networks.Requested]? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AcssDebit: Hashable, Sendable, Form.Coded {
        public var currency: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit.Currency?
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions?
        public var verificationMethod: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit.VerificationMethod?

        public init(
            currency: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit.Currency? = nil,
            mandateOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions? = nil,
            verificationMethod: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit.VerificationMethod? = nil
        ) {
            self.currency = currency
            self.mandateOptions = mandateOptions
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct BacsDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.BacsDebit.MandateOptions?

        public init(mandateOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.BacsDebit.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Blik: Hashable, Sendable, Form.Coded {
        public var code: String?
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Blik.MandateOptions?

        public init(code: String? = nil, mandateOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Blik.MandateOptions? = nil) {
            self.code = code
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.MandateOptions?
        public var network: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.Network?
        public var requestThreeDSecure: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.RequestThreeDSecure?
        public var setupCredentialUsage: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.SetupCredentialUsage?
        public var threeDSecure: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure?

        public init(
            mandateOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.MandateOptions? = nil,
            network: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.Network? = nil,
            requestThreeDSecure: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.RequestThreeDSecure? = nil,
            setupCredentialUsage: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.SetupCredentialUsage? = nil,
            threeDSecure: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.network = network
            self.requestThreeDSecure = requestThreeDSecure
            self.setupCredentialUsage = setupCredentialUsage
            self.threeDSecure = threeDSecure
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var onDemand: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna.OnDemand?
        public var preferredLocale: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna.PreferredLocale?
        public var subscriptions: Stripe.Change<[StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna.Subscriptions]>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            onDemand: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna.OnDemand? = nil,
            preferredLocale: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna.PreferredLocale? = nil,
            subscriptions: Stripe.Change<[StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna.Subscriptions]>? = nil
        ) {
            self.currency = currency
            self.onDemand = onDemand
            self.preferredLocale = preferredLocale
            self.subscriptions = subscriptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Paypal: Hashable, Sendable, Form.Coded {
        public var billingAgreementId: String?

        public init(billingAgreementId: String? = nil) {
            self.billingAgreementId = billingAgreementId
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Payto: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions?

        public init(mandateOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Pix: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions?

        public init(mandateOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct SepaDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.SepaDebit.MandateOptions?

        public init(mandateOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.SepaDebit.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Upi.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Upi.SetupFutureUsage>?

        public init(
            mandateOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Upi.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Upi.SetupFutureUsage>? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var financialConnections: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections?
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.MandateOptions?
        public var networks: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.Networks?
        public var verificationMethod: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.VerificationMethod?

        public init(
            financialConnections: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections? = nil,
            mandateOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.MandateOptions? = nil,
            networks: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.Networks? = nil,
            verificationMethod: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount.VerificationMethod? = nil
        ) {
            self.financialConnections = financialConnections
            self.mandateOptions = mandateOptions
            self.networks = networks
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update {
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
        case bokuPromptpay = "boku_promptpay"
        case boleto
        case capchasePay = "capchase_pay"
        case card
        case cardPresent = "card_present"
        case cashapp
        case checkScan = "check_scan"
        case clickToPay = "click_to_pay"
        case crypto
        case customerBalance = "customer_balance"
        case demoPay = "demo_pay"
        case duitnow
        case dummyAuthPush = "dummy_auth_push"
        case dummyPassthroughCard = "dummy_passthrough_card"
        case edenred
        case eps
        case fpx
        case gcash
        case getbalance
        case giftCard = "gift_card"
        case giropay
        case gopay
        case grabpay
        case idBankTransfer = "id_bank_transfer"
        case ideal
        case interacPresent = "interac_present"
        case kakaoPay = "kakao_pay"
        case klarna
        case knet
        case konbini
        case krCard = "kr_card"
        case krMarket = "kr_market"
        case kriya
        case link
        case mbWay = "mb_way"
        case mobilepay
        case momo
        case mondu
        case multibanco
        case naverPay = "naver_pay"
        case netbanking
        case ngBank = "ng_bank"
        case ngBankTransfer = "ng_bank_transfer"
        case ngCard = "ng_card"
        case ngMarket = "ng_market"
        case ngUssd = "ng_ussd"
        case ngWallet = "ng_wallet"
        case nzBankAccount = "nz_bank_account"
        case octopus
        case oxxo
        case p24
        case paperCheck = "paper_check"
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case qris
        case rechnung
        case revolutPay = "revolut_pay"
        case samsungPay = "samsung_pay"
        case satispay
        case scalapay
        case sepaDebit = "sepa_debit"
        case sequra
        case shopPay = "shop_pay"
        case shopeepay
        case sofort
        case southKoreaMarket = "south_korea_market"
        case stripeBalance = "stripe_balance"
        case sunbit
        case swish
        case tamara
        case testPay = "test_pay"
        case touchNGo = "touch_n_go"
        case truemoney
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case usCashVoucher = "us_cash_voucher"
        case vipps
        case wechatPay = "wechat_pay"
        case wero
        case zip
    }
}

extension StripeContracts7.SetupIntents.Request.Update {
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

extension StripeContracts7.SetupIntents.Request.Update {
    public enum FlowDirections: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inbound
        case outbound
    }
}

extension StripeContracts7.SetupIntents.Request.Update {
    @Form(keys: .snake)
    public struct PaymentMethodData: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.TypeValue
        public var acssDebit: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.AcssDebit?
        public var affirm: [String: String]?
        public var afterpayClearpay: [String: String]?
        public var alipay: [String: String]?
        public var allowRedisplay: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.AllowRedisplay?
        public var alma: [String: String]?
        public var amazonPay: [String: String]?
        public var auBecsDebit: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.AuBecsDebit?
        public var bacsDebit: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.BacsDebit?
        public var bancontact: [String: String]?
        public var billie: [String: String]?
        public var billingDetails: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.BillingDetails?
        public var bizum: [String: String]?
        public var blik: [String: String]?
        public var boleto: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Boleto?
        public var cashapp: [String: String]?
        public var crypto: [String: String]?
        public var customerBalance: [String: String]?
        public var eps: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Eps?
        public var fpx: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Fpx?
        public var giropay: [String: String]?
        public var grabpay: [String: String]?
        public var ideal: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Ideal?
        public var interacPresent: [String: String]?
        public var kakaoPay: [String: String]?
        public var klarna: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Klarna?
        public var konbini: [String: String]?
        public var krCard: [String: String]?
        public var link: [String: String]?
        public var mbWay: [String: String]?
        public var metadata: [String: String]?
        public var mobilepay: [String: String]?
        public var multibanco: [String: String]?
        public var naverPay: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.NaverPay?
        public var nzBankAccount: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.NzBankAccount?
        public var oxxo: [String: String]?
        public var p24: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.P24?
        public var payByBank: [String: String]?
        public var payco: [String: String]?
        public var paynow: [String: String]?
        public var paypal: [String: String]?
        public var paypay: [String: String]?
        public var payto: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Payto?
        public var pix: [String: String]?
        public var promptpay: [String: String]?
        public var radarOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.RadarOptions?
        public var revolutPay: [String: String]?
        public var samsungPay: [String: String]?
        public var satispay: [String: String]?
        public var scalapay: [String: String]?
        public var sepaDebit: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.SepaDebit?
        public var sequra: [String: String]?
        public var sofort: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Sofort?
        public var sunbit: [String: String]?
        public var swish: [String: String]?
        public var twint: [String: String]?
        public var upi: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Upi?
        public var usBankAccount: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.UsBankAccount?
        public var wechatPay: [String: String]?
        public var wero: [String: String]?
        public var zip: [String: String]?

        @inline(never)
        public init(
            type: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.TypeValue,
            acssDebit: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.AcssDebit? = nil,
            affirm: [String: String]? = nil,
            afterpayClearpay: [String: String]? = nil,
            alipay: [String: String]? = nil,
            allowRedisplay: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.AllowRedisplay? = nil,
            alma: [String: String]? = nil,
            amazonPay: [String: String]? = nil,
            auBecsDebit: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.AuBecsDebit? = nil,
            bacsDebit: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.BacsDebit? = nil,
            bancontact: [String: String]? = nil,
            billie: [String: String]? = nil,
            billingDetails: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.BillingDetails? = nil,
            bizum: [String: String]? = nil,
            blik: [String: String]? = nil,
            boleto: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Boleto? = nil,
            cashapp: [String: String]? = nil,
            crypto: [String: String]? = nil,
            customerBalance: [String: String]? = nil,
            eps: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Eps? = nil,
            fpx: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Fpx? = nil,
            giropay: [String: String]? = nil,
            grabpay: [String: String]? = nil,
            ideal: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Ideal? = nil,
            interacPresent: [String: String]? = nil,
            kakaoPay: [String: String]? = nil,
            klarna: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Klarna? = nil,
            konbini: [String: String]? = nil,
            krCard: [String: String]? = nil,
            link: [String: String]? = nil,
            mbWay: [String: String]? = nil,
            metadata: [String: String]? = nil,
            mobilepay: [String: String]? = nil,
            multibanco: [String: String]? = nil,
            naverPay: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.NaverPay? = nil,
            nzBankAccount: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.NzBankAccount? = nil,
            oxxo: [String: String]? = nil,
            p24: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.P24? = nil,
            payByBank: [String: String]? = nil,
            payco: [String: String]? = nil,
            paynow: [String: String]? = nil,
            paypal: [String: String]? = nil,
            paypay: [String: String]? = nil,
            payto: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Payto? = nil,
            pix: [String: String]? = nil,
            promptpay: [String: String]? = nil,
            radarOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.RadarOptions? = nil,
            revolutPay: [String: String]? = nil,
            samsungPay: [String: String]? = nil,
            satispay: [String: String]? = nil,
            scalapay: [String: String]? = nil,
            sepaDebit: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.SepaDebit? = nil,
            sequra: [String: String]? = nil,
            sofort: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Sofort? = nil,
            sunbit: [String: String]? = nil,
            swish: [String: String]? = nil,
            twint: [String: String]? = nil,
            upi: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.Upi? = nil,
            usBankAccount: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData.UsBankAccount? = nil,
            wechatPay: [String: String]? = nil,
            wero: [String: String]? = nil,
            zip: [String: String]? = nil
        ) {
            self.type = type
            self.acssDebit = acssDebit
            self.affirm = affirm
            self.afterpayClearpay = afterpayClearpay
            self.alipay = alipay
            self.allowRedisplay = allowRedisplay
            self.alma = alma
            self.amazonPay = amazonPay
            self.auBecsDebit = auBecsDebit
            self.bacsDebit = bacsDebit
            self.bancontact = bancontact
            self.billie = billie
            self.billingDetails = billingDetails
            self.bizum = bizum
            self.blik = blik
            self.boleto = boleto
            self.cashapp = cashapp
            self.crypto = crypto
            self.customerBalance = customerBalance
            self.eps = eps
            self.fpx = fpx
            self.giropay = giropay
            self.grabpay = grabpay
            self.ideal = ideal
            self.interacPresent = interacPresent
            self.kakaoPay = kakaoPay
            self.klarna = klarna
            self.konbini = konbini
            self.krCard = krCard
            self.link = link
            self.mbWay = mbWay
            self.metadata = metadata
            self.mobilepay = mobilepay
            self.multibanco = multibanco
            self.naverPay = naverPay
            self.nzBankAccount = nzBankAccount
            self.oxxo = oxxo
            self.p24 = p24
            self.payByBank = payByBank
            self.payco = payco
            self.paynow = paynow
            self.paypal = paypal
            self.paypay = paypay
            self.payto = payto
            self.pix = pix
            self.promptpay = promptpay
            self.radarOptions = radarOptions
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
            self.wero = wero
            self.zip = zip
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Update {
    @Form(keys: .snake)
    public struct PaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var acssDebit: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit?
        public var amazonPay: [String: String]?
        public var bacsDebit: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.BacsDebit?
        public var bizum: [String: String]?
        public var blik: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Blik?
        public var card: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card?
        public var cardPresent: [String: String]?
        public var klarna: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna?
        public var link: [String: String]?
        public var paypal: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Paypal?
        public var payto: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Payto?
        public var pix: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Pix?
        public var sepaDebit: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.SepaDebit?
        public var upi: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Upi?
        public var usBankAccount: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount?

        @inline(never)
        public init(
            acssDebit: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.AcssDebit? = nil,
            amazonPay: [String: String]? = nil,
            bacsDebit: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.BacsDebit? = nil,
            bizum: [String: String]? = nil,
            blik: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Blik? = nil,
            card: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Card? = nil,
            cardPresent: [String: String]? = nil,
            klarna: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Klarna? = nil,
            link: [String: String]? = nil,
            paypal: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Paypal? = nil,
            payto: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Payto? = nil,
            pix: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Pix? = nil,
            sepaDebit: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.SepaDebit? = nil,
            upi: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.Upi? = nil,
            usBankAccount: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions.UsBankAccount? = nil
        ) {
            self.acssDebit = acssDebit
            self.amazonPay = amazonPay
            self.bacsDebit = bacsDebit
            self.bizum = bizum
            self.blik = blik
            self.card = card
            self.cardPresent = cardPresent
            self.klarna = klarna
            self.link = link
            self.paypal = paypal
            self.payto = payto
            self.pix = pix
            self.sepaDebit = sepaDebit
            self.upi = upi
            self.usBankAccount = usBankAccount
        }
    }
}

extension StripeContracts7.SetupIntents.Request.CancelHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.SetupIntents.Request.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Cancel.CancellationReason {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Cancel {
    public enum CancellationReason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case abandoned
        case duplicate
        case requestedByCustomer = "requested_by_customer"
    }
}

extension StripeContracts7.SetupIntents.Request.ConfirmHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.SetupIntents.Request.ConfirmHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.AllowedPaymentMethodTypes {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.MandateData.SecretKeyParam.CustomerAcceptance.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.MandateData.SecretKeyParam.CustomerAcceptance {
    @Form(keys: .snake)
    public struct Online: Hashable, Sendable, Form.Coded {
        public var ipAddress: String
        public var userAgent: String

        public init(ipAddress: String, userAgent: String) {
            self.ipAddress = ipAddress
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.MandateData.SecretKeyParam.CustomerAcceptance {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offline
        case online
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.MandateData.SecretKeyParam {
    @Form(keys: .snake)
    public struct CustomerAcceptance: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SetupIntents.Request.Confirm.MandateData.SecretKeyParam.CustomerAcceptance.TypeValue
        public var acceptedAt: Int64?
        public var offline: [String: String]?
        public var online: StripeContracts7.SetupIntents.Request.Confirm.MandateData.SecretKeyParam.CustomerAcceptance.Online?

        public init(
            type: StripeContracts7.SetupIntents.Request.Confirm.MandateData.SecretKeyParam.CustomerAcceptance.TypeValue,
            acceptedAt: Int64? = nil,
            offline: [String: String]? = nil,
            online: StripeContracts7.SetupIntents.Request.Confirm.MandateData.SecretKeyParam.CustomerAcceptance.Online? = nil
        ) {
            self.type = type
            self.acceptedAt = acceptedAt
            self.offline = offline
            self.online = online
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.MandateData.ClientKeyParam.CustomerAcceptance.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.MandateData.ClientKeyParam.CustomerAcceptance {
    @Form(keys: .snake)
    public struct Online: Hashable, Sendable, Form.Coded {
        public var ipAddress: String?
        public var userAgent: String?

        public init(ipAddress: String? = nil, userAgent: String? = nil) {
            self.ipAddress = ipAddress
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.MandateData.ClientKeyParam.CustomerAcceptance {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case online
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.MandateData.ClientKeyParam {
    @Form(keys: .snake)
    public struct CustomerAcceptance: Hashable, Sendable, Form.Coded {
        public var online: StripeContracts7.SetupIntents.Request.Confirm.MandateData.ClientKeyParam.CustomerAcceptance.Online
        public let type: StripeContracts7.SetupIntents.Request.Confirm.MandateData.ClientKeyParam.CustomerAcceptance.TypeValue

        public init(online: StripeContracts7.SetupIntents.Request.Confirm.MandateData.ClientKeyParam.CustomerAcceptance.Online) {
            self.online = online
            self.type = .online
        }

        private init(
            online: StripeContracts7.SetupIntents.Request.Confirm.MandateData.ClientKeyParam.CustomerAcceptance.Online,
            type: StripeContracts7.SetupIntents.Request.Confirm.MandateData.ClientKeyParam.CustomerAcceptance.TypeValue
        ) {
            self.online = online
            self.type = type
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.MandateData {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts7.SetupIntents.Request.Confirm.MandateData.SecretKeyParam.fields, node) { return .secretKeyParam(value) }
                if let value = Stripe.read(StripeContracts7.SetupIntents.Request.Confirm.MandateData.ClientKeyParam.fields, node) { return .clientKeyParam(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .secretKeyParam(let value): try StripeContracts7.SetupIntents.Request.Confirm.MandateData.SecretKeyParam.fields.serialize(value, into: &node)
                case .clientKeyParam(let value): try StripeContracts7.SetupIntents.Request.Confirm.MandateData.ClientKeyParam.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.MandateData {
    @Form(keys: .snake)
    public struct SecretKeyParam: Hashable, Sendable, Form.Coded {
        public var customerAcceptance: StripeContracts7.SetupIntents.Request.Confirm.MandateData.SecretKeyParam.CustomerAcceptance

        public init(customerAcceptance: StripeContracts7.SetupIntents.Request.Confirm.MandateData.SecretKeyParam.CustomerAcceptance) {
            self.customerAcceptance = customerAcceptance
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.MandateData {
    @Form(keys: .snake)
    public struct ClientKeyParam: Hashable, Sendable, Form.Coded {
        public var customerAcceptance: StripeContracts7.SetupIntents.Request.Confirm.MandateData.ClientKeyParam.CustomerAcceptance

        public init(customerAcceptance: StripeContracts7.SetupIntents.Request.Confirm.MandateData.ClientKeyParam.CustomerAcceptance) {
            self.customerAcceptance = customerAcceptance
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.AllowRedisplay {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.BillingDetails {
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

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Eps.Bank {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Eps {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case arzteUndApothekerBank = "arzte_und_apotheker_bank"
        case austrianAnadiBankAg = "austrian_anadi_bank_ag"
        case bankAustria = "bank_austria"
        case bankhausCarlSpangler = "bankhaus_carl_spangler"
        case bankhausSchelhammerUndSchatteraAg = "bankhaus_schelhammer_und_schattera_ag"
        case bawagPskAg = "bawag_psk_ag"
        case bksBankAg = "bks_bank_ag"
        case brullKallmusBankAg = "brull_kallmus_bank_ag"
        case btvVierLanderBank = "btv_vier_lander_bank"
        case capitalBankGraweGruppeAg = "capital_bank_grawe_gruppe_ag"
        case deutscheBankAg = "deutsche_bank_ag"
        case dolomitenbank
        case easybankAg = "easybank_ag"
        case ersteBankUndSparkassen = "erste_bank_und_sparkassen"
        case hypoAlpeadriabankInternationalAg = "hypo_alpeadriabank_international_ag"
        case hypoBankBurgenlandAktiengesellschaft = "hypo_bank_burgenland_aktiengesellschaft"
        case hypoNoeLbFurNiederosterreichUWien = "hypo_noe_lb_fur_niederosterreich_u_wien"
        case hypoOberosterreichSalzburgSteiermark = "hypo_oberosterreich_salzburg_steiermark"
        case hypoTirolBankAg = "hypo_tirol_bank_ag"
        case hypoVorarlbergBankAg = "hypo_vorarlberg_bank_ag"
        case marchfelderBank = "marchfelder_bank"
        case oberbankAg = "oberbank_ag"
        case raiffeisenBankengruppeOsterreich = "raiffeisen_bankengruppe_osterreich"
        case schoellerbankAg = "schoellerbank_ag"
        case spardaBankWien = "sparda_bank_wien"
        case volksbankGruppe = "volksbank_gruppe"
        case volkskreditbankAg = "volkskreditbank_ag"
        case vrBankBraunau = "vr_bank_braunau"
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Fpx.Bank {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Fpx {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case affinBank = "affin_bank"
        case agrobank
        case allianceBank = "alliance_bank"
        case ambank
        case bankIslam = "bank_islam"
        case bankMuamalat = "bank_muamalat"
        case bankOfChina = "bank_of_china"
        case bankRakyat = "bank_rakyat"
        case bnpParibas = "bnp_paribas"
        case bsn
        case cimb
        case citibank
        case deutscheBank = "deutsche_bank"
        case hongLeongBank = "hong_leong_bank"
        case hsbc
        case kfh
        case maybank2e
        case maybank2u
        case mbsbBank = "mbsb_bank"
        case ocbc
        case pbEnterprise = "pb_enterprise"
        case publicBank = "public_bank"
        case rhb
        case standardChartered = "standard_chartered"
        case uob
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Ideal.Bank {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Ideal {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case abnAmro = "abn_amro"
        case adyen
        case asnBank = "asn_bank"
        case bunq
        case buut
        case finom
        case handelsbanken
        case ing
        case knab
        case mollie
        case moneyou
        case n26
        case nn
        case rabobank
        case regiobank
        case revolut
        case snsBank = "sns_bank"
        case triodosBank = "triodos_bank"
        case vanLanschot = "van_lanschot"
        case yoursafe
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Klarna {
    @Form(keys: .snake)
    public struct Dob: Hashable, Sendable, Form.Coded {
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

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.NaverPay.Funding {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.NaverPay {
    public enum Funding: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case points
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.P24.Bank {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.P24 {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case aliorBank = "alior_bank"
        case bankMillennium = "bank_millennium"
        case bankNowyBfgSa = "bank_nowy_bfg_sa"
        case bankPekaoSa = "bank_pekao_sa"
        case bankiSpbdzielcze = "banki_spbdzielcze"
        case blik
        case bnpParibas = "bnp_paribas"
        case boz
        case citiHandlowy = "citi_handlowy"
        case creditAgricole = "credit_agricole"
        case envelobank
        case etransferPocztowy24 = "etransfer_pocztowy24"
        case getinBank = "getin_bank"
        case ideabank
        case ing
        case inteligo
        case mbankMtransfer = "mbank_mtransfer"
        case nestPrzelew = "nest_przelew"
        case noblePay = "noble_pay"
        case pbacZIpko = "pbac_z_ipko"
        case plusBank = "plus_bank"
        case santanderPrzelew24 = "santander_przelew24"
        case tmobileUsbugiBankowe = "tmobile_usbugi_bankowe"
        case toyotaBank = "toyota_bank"
        case velobank
        case volkswagenBank = "volkswagen_bank"
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Sofort.Country {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Sofort {
    public enum Country: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case at = "AT"
        case be = "BE"
        case de = "DE"
        case es = "ES"
        case it = "IT"
        case nl = "NL"
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Upi.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Upi.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Upi {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Upi.MandateOptions.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(
            amount: Int64? = nil,
            amountType: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Upi.MandateOptions.AmountType? = nil,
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

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.UsBankAccount.AccountHolderType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.UsBankAccount.AccountType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.UsBankAccount {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case individual
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.UsBankAccount {
    public enum AccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct AcssDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var institutionNumber: String
        public var transitNumber: String

        public init(accountNumber: String, institutionNumber: String, transitNumber: String) {
            self.accountNumber = accountNumber
            self.institutionNumber = institutionNumber
            self.transitNumber = transitNumber
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData {
    public enum AllowRedisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case limited
        case unspecified
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct AuBecsDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var bsbNumber: String

        public init(accountNumber: String, bsbNumber: String) {
            self.accountNumber = accountNumber
            self.bsbNumber = bsbNumber
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct BacsDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String?
        public var sortCode: String?

        public init(accountNumber: String? = nil, sortCode: String? = nil) {
            self.accountNumber = accountNumber
            self.sortCode = sortCode
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct BillingDetails: Hashable, Sendable, Form.Coded {
        public var address: Stripe.Change<StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.BillingDetails.Address>?
        public var email: Stripe.Change<String>?
        public var name: Stripe.Change<String>?
        public var phone: Stripe.Change<String>?
        public var taxId: String?

        public init(
            address: Stripe.Change<StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.BillingDetails.Address>? = nil,
            email: Stripe.Change<String>? = nil,
            name: Stripe.Change<String>? = nil,
            phone: Stripe.Change<String>? = nil,
            taxId: String? = nil
        ) {
            self.address = address
            self.email = email
            self.name = name
            self.phone = phone
            self.taxId = taxId
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct Boleto: Hashable, Sendable, Form.Coded {
        public var taxId: String

        public init(taxId: String) {
            self.taxId = taxId
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct Eps: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Eps.Bank?

        public init(bank: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Eps.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct Fpx: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Fpx.Bank

        public init(bank: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Fpx.Bank) {
            self.bank = bank
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct Ideal: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Ideal.Bank?

        public init(bank: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Ideal.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var dob: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Klarna.Dob?

        public init(dob: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Klarna.Dob? = nil) {
            self.dob = dob
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct NaverPay: Hashable, Sendable, Form.Coded {
        public var funding: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.NaverPay.Funding?

        public init(funding: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.NaverPay.Funding? = nil) {
            self.funding = funding
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct NzBankAccount: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var bankCode: String
        public var branchCode: String
        public var suffix: String
        public var accountHolderName: String?
        public var reference: String?

        public init(accountNumber: String, bankCode: String, branchCode: String, suffix: String, accountHolderName: String? = nil, reference: String? = nil) {
            self.accountNumber = accountNumber
            self.bankCode = bankCode
            self.branchCode = branchCode
            self.suffix = suffix
            self.accountHolderName = accountHolderName
            self.reference = reference
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct P24: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.P24.Bank?

        public init(bank: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.P24.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct Payto: Hashable, Sendable, Form.Coded {
        public var accountNumber: String?
        public var bsbNumber: String?
        public var payId: String?

        public init(accountNumber: String? = nil, bsbNumber: String? = nil, payId: String? = nil) {
            self.accountNumber = accountNumber
            self.bsbNumber = bsbNumber
            self.payId = payId
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct RadarOptions: Hashable, Sendable, Form.Coded {
        public var session: String?

        public init(session: String? = nil) {
            self.session = session
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct SepaDebit: Hashable, Sendable, Form.Coded {
        public var iban: String

        public init(iban: String) {
            self.iban = iban
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct Sofort: Hashable, Sendable, Form.Coded {
        public var country: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Sofort.Country

        public init(country: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Sofort.Country) {
            self.country = country
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Upi.MandateOptions?

        public init(mandateOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Upi.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var accountHolderType: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.UsBankAccount.AccountHolderType?
        public var accountNumber: String?
        public var accountType: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.UsBankAccount.AccountType?
        public var financialConnectionsAccount: String?
        public var routingNumber: String?
        public var token: String?

        public init(
            accountHolderType: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.UsBankAccount.AccountHolderType? = nil,
            accountNumber: String? = nil,
            accountType: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.UsBankAccount.AccountType? = nil,
            financialConnectionsAccount: String? = nil,
            routingNumber: String? = nil,
            token: String? = nil
        ) {
            self.accountHolderType = accountHolderType
            self.accountNumber = accountNumber
            self.accountType = accountType
            self.financialConnectionsAccount = financialConnectionsAccount
            self.routingNumber = routingNumber
            self.token = token
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.Currency {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions.DefaultFor {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum DefaultFor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoice
        case subscription
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum PaymentSchedule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case combined
        case interval
        case sporadic
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum TransactionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case business
        case personal
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit {
    public enum Currency: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cad
        case usd
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var customMandateUrl: Stripe.Change<String>?
        public var defaultFor: [StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions.DefaultFor]?
        public var intervalDescription: String?
        public var paymentSchedule: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule?
        public var transactionType: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType?

        public init(
            customMandateUrl: Stripe.Change<String>? = nil,
            defaultFor: [StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions.DefaultFor]? = nil,
            intervalDescription: String? = nil,
            paymentSchedule: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule? = nil,
            transactionType: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType? = nil
        ) {
            self.customMandateUrl = customMandateUrl
            self.defaultFor = defaultFor
            self.intervalDescription = intervalDescription
            self.paymentSchedule = paymentSchedule
            self.transactionType = transactionType
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.BacsDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var referencePrefix: Stripe.Change<String>?

        public init(referencePrefix: Stripe.Change<String>? = nil) {
            self.referencePrefix = referencePrefix
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Blik {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var expiresAt: Int64?

        public init(expiresAt: Int64? = nil) {
            self.expiresAt = expiresAt
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.MandateOptions.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.MandateOptions {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case sporadic
        case week
        case year
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.Network {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.RequestThreeDSecure {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.SetupCredentialUsage {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.AresTransStatus {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.ElectronicCommerceIndicator {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires.CbAvalgo {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires {
    public enum CbAvalgo: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _0 = "0"
        case _1 = "1"
        case _2 = "2"
        case _3 = "3"
        case _4 = "4"
        case a = "A"
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions {
    @Form(keys: .snake)
    public struct CartesBancaires: Hashable, Sendable, Form.Coded {
        public var cbAvalgo: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires.CbAvalgo
        public var cbExemption: String?
        public var cbScore: Int64?

        public init(
            cbAvalgo: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires.CbAvalgo,
            cbExemption: String? = nil,
            cbScore: Int64? = nil
        ) {
            self.cbAvalgo = cbAvalgo
            self.cbExemption = cbExemption
            self.cbScore = cbScore
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.Version {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure {
    public enum AresTransStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case a = "A"
        case c = "C"
        case i = "I"
        case n = "N"
        case r = "R"
        case u = "U"
        case y = "Y"
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure {
    public enum ElectronicCommerceIndicator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _01 = "01"
        case _02 = "02"
        case _05 = "05"
        case _06 = "06"
        case _07 = "07"
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure {
    @Form(keys: .snake)
    public struct NetworkOptions: Hashable, Sendable, Form.Coded {
        public var cartesBancaires: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires?

        public init(cartesBancaires: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires? = nil) {
            self.cartesBancaires = cartesBancaires
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure {
    public enum Version: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _102 = "1.0.2"
        case _210 = "2.1.0"
        case _220 = "2.2.0"
        case _230 = "2.3.0"
        case _231 = "2.3.1"
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var amountType: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.MandateOptions.AmountType
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var interval: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.MandateOptions.Interval
        public var reference: String
        public var startDate: Int64
        public var description: String?
        public var endDate: Int64?
        public var intervalCount: Int64?
        public var supportedTypes: [String]?

        public init(
            amount: Int64,
            amountType: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.MandateOptions.AmountType,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            interval: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.MandateOptions.Interval,
            reference: String,
            startDate: Int64,
            description: String? = nil,
            endDate: Int64? = nil,
            intervalCount: Int64? = nil,
            supportedTypes: [String]? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.currency = currency
            self.interval = interval
            self.reference = reference
            self.startDate = startDate
            self.description = description
            self.endDate = endDate
            self.intervalCount = intervalCount
            self.supportedTypes = supportedTypes
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card {
    public enum Network: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case amex
        case cartesBancaires = "cartes_bancaires"
        case diners
        case discover
        case eftposAu = "eftpos_au"
        case girocard
        case interac
        case jcb
        case link
        case mastercard
        case unionpay
        case unknown
        case visa
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card {
    public enum RequestThreeDSecure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case automatic
        case challenge
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card {
    public enum SetupCredentialUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case installment
        case recurring
        case unscheduled
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct ThreeDSecure: Hashable, Sendable, Form.Coded {
        public var aresTransStatus: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.AresTransStatus?
        public var cryptogram: String?
        public var electronicCommerceIndicator: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.ElectronicCommerceIndicator?
        public var networkOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions?
        public var requestorChallengeIndicator: String?
        public var transactionId: String?
        public var version: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.Version?

        public init(
            aresTransStatus: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.AresTransStatus? = nil,
            cryptogram: String? = nil,
            electronicCommerceIndicator: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.ElectronicCommerceIndicator? = nil,
            networkOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions? = nil,
            requestorChallengeIndicator: String? = nil,
            transactionId: String? = nil,
            version: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.Version? = nil
        ) {
            self.aresTransStatus = aresTransStatus
            self.cryptogram = cryptogram
            self.electronicCommerceIndicator = electronicCommerceIndicator
            self.networkOptions = networkOptions
            self.requestorChallengeIndicator = requestorChallengeIndicator
            self.transactionId = transactionId
            self.version = version
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna.OnDemand.PurchaseInterval {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna.OnDemand {
    public enum PurchaseInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna.PreferredLocale {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna.Subscriptions.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna.Subscriptions {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna.Subscriptions {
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

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna {
    @Form(keys: .snake)
    public struct OnDemand: Hashable, Sendable, Form.Coded {
        public var averageAmount: Int64?
        public var maximumAmount: Int64?
        public var minimumAmount: Int64?
        public var purchaseInterval: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna.OnDemand.PurchaseInterval?
        public var purchaseIntervalCount: Int64?

        public init(
            averageAmount: Int64? = nil,
            maximumAmount: Int64? = nil,
            minimumAmount: Int64? = nil,
            purchaseInterval: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna.OnDemand.PurchaseInterval? = nil,
            purchaseIntervalCount: Int64? = nil
        ) {
            self.averageAmount = averageAmount
            self.maximumAmount = maximumAmount
            self.minimumAmount = minimumAmount
            self.purchaseInterval = purchaseInterval
            self.purchaseIntervalCount = purchaseIntervalCount
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna {
    public enum PreferredLocale: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case csCz = "cs-CZ"
        case daDk = "da-DK"
        case deAt = "de-AT"
        case deCh = "de-CH"
        case deDe = "de-DE"
        case elGr = "el-GR"
        case enAt = "en-AT"
        case enAu = "en-AU"
        case enBe = "en-BE"
        case enCa = "en-CA"
        case enCh = "en-CH"
        case enCz = "en-CZ"
        case enDe = "en-DE"
        case enDk = "en-DK"
        case enEs = "en-ES"
        case enFi = "en-FI"
        case enFr = "en-FR"
        case enGb = "en-GB"
        case enGr = "en-GR"
        case enIe = "en-IE"
        case enIt = "en-IT"
        case enNl = "en-NL"
        case enNo = "en-NO"
        case enNz = "en-NZ"
        case enPl = "en-PL"
        case enPt = "en-PT"
        case enRo = "en-RO"
        case enSe = "en-SE"
        case enUs = "en-US"
        case esEs = "es-ES"
        case esUs = "es-US"
        case fiFi = "fi-FI"
        case frBe = "fr-BE"
        case frCa = "fr-CA"
        case frCh = "fr-CH"
        case frFr = "fr-FR"
        case itCh = "it-CH"
        case itIt = "it-IT"
        case nbNo = "nb-NO"
        case nlBe = "nl-BE"
        case nlNl = "nl-NL"
        case plPl = "pl-PL"
        case ptPt = "pt-PT"
        case roRo = "ro-RO"
        case svFi = "sv-FI"
        case svSe = "sv-SE"
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna {
    @Form(keys: .snake)
    public struct Subscriptions: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna.Subscriptions.Interval
        public var nextBilling: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna.Subscriptions.NextBilling
        public var reference: String
        public var intervalCount: Int64?
        public var name: String?

        public init(
            interval: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna.Subscriptions.Interval,
            nextBilling: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna.Subscriptions.NextBilling,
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

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions.Purpose {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions {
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

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions {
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

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Payto {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Stripe.Change<Int64>?
        public var amountType: Stripe.Change<StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions.AmountType>?
        public var endDate: Stripe.Change<String>?
        public var paymentSchedule: Stripe.Change<StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule>?
        public var paymentsPerPeriod: Stripe.Change<Int64>?
        public var purpose: Stripe.Change<StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions.Purpose>?
        public var startDate: Stripe.Change<String>?

        public init(
            amount: Stripe.Change<Int64>? = nil,
            amountType: Stripe.Change<StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions.AmountType>? = nil,
            endDate: Stripe.Change<String>? = nil,
            paymentSchedule: Stripe.Change<StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule>? = nil,
            paymentsPerPeriod: Stripe.Change<Int64>? = nil,
            purpose: Stripe.Change<StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions.Purpose>? = nil,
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

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions {
    public enum AmountIncludesIof: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case never
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions {
    public enum PaymentSchedule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case halfyearly
        case monthly
        case quarterly
        case weekly
        case yearly
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Pix {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountIncludesIof: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof?
        public var amountType: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions.AmountType?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var endDate: String?
        public var paymentSchedule: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule?
        public var reference: String?
        public var startDate: String?

        public init(
            amount: Int64? = nil,
            amountIncludesIof: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof? = nil,
            amountType: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions.AmountType? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            endDate: String? = nil,
            paymentSchedule: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule? = nil,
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

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.SepaDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var referencePrefix: Stripe.Change<String>?

        public init(referencePrefix: Stripe.Change<String>? = nil) {
            self.referencePrefix = referencePrefix
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Upi.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Upi.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Upi.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Upi {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Upi.MandateOptions.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(
            amount: Int64? = nil,
            amountType: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Upi.MandateOptions.AmountType? = nil,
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

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Upi {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters {
    public enum AccountSubcategories: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    @Form(keys: .snake)
    public struct Filters: Hashable, Sendable, Form.Coded {
        public var accountSubcategories: [StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories]?

        public init(accountSubcategories: [StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories]? = nil) {
            self.accountSubcategories = accountSubcategories
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Permissions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case paymentMethod = "payment_method"
        case transactions
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Prefetch: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case transactions
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.Networks.Requested {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.Networks {
    public enum Requested: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ach
        case usDomesticWire = "us_domestic_wire"
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct FinancialConnections: Hashable, Sendable, Form.Coded {
        public var filters: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters?
        public var permissions: [StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]?
        public var prefetch: [StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]?
        public var returnUrl: String?

        public init(
            filters: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters? = nil,
            permissions: [StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]? = nil,
            prefetch: [StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]? = nil,
            returnUrl: String? = nil
        ) {
            self.filters = filters
            self.permissions = permissions
            self.prefetch = prefetch
            self.returnUrl = returnUrl
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var collectionMethod: String?

        public init(collectionMethod: String? = nil) {
            self.collectionMethod = collectionMethod
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct Networks: Hashable, Sendable, Form.Coded {
        public var requested: [StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.Networks.Requested]?

        public init(requested: [StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.Networks.Requested]? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AcssDebit: Hashable, Sendable, Form.Coded {
        public var currency: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.Currency?
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions?
        public var verificationMethod: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.VerificationMethod?

        public init(
            currency: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.Currency? = nil,
            mandateOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions? = nil,
            verificationMethod: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.VerificationMethod? = nil
        ) {
            self.currency = currency
            self.mandateOptions = mandateOptions
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct BacsDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.BacsDebit.MandateOptions?

        public init(mandateOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.BacsDebit.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Blik: Hashable, Sendable, Form.Coded {
        public var code: String?
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Blik.MandateOptions?

        public init(code: String? = nil, mandateOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Blik.MandateOptions? = nil) {
            self.code = code
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.MandateOptions?
        public var network: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.Network?
        public var requestThreeDSecure: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.RequestThreeDSecure?
        public var setupCredentialUsage: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.SetupCredentialUsage?
        public var threeDSecure: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure?

        public init(
            mandateOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.MandateOptions? = nil,
            network: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.Network? = nil,
            requestThreeDSecure: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.RequestThreeDSecure? = nil,
            setupCredentialUsage: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.SetupCredentialUsage? = nil,
            threeDSecure: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.network = network
            self.requestThreeDSecure = requestThreeDSecure
            self.setupCredentialUsage = setupCredentialUsage
            self.threeDSecure = threeDSecure
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var onDemand: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna.OnDemand?
        public var preferredLocale: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna.PreferredLocale?
        public var subscriptions: Stripe.Change<[StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna.Subscriptions]>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            onDemand: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna.OnDemand? = nil,
            preferredLocale: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna.PreferredLocale? = nil,
            subscriptions: Stripe.Change<[StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna.Subscriptions]>? = nil
        ) {
            self.currency = currency
            self.onDemand = onDemand
            self.preferredLocale = preferredLocale
            self.subscriptions = subscriptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Paypal: Hashable, Sendable, Form.Coded {
        public var billingAgreementId: String?

        public init(billingAgreementId: String? = nil) {
            self.billingAgreementId = billingAgreementId
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Payto: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions?

        public init(mandateOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Pix: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions?

        public init(mandateOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct SepaDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.SepaDebit.MandateOptions?

        public init(mandateOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.SepaDebit.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Upi.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Upi.SetupFutureUsage>?

        public init(
            mandateOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Upi.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Upi.SetupFutureUsage>? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var financialConnections: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections?
        public var mandateOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.MandateOptions?
        public var networks: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.Networks?
        public var verificationMethod: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.VerificationMethod?

        public init(
            financialConnections: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections? = nil,
            mandateOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.MandateOptions? = nil,
            networks: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.Networks? = nil,
            verificationMethod: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.VerificationMethod? = nil
        ) {
            self.financialConnections = financialConnections
            self.mandateOptions = mandateOptions
            self.networks = networks
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm {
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
        case bokuPromptpay = "boku_promptpay"
        case boleto
        case capchasePay = "capchase_pay"
        case card
        case cardPresent = "card_present"
        case cashapp
        case checkScan = "check_scan"
        case clickToPay = "click_to_pay"
        case crypto
        case customerBalance = "customer_balance"
        case demoPay = "demo_pay"
        case duitnow
        case dummyAuthPush = "dummy_auth_push"
        case dummyPassthroughCard = "dummy_passthrough_card"
        case edenred
        case eps
        case fpx
        case gcash
        case getbalance
        case giftCard = "gift_card"
        case giropay
        case gopay
        case grabpay
        case idBankTransfer = "id_bank_transfer"
        case ideal
        case interacPresent = "interac_present"
        case kakaoPay = "kakao_pay"
        case klarna
        case knet
        case konbini
        case krCard = "kr_card"
        case krMarket = "kr_market"
        case kriya
        case link
        case mbWay = "mb_way"
        case mobilepay
        case momo
        case mondu
        case multibanco
        case naverPay = "naver_pay"
        case netbanking
        case ngBank = "ng_bank"
        case ngBankTransfer = "ng_bank_transfer"
        case ngCard = "ng_card"
        case ngMarket = "ng_market"
        case ngUssd = "ng_ussd"
        case ngWallet = "ng_wallet"
        case nzBankAccount = "nz_bank_account"
        case octopus
        case oxxo
        case p24
        case paperCheck = "paper_check"
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case qris
        case rechnung
        case revolutPay = "revolut_pay"
        case samsungPay = "samsung_pay"
        case satispay
        case scalapay
        case sepaDebit = "sepa_debit"
        case sequra
        case shopPay = "shop_pay"
        case shopeepay
        case sofort
        case southKoreaMarket = "south_korea_market"
        case stripeBalance = "stripe_balance"
        case sunbit
        case swish
        case tamara
        case testPay = "test_pay"
        case touchNGo = "touch_n_go"
        case truemoney
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case usCashVoucher = "us_cash_voucher"
        case vipps
        case wechatPay = "wechat_pay"
        case wero
        case zip
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm {
    public indirect enum MandateData: Hashable, Sendable, Form.Coded {
        case secretKeyParam(StripeContracts7.SetupIntents.Request.Confirm.MandateData.SecretKeyParam)
        case clientKeyParam(StripeContracts7.SetupIntents.Request.Confirm.MandateData.ClientKeyParam)
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm {
    @Form(keys: .snake)
    public struct PaymentMethodData: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.TypeValue
        public var acssDebit: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.AcssDebit?
        public var affirm: [String: String]?
        public var afterpayClearpay: [String: String]?
        public var alipay: [String: String]?
        public var allowRedisplay: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.AllowRedisplay?
        public var alma: [String: String]?
        public var amazonPay: [String: String]?
        public var auBecsDebit: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.AuBecsDebit?
        public var bacsDebit: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.BacsDebit?
        public var bancontact: [String: String]?
        public var billie: [String: String]?
        public var billingDetails: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.BillingDetails?
        public var bizum: [String: String]?
        public var blik: [String: String]?
        public var boleto: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Boleto?
        public var cashapp: [String: String]?
        public var crypto: [String: String]?
        public var customerBalance: [String: String]?
        public var eps: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Eps?
        public var fpx: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Fpx?
        public var giropay: [String: String]?
        public var grabpay: [String: String]?
        public var ideal: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Ideal?
        public var interacPresent: [String: String]?
        public var kakaoPay: [String: String]?
        public var klarna: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Klarna?
        public var konbini: [String: String]?
        public var krCard: [String: String]?
        public var link: [String: String]?
        public var mbWay: [String: String]?
        public var metadata: [String: String]?
        public var mobilepay: [String: String]?
        public var multibanco: [String: String]?
        public var naverPay: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.NaverPay?
        public var nzBankAccount: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.NzBankAccount?
        public var oxxo: [String: String]?
        public var p24: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.P24?
        public var payByBank: [String: String]?
        public var payco: [String: String]?
        public var paynow: [String: String]?
        public var paypal: [String: String]?
        public var paypay: [String: String]?
        public var payto: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Payto?
        public var pix: [String: String]?
        public var promptpay: [String: String]?
        public var radarOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.RadarOptions?
        public var revolutPay: [String: String]?
        public var samsungPay: [String: String]?
        public var satispay: [String: String]?
        public var scalapay: [String: String]?
        public var sepaDebit: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.SepaDebit?
        public var sequra: [String: String]?
        public var sofort: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Sofort?
        public var sunbit: [String: String]?
        public var swish: [String: String]?
        public var twint: [String: String]?
        public var upi: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Upi?
        public var usBankAccount: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.UsBankAccount?
        public var wechatPay: [String: String]?
        public var wero: [String: String]?
        public var zip: [String: String]?

        @inline(never)
        public init(
            type: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.TypeValue,
            acssDebit: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.AcssDebit? = nil,
            affirm: [String: String]? = nil,
            afterpayClearpay: [String: String]? = nil,
            alipay: [String: String]? = nil,
            allowRedisplay: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.AllowRedisplay? = nil,
            alma: [String: String]? = nil,
            amazonPay: [String: String]? = nil,
            auBecsDebit: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.AuBecsDebit? = nil,
            bacsDebit: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.BacsDebit? = nil,
            bancontact: [String: String]? = nil,
            billie: [String: String]? = nil,
            billingDetails: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.BillingDetails? = nil,
            bizum: [String: String]? = nil,
            blik: [String: String]? = nil,
            boleto: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Boleto? = nil,
            cashapp: [String: String]? = nil,
            crypto: [String: String]? = nil,
            customerBalance: [String: String]? = nil,
            eps: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Eps? = nil,
            fpx: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Fpx? = nil,
            giropay: [String: String]? = nil,
            grabpay: [String: String]? = nil,
            ideal: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Ideal? = nil,
            interacPresent: [String: String]? = nil,
            kakaoPay: [String: String]? = nil,
            klarna: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Klarna? = nil,
            konbini: [String: String]? = nil,
            krCard: [String: String]? = nil,
            link: [String: String]? = nil,
            mbWay: [String: String]? = nil,
            metadata: [String: String]? = nil,
            mobilepay: [String: String]? = nil,
            multibanco: [String: String]? = nil,
            naverPay: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.NaverPay? = nil,
            nzBankAccount: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.NzBankAccount? = nil,
            oxxo: [String: String]? = nil,
            p24: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.P24? = nil,
            payByBank: [String: String]? = nil,
            payco: [String: String]? = nil,
            paynow: [String: String]? = nil,
            paypal: [String: String]? = nil,
            paypay: [String: String]? = nil,
            payto: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Payto? = nil,
            pix: [String: String]? = nil,
            promptpay: [String: String]? = nil,
            radarOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.RadarOptions? = nil,
            revolutPay: [String: String]? = nil,
            samsungPay: [String: String]? = nil,
            satispay: [String: String]? = nil,
            scalapay: [String: String]? = nil,
            sepaDebit: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.SepaDebit? = nil,
            sequra: [String: String]? = nil,
            sofort: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Sofort? = nil,
            sunbit: [String: String]? = nil,
            swish: [String: String]? = nil,
            twint: [String: String]? = nil,
            upi: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.Upi? = nil,
            usBankAccount: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData.UsBankAccount? = nil,
            wechatPay: [String: String]? = nil,
            wero: [String: String]? = nil,
            zip: [String: String]? = nil
        ) {
            self.type = type
            self.acssDebit = acssDebit
            self.affirm = affirm
            self.afterpayClearpay = afterpayClearpay
            self.alipay = alipay
            self.allowRedisplay = allowRedisplay
            self.alma = alma
            self.amazonPay = amazonPay
            self.auBecsDebit = auBecsDebit
            self.bacsDebit = bacsDebit
            self.bancontact = bancontact
            self.billie = billie
            self.billingDetails = billingDetails
            self.bizum = bizum
            self.blik = blik
            self.boleto = boleto
            self.cashapp = cashapp
            self.crypto = crypto
            self.customerBalance = customerBalance
            self.eps = eps
            self.fpx = fpx
            self.giropay = giropay
            self.grabpay = grabpay
            self.ideal = ideal
            self.interacPresent = interacPresent
            self.kakaoPay = kakaoPay
            self.klarna = klarna
            self.konbini = konbini
            self.krCard = krCard
            self.link = link
            self.mbWay = mbWay
            self.metadata = metadata
            self.mobilepay = mobilepay
            self.multibanco = multibanco
            self.naverPay = naverPay
            self.nzBankAccount = nzBankAccount
            self.oxxo = oxxo
            self.p24 = p24
            self.payByBank = payByBank
            self.payco = payco
            self.paynow = paynow
            self.paypal = paypal
            self.paypay = paypay
            self.payto = payto
            self.pix = pix
            self.promptpay = promptpay
            self.radarOptions = radarOptions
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
            self.wero = wero
            self.zip = zip
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm {
    @Form(keys: .snake)
    public struct PaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var acssDebit: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit?
        public var amazonPay: [String: String]?
        public var bacsDebit: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.BacsDebit?
        public var bizum: [String: String]?
        public var blik: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Blik?
        public var card: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card?
        public var cardPresent: [String: String]?
        public var klarna: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna?
        public var link: [String: String]?
        public var paypal: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Paypal?
        public var payto: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Payto?
        public var pix: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Pix?
        public var sepaDebit: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.SepaDebit?
        public var upi: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Upi?
        public var usBankAccount: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount?

        @inline(never)
        public init(
            acssDebit: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.AcssDebit? = nil,
            amazonPay: [String: String]? = nil,
            bacsDebit: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.BacsDebit? = nil,
            bizum: [String: String]? = nil,
            blik: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Blik? = nil,
            card: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Card? = nil,
            cardPresent: [String: String]? = nil,
            klarna: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Klarna? = nil,
            link: [String: String]? = nil,
            paypal: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Paypal? = nil,
            payto: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Payto? = nil,
            pix: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Pix? = nil,
            sepaDebit: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.SepaDebit? = nil,
            upi: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.Upi? = nil,
            usBankAccount: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount? = nil
        ) {
            self.acssDebit = acssDebit
            self.amazonPay = amazonPay
            self.bacsDebit = bacsDebit
            self.bizum = bizum
            self.blik = blik
            self.card = card
            self.cardPresent = cardPresent
            self.klarna = klarna
            self.link = link
            self.paypal = paypal
            self.payto = payto
            self.pix = pix
            self.sepaDebit = sepaDebit
            self.upi = upi
            self.usBankAccount = usBankAccount
        }
    }
}

extension StripeContracts7.SetupIntents.Request.Confirm {
    @Form(keys: .snake)
    public struct RadarOptions: Hashable, Sendable, Form.Coded {
        public var isFreeTrial: Bool?

        public init(isFreeTrial: Bool? = nil) {
            self.isFreeTrial = isFreeTrial
        }
    }
}

extension StripeContracts7.SetupIntents.Request.VerifyMicrodepositsHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.SetupIntents.Request.VerifyMicrodepositsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
