public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupAttempt: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.SetupAttempt.Object
        public var paymentMethod: Stripe.Expandable<Stripe.PaymentMethod>
        public var paymentMethodDetails: Stripe.SetupAttemptPaymentMethodDetails
        public var setupIntent: Stripe.Expandable<Stripe.SetupIntent>
        public var status: String
        public var usage: String
        public var application: Stripe.Expandable<Stripe.Application>?
        public var attachToSelf: Bool?
        public var customer: Stripe.SetupAttempt.Customer?
        public var customerAccount: String?
        public var flowDirections: [Stripe.SetupAttempt.FlowDirections]?
        public var onBehalfOf: Stripe.Expandable<Stripe.Account>?
        public var setupError: Stripe.ApiErrors?

        @inline(never)
        public init(
            created: Int64,
            id: String,
            livemode: Bool,
            paymentMethod: Stripe.Expandable<Stripe.PaymentMethod>,
            paymentMethodDetails: Stripe.SetupAttemptPaymentMethodDetails,
            setupIntent: Stripe.Expandable<Stripe.SetupIntent>,
            status: String,
            usage: String,
            application: Stripe.Expandable<Stripe.Application>? = nil,
            attachToSelf: Bool? = nil,
            customer: Stripe.SetupAttempt.Customer? = nil,
            customerAccount: String? = nil,
            flowDirections: [Stripe.SetupAttempt.FlowDirections]? = nil,
            onBehalfOf: Stripe.Expandable<Stripe.Account>? = nil,
            setupError: Stripe.ApiErrors? = nil
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.paymentMethod = paymentMethod
            self.paymentMethodDetails = paymentMethodDetails
            self.setupIntent = setupIntent
            self.status = status
            self.usage = usage
            self.application = application
            self.attachToSelf = attachToSelf
            self.customer = customer
            self.customerAccount = customerAccount
            self.flowDirections = flowDirections
            self.onBehalfOf = onBehalfOf
            self.setupError = setupError
            self.object = .setupAttempt
        }

        private init(
            created: Int64,
            id: String,
            livemode: Bool,
            object: Stripe.SetupAttempt.Object,
            paymentMethod: Stripe.Expandable<Stripe.PaymentMethod>,
            paymentMethodDetails: Stripe.SetupAttemptPaymentMethodDetails,
            setupIntent: Stripe.Expandable<Stripe.SetupIntent>,
            status: String,
            usage: String,
            application: Stripe.Expandable<Stripe.Application>?,
            attachToSelf: Bool?,
            customer: Stripe.SetupAttempt.Customer?,
            customerAccount: String?,
            flowDirections: [Stripe.SetupAttempt.FlowDirections]?,
            onBehalfOf: Stripe.Expandable<Stripe.Account>?,
            setupError: Stripe.ApiErrors?
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.paymentMethod = paymentMethod
            self.paymentMethodDetails = paymentMethodDetails
            self.setupIntent = setupIntent
            self.status = status
            self.usage = usage
            self.application = application
            self.attachToSelf = attachToSelf
            self.customer = customer
            self.customerAccount = customerAccount
            self.flowDirections = flowDirections
            self.onBehalfOf = onBehalfOf
            self.setupError = setupError
        }
    }
}

extension Stripe.SetupAttempt.Customer {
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

extension Stripe.SetupAttempt.FlowDirections {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inbound": .inbound
            case "outbound": .outbound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inbound: "inbound"
        case .outbound: "outbound"
        case .other(let value): value
        }
    }
}

extension Stripe.SetupAttempt.Object {
    public var description: String { rawValue }
}

extension Stripe.SetupAttempt {
    public enum Customer: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case customer(Stripe.Customer)
        indirect case deletedCustomer(Stripe.DeletedCustomer)
        case other(JSON)
    }
}

extension Stripe.SetupAttempt {
    public enum FlowDirections: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbound
        case outbound
        case other(String)
    }
}

extension Stripe.SetupAttempt {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case setupAttempt = "setup_attempt"
    }
}
