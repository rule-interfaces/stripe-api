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

extension StripeContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Charges: Charges.Interface, Sendable {
        public protocol Interface {
            var search: StripeContracts3.Charges.Search { get }
            var dispute: StripeContracts3.Charges.Dispute { get }
            var refunds: StripeContracts3.Charges.Refunds { get }
            func list(_ query: StripeContracts3.Charges.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts3.Charges.Reply.List
            func create(_ headers: StripeContracts3.Charges.Request.CreateHeaders, _ request: StripeContracts3.Charges.Request.Create) async throws(Stripe.Failure) -> Stripe.Charge
            func get(charge: String, _ query: StripeContracts3.Charges.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Charge
            func update(charge: String, _ headers: StripeContracts3.Charges.Request.UpdateHeaders, _ request: StripeContracts3.Charges.Request.Update) async throws(Stripe.Failure) -> Stripe.Charge
            func capture(charge: String, _ headers: StripeContracts3.Charges.Request.CaptureHeaders, _ request: StripeContracts3.Charges.Request.Capture) async throws(Stripe.Failure) -> Stripe.Charge
            func refund(charge: String, _ headers: StripeContracts3.Charges.Request.RefundHeaders, _ request: StripeContracts3.Charges.Request.Refund) async throws(Stripe.Failure) -> Stripe.Charge
        }
    }
}

extension StripeContracts3.Charges: HTTP.Interface {}

extension StripeContracts3.Charges.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/charges"
        HTTP.Query.form(StripeContracts3.Charges.Request.ListQuery.self)
    }
}

extension StripeContracts3.Charges.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/charges"
        HTTP.Header.record(StripeContracts3.Charges.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts3.Charges.Request.Create.self)
    }
}

extension StripeContracts3.Charges.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/charges/search")
        "v1/charges"
        \.charge
        HTTP.Query.form(StripeContracts3.Charges.Request.GetQuery.self)
    }
}

extension StripeContracts3.Charges.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/charges"
        \.charge
        HTTP.Header.record(StripeContracts3.Charges.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts3.Charges.Request.Update.self)
    }
}

extension StripeContracts3.Charges.Capture: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/charges"
        \.charge
        "capture"
        HTTP.Header.record(StripeContracts3.Charges.Request.CaptureHeaders.self)
        HTTP.Body.form(StripeContracts3.Charges.Request.Capture.self)
    }
}

extension StripeContracts3.Charges.Refund: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/charges"
        \.charge
        "refund"
        HTTP.Header.record(StripeContracts3.Charges.Request.RefundHeaders.self)
        HTTP.Body.form(StripeContracts3.Charges.Request.Refund.self)
    }
}

extension StripeContracts3.Charges {
    public enum Request {}
}

extension StripeContracts3.Charges.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts3.Charges.Request.ListQuery.Created?
        public var customer: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var paymentIntent: String?
        public var startingAfter: String?
        public var transferGroup: String?

        public init(
            created: StripeContracts3.Charges.Request.ListQuery.Created? = nil,
            customer: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            paymentIntent: String? = nil,
            startingAfter: String? = nil,
            transferGroup: String? = nil
        ) {
            self.created = created
            self.customer = customer
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.paymentIntent = paymentIntent
            self.startingAfter = startingAfter
            self.transferGroup = transferGroup
        }
    }
}

extension StripeContracts3.Charges.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Charges.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var applicationFee: Int64?
        public var applicationFeeAmount: Int64?
        public var capture: Bool?
        public var card: StripeContracts3.Charges.Request.Create.Card?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var customer: String?
        public var description: String?
        public var destination: StripeContracts3.Charges.Request.Create.Destination?
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?
        public var onBehalfOf: String?
        public var radarOptions: StripeContracts3.Charges.Request.Create.RadarOptions?
        public var receiptEmail: String?
        public var shipping: StripeContracts3.Charges.Request.Create.Shipping?
        public var source: String?
        public var statementDescriptor: String?
        public var statementDescriptorSuffix: String?
        public var transferData: StripeContracts3.Charges.Request.Create.TransferData?
        public var transferGroup: String?

        public init(
            amount: Int64? = nil,
            applicationFee: Int64? = nil,
            applicationFeeAmount: Int64? = nil,
            capture: Bool? = nil,
            card: StripeContracts3.Charges.Request.Create.Card? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            customer: String? = nil,
            description: String? = nil,
            destination: StripeContracts3.Charges.Request.Create.Destination? = nil,
            expand: [String]? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            onBehalfOf: String? = nil,
            radarOptions: StripeContracts3.Charges.Request.Create.RadarOptions? = nil,
            receiptEmail: String? = nil,
            shipping: StripeContracts3.Charges.Request.Create.Shipping? = nil,
            source: String? = nil,
            statementDescriptor: String? = nil,
            statementDescriptorSuffix: String? = nil,
            transferData: StripeContracts3.Charges.Request.Create.TransferData? = nil,
            transferGroup: String? = nil
        ) {
            self.amount = amount
            self.applicationFee = applicationFee
            self.applicationFeeAmount = applicationFeeAmount
            self.capture = capture
            self.card = card
            self.currency = currency
            self.customer = customer
            self.description = description
            self.destination = destination
            self.expand = expand
            self.metadata = metadata
            self.onBehalfOf = onBehalfOf
            self.radarOptions = radarOptions
            self.receiptEmail = receiptEmail
            self.shipping = shipping
            self.source = source
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.transferData = transferData
            self.transferGroup = transferGroup
        }
    }
}

extension StripeContracts3.Charges.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.Charges.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Charges.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var customer: String?
        public var description: String?
        public var expand: [String]?
        public var fraudDetails: StripeContracts3.Charges.Request.Update.FraudDetails?
        public var metadata: Stripe.Change<[String: String]>?
        public var receiptEmail: String?
        public var shipping: StripeContracts3.Charges.Request.Update.Shipping?
        public var transferGroup: String?

        public init(
            customer: String? = nil,
            description: String? = nil,
            expand: [String]? = nil,
            fraudDetails: StripeContracts3.Charges.Request.Update.FraudDetails? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            receiptEmail: String? = nil,
            shipping: StripeContracts3.Charges.Request.Update.Shipping? = nil,
            transferGroup: String? = nil
        ) {
            self.customer = customer
            self.description = description
            self.expand = expand
            self.fraudDetails = fraudDetails
            self.metadata = metadata
            self.receiptEmail = receiptEmail
            self.shipping = shipping
            self.transferGroup = transferGroup
        }
    }
}

extension StripeContracts3.Charges.Request {
    public struct CaptureHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Charges.Request {
    @Form(keys: .snake)
    public struct Capture: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var applicationFee: Int64?
        public var applicationFeeAmount: Int64?
        public var expand: [String]?
        public var receiptEmail: String?
        public var statementDescriptor: String?
        public var statementDescriptorSuffix: String?
        public var transferData: StripeContracts3.Charges.Request.Capture.TransferData?
        public var transferGroup: String?

        public init(
            amount: Int64? = nil,
            applicationFee: Int64? = nil,
            applicationFeeAmount: Int64? = nil,
            expand: [String]? = nil,
            receiptEmail: String? = nil,
            statementDescriptor: String? = nil,
            statementDescriptorSuffix: String? = nil,
            transferData: StripeContracts3.Charges.Request.Capture.TransferData? = nil,
            transferGroup: String? = nil
        ) {
            self.amount = amount
            self.applicationFee = applicationFee
            self.applicationFeeAmount = applicationFeeAmount
            self.expand = expand
            self.receiptEmail = receiptEmail
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.transferData = transferData
            self.transferGroup = transferGroup
        }
    }
}

extension StripeContracts3.Charges.Request {
    public struct RefundHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Charges.Request {
    @Form(keys: .snake)
    public struct Refund: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var expand: [String]?
        public var instructionsEmail: String?
        public var metadata: Stripe.Change<[String: String]>?
        public var paymentIntent: String?
        public var reason: StripeContracts3.Charges.Request.Refund.Reason?
        public var refundApplicationFee: Bool?
        public var reverseTransfer: Bool?

        public init(
            amount: Int64? = nil,
            expand: [String]? = nil,
            instructionsEmail: String? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            paymentIntent: String? = nil,
            reason: StripeContracts3.Charges.Request.Refund.Reason? = nil,
            refundApplicationFee: Bool? = nil,
            reverseTransfer: Bool? = nil
        ) {
            self.amount = amount
            self.expand = expand
            self.instructionsEmail = instructionsEmail
            self.metadata = metadata
            self.paymentIntent = paymentIntent
            self.reason = reason
            self.refundApplicationFee = refundApplicationFee
            self.reverseTransfer = reverseTransfer
        }
    }
}

extension StripeContracts3.Charges {
    public enum Reply {}
}

extension StripeContracts3.Charges.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Charge]
        public var hasMore: Bool
        public let object: StripeContracts3.Charges.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Charge], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Charge], hasMore: Bool, object: StripeContracts3.Charges.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts3.Charges.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts3.Charges.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts3.Charges.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts3.Charges.Request.ListQuery.Created {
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

extension StripeContracts3.Charges.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts3.Charges.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts3.Charges.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts3.Charges.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts3.Charges.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Charges.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Charges.Request.Create.Card.CustomerPaymentSourceCard {
    @Form(keys: .snake)
    public struct NetworkToken: Hashable, Sendable, Form.Coded {
        public var number: String?

        public init(number: String? = nil) {
            self.number = number
        }
    }
}

extension StripeContracts3.Charges.Request.Create.Card {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts3.Charges.Request.Create.Card.CustomerPaymentSourceCard.fields, node) { return .customerPaymentSourceCard(value) }
                if let value = Stripe.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .customerPaymentSourceCard(let value): try StripeContracts3.Charges.Request.Create.Card.CustomerPaymentSourceCard.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts3.Charges.Request.Create.Card {
    @Form(keys: .snake)
    public struct CustomerPaymentSourceCard: Hashable, Sendable, Form.Coded {
        public var expMonth: Int64
        public var expYear: Int64
        public var number: String
        public var addressCity: String?
        public var addressCountry: String?
        public var addressLine1: String?
        public var addressLine2: String?
        public var addressState: String?
        public var addressZip: String?
        public var cvc: String?
        public var encrypted: String?
        public var metadata: [String: String]?
        public var name: String?
        public var networkToken: StripeContracts3.Charges.Request.Create.Card.CustomerPaymentSourceCard.NetworkToken?
        public var object: String?
        public var swipeData: String?

        public init(
            expMonth: Int64,
            expYear: Int64,
            number: String,
            addressCity: String? = nil,
            addressCountry: String? = nil,
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            addressState: String? = nil,
            addressZip: String? = nil,
            cvc: String? = nil,
            encrypted: String? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            networkToken: StripeContracts3.Charges.Request.Create.Card.CustomerPaymentSourceCard.NetworkToken? = nil,
            object: String? = nil,
            swipeData: String? = nil
        ) {
            self.expMonth = expMonth
            self.expYear = expYear
            self.number = number
            self.addressCity = addressCity
            self.addressCountry = addressCountry
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.addressState = addressState
            self.addressZip = addressZip
            self.cvc = cvc
            self.encrypted = encrypted
            self.metadata = metadata
            self.name = name
            self.networkToken = networkToken
            self.object = object
            self.swipeData = swipeData
        }
    }
}

extension StripeContracts3.Charges.Request.Create.Destination {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts3.Charges.Request.Create.Destination.DestinationSpecs.fields, node) { return .destinationSpecs(value) }
                if let value = Stripe.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .destinationSpecs(let value): try StripeContracts3.Charges.Request.Create.Destination.DestinationSpecs.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts3.Charges.Request.Create.Destination {
    @Form(keys: .snake)
    public struct DestinationSpecs: Hashable, Sendable, Form.Coded {
        public var account: String
        public var amount: Int64?

        public init(account: String, amount: Int64? = nil) {
            self.account = account
            self.amount = amount
        }
    }
}

extension StripeContracts3.Charges.Request.Create.Shipping {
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

extension StripeContracts3.Charges.Request.Create {
    public indirect enum Card: Hashable, Sendable, Form.Coded {
        case customerPaymentSourceCard(StripeContracts3.Charges.Request.Create.Card.CustomerPaymentSourceCard)
        case text(String)
    }
}

extension StripeContracts3.Charges.Request.Create {
    public indirect enum Destination: Hashable, Sendable, Form.Coded {
        case destinationSpecs(StripeContracts3.Charges.Request.Create.Destination.DestinationSpecs)
        case text(String)
    }
}

extension StripeContracts3.Charges.Request.Create {
    @Form(keys: .snake)
    public struct RadarOptions: Hashable, Sendable, Form.Coded {
        public var session: String?

        public init(session: String? = nil) {
            self.session = session
        }
    }
}

extension StripeContracts3.Charges.Request.Create {
    @Form(keys: .snake)
    public struct Shipping: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts3.Charges.Request.Create.Shipping.Address
        public var name: String
        public var carrier: String?
        public var phone: String?
        public var trackingNumber: String?

        public init(address: StripeContracts3.Charges.Request.Create.Shipping.Address, name: String, carrier: String? = nil, phone: String? = nil, trackingNumber: String? = nil) {
            self.address = address
            self.name = name
            self.carrier = carrier
            self.phone = phone
            self.trackingNumber = trackingNumber
        }
    }
}

extension StripeContracts3.Charges.Request.Create {
    @Form(keys: .snake)
    public struct TransferData: Hashable, Sendable, Form.Coded {
        public var destination: String
        public var amount: Int64?
        public var description: String?

        public init(destination: String, amount: Int64? = nil, description: String? = nil) {
            self.destination = destination
            self.amount = amount
            self.description = description
        }
    }
}

extension StripeContracts3.Charges.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Charges.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Charges.Request.Update.FraudDetails.UserReport {
    public var description: String { rawValue }
}

extension StripeContracts3.Charges.Request.Update.FraudDetails {
    public enum UserReport: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fraudulent
        case safe
    }
}

extension StripeContracts3.Charges.Request.Update.Shipping {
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

extension StripeContracts3.Charges.Request.Update {
    @Form(keys: .snake)
    public struct FraudDetails: Hashable, Sendable, Form.Coded {
        public var userReport: Stripe.Change<StripeContracts3.Charges.Request.Update.FraudDetails.UserReport>

        public init(userReport: Stripe.Change<StripeContracts3.Charges.Request.Update.FraudDetails.UserReport>) {
            self.userReport = userReport
        }
    }
}

extension StripeContracts3.Charges.Request.Update {
    @Form(keys: .snake)
    public struct Shipping: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts3.Charges.Request.Update.Shipping.Address
        public var name: String
        public var carrier: String?
        public var phone: String?
        public var trackingNumber: String?

        public init(address: StripeContracts3.Charges.Request.Update.Shipping.Address, name: String, carrier: String? = nil, phone: String? = nil, trackingNumber: String? = nil) {
            self.address = address
            self.name = name
            self.carrier = carrier
            self.phone = phone
            self.trackingNumber = trackingNumber
        }
    }
}

extension StripeContracts3.Charges.Request.CaptureHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Charges.Request.CaptureHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Charges.Request.Capture {
    @Form(keys: .snake)
    public struct TransferData: Hashable, Sendable, Form.Coded {
        public var amount: Int64?

        public init(amount: Int64? = nil) {
            self.amount = amount
        }
    }
}

extension StripeContracts3.Charges.Request.RefundHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Charges.Request.RefundHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Charges.Request.Refund.Reason {
    public var description: String { rawValue }
}

extension StripeContracts3.Charges.Request.Refund {
    public enum Reason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case duplicate
        case fraudulent
        case requestedByCustomer = "requested_by_customer"
    }
}
