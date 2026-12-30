public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingCardShipping: Hashable, Sendable, JSON.Coded {
        public var address: Stripe.Address
        public var name: String
        public var service: Stripe.IssuingCardShipping.Service
        public var type: Stripe.IssuingCardShipping.TypeValue
        public var addressValidation: Stripe.IssuingCardShippingAddressValidation?
        public var businessName: String?
        public var carrier: Stripe.IssuingCardShipping.Carrier?
        public var customs: Stripe.IssuingCardShippingCustoms?
        public var deliveredAt: Int64?
        public var eta: Int64?
        public var phoneNumber: String?
        public var requireSignature: Bool?
        public var shippedAt: Int64?
        public var status: Stripe.IssuingCardShipping.Status?
        public var trackingNumber: String?
        public var trackingUrl: String?

        public init(
            address: Stripe.Address,
            name: String,
            service: Stripe.IssuingCardShipping.Service,
            type: Stripe.IssuingCardShipping.TypeValue,
            addressValidation: Stripe.IssuingCardShippingAddressValidation? = nil,
            businessName: String? = nil,
            carrier: Stripe.IssuingCardShipping.Carrier? = nil,
            customs: Stripe.IssuingCardShippingCustoms? = nil,
            deliveredAt: Int64? = nil,
            eta: Int64? = nil,
            phoneNumber: String? = nil,
            requireSignature: Bool? = nil,
            shippedAt: Int64? = nil,
            status: Stripe.IssuingCardShipping.Status? = nil,
            trackingNumber: String? = nil,
            trackingUrl: String? = nil
        ) {
            self.address = address
            self.name = name
            self.service = service
            self.type = type
            self.addressValidation = addressValidation
            self.businessName = businessName
            self.carrier = carrier
            self.customs = customs
            self.deliveredAt = deliveredAt
            self.eta = eta
            self.phoneNumber = phoneNumber
            self.requireSignature = requireSignature
            self.shippedAt = shippedAt
            self.status = status
            self.trackingNumber = trackingNumber
            self.trackingUrl = trackingUrl
        }
    }
}

extension Stripe.IssuingCardShipping.Carrier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "australia_post": .australiaPost
            case "correos": .correos
            case "dhl": .dhl
            case "fedex": .fedex
            case "royal_mail": .royalMail
            case "usps": .usps
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .australiaPost: "australia_post"
        case .correos: "correos"
        case .dhl: "dhl"
        case .fedex: "fedex"
        case .royalMail: "royal_mail"
        case .usps: "usps"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCardShipping.Service {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "express": .express
            case "priority": .priority
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .express: "express"
        case .priority: "priority"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCardShipping.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "delivered": .delivered
            case "failure": .failure
            case "pending": .pending
            case "returned": .returned
            case "shipped": .shipped
            case "submitted": .submitted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .delivered: "delivered"
        case .failure: "failure"
        case .pending: "pending"
        case .returned: "returned"
        case .shipped: "shipped"
        case .submitted: "submitted"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCardShipping.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bulk": .bulk
            case "individual": .individual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bulk: "bulk"
        case .individual: "individual"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCardShipping {
    public enum Carrier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case australiaPost
        case correos
        case dhl
        case fedex
        case royalMail
        case usps
        case other(String)
    }
}

extension Stripe.IssuingCardShipping {
    public enum Service: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case express
        case priority
        case standard
        case other(String)
    }
}

extension Stripe.IssuingCardShipping {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case delivered
        case failure
        case pending
        case returned
        case shipped
        case submitted
        case other(String)
    }
}

extension Stripe.IssuingCardShipping {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bulk
        case individual
        case other(String)
    }
}
