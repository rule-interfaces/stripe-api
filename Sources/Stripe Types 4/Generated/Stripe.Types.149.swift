public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeVisaCompellingEvidence3DisputedTransaction: Hashable, Sendable, JSON.Coded {
        public var customerAccountId: String?
        public var customerDeviceFingerprint: String?
        public var customerDeviceId: String?
        public var customerEmailAddress: String?
        public var customerPurchaseIp: String?
        public var merchandiseOrServices: Stripe.DisputeVisaCompellingEvidence3DisputedTransaction.MerchandiseOrServices?
        public var productDescription: String?
        public var shippingAddress: Stripe.DisputeTransactionShippingAddress?

        public init(
            customerAccountId: String? = nil,
            customerDeviceFingerprint: String? = nil,
            customerDeviceId: String? = nil,
            customerEmailAddress: String? = nil,
            customerPurchaseIp: String? = nil,
            merchandiseOrServices: Stripe.DisputeVisaCompellingEvidence3DisputedTransaction.MerchandiseOrServices? = nil,
            productDescription: String? = nil,
            shippingAddress: Stripe.DisputeTransactionShippingAddress? = nil
        ) {
            self.customerAccountId = customerAccountId
            self.customerDeviceFingerprint = customerDeviceFingerprint
            self.customerDeviceId = customerDeviceId
            self.customerEmailAddress = customerEmailAddress
            self.customerPurchaseIp = customerPurchaseIp
            self.merchandiseOrServices = merchandiseOrServices
            self.productDescription = productDescription
            self.shippingAddress = shippingAddress
        }
    }
}

extension Stripe.DisputeVisaCompellingEvidence3DisputedTransaction.MerchandiseOrServices {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "merchandise": .merchandise
            case "services": .services
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .merchandise: "merchandise"
        case .services: "services"
        case .other(let value): value
        }
    }
}

extension Stripe.DisputeVisaCompellingEvidence3DisputedTransaction {
    public enum MerchandiseOrServices: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchandise
        case services
        case other(String)
    }
}
