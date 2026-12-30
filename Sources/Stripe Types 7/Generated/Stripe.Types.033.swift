public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mandate: Hashable, Sendable, JSON.Coded {
        public var customerAcceptance: Stripe.CustomerAcceptance
        public var id: String
        public var livemode: Bool
        public let object: Stripe.Mandate.Object
        public var paymentMethod: Stripe.Expandable<Stripe.PaymentMethod>
        public var paymentMethodDetails: Stripe.MandatePaymentMethodDetails
        public var status: Stripe.Mandate.Status
        public var type: Stripe.Mandate.TypeValue
        public var multiUse: Stripe.MandateMultiUse?
        public var onBehalfOf: String?
        public var singleUse: Stripe.MandateSingleUse?

        @inline(never)
        public init(
            customerAcceptance: Stripe.CustomerAcceptance,
            id: String,
            livemode: Bool,
            paymentMethod: Stripe.Expandable<Stripe.PaymentMethod>,
            paymentMethodDetails: Stripe.MandatePaymentMethodDetails,
            status: Stripe.Mandate.Status,
            type: Stripe.Mandate.TypeValue,
            multiUse: Stripe.MandateMultiUse? = nil,
            onBehalfOf: String? = nil,
            singleUse: Stripe.MandateSingleUse? = nil
        ) {
            self.customerAcceptance = customerAcceptance
            self.id = id
            self.livemode = livemode
            self.paymentMethod = paymentMethod
            self.paymentMethodDetails = paymentMethodDetails
            self.status = status
            self.type = type
            self.multiUse = multiUse
            self.onBehalfOf = onBehalfOf
            self.singleUse = singleUse
            self.object = .mandate
        }

        private init(
            customerAcceptance: Stripe.CustomerAcceptance,
            id: String,
            livemode: Bool,
            object: Stripe.Mandate.Object,
            paymentMethod: Stripe.Expandable<Stripe.PaymentMethod>,
            paymentMethodDetails: Stripe.MandatePaymentMethodDetails,
            status: Stripe.Mandate.Status,
            type: Stripe.Mandate.TypeValue,
            multiUse: Stripe.MandateMultiUse?,
            onBehalfOf: String?,
            singleUse: Stripe.MandateSingleUse?
        ) {
            self.customerAcceptance = customerAcceptance
            self.id = id
            self.livemode = livemode
            self.object = object
            self.paymentMethod = paymentMethod
            self.paymentMethodDetails = paymentMethodDetails
            self.status = status
            self.type = type
            self.multiUse = multiUse
            self.onBehalfOf = onBehalfOf
            self.singleUse = singleUse
        }
    }
}

extension Stripe.Mandate.Object {
    public var description: String { rawValue }
}

extension Stripe.Mandate.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.Mandate.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "multi_use": .multiUse
            case "single_use": .singleUse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .multiUse: "multi_use"
        case .singleUse: "single_use"
        case .other(let value): value
        }
    }
}

extension Stripe.Mandate {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mandate
    }
}

extension Stripe.Mandate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.Mandate {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case multiUse
        case singleUse
        case other(String)
    }
}
