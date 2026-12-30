public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionCustomerDetails: Hashable, Sendable, JSON.Coded {
        public var address: Stripe.Address?
        public var businessName: String?
        public var email: String?
        public var individualName: String?
        public var name: String?
        public var phone: String?
        public var taxExempt: Stripe.PaymentPagesCheckoutSessionCustomerDetails.TaxExempt?
        public var taxIds: [Stripe.PaymentPagesCheckoutSessionTaxId]?

        public init(
            address: Stripe.Address? = nil,
            businessName: String? = nil,
            email: String? = nil,
            individualName: String? = nil,
            name: String? = nil,
            phone: String? = nil,
            taxExempt: Stripe.PaymentPagesCheckoutSessionCustomerDetails.TaxExempt? = nil,
            taxIds: [Stripe.PaymentPagesCheckoutSessionTaxId]? = nil
        ) {
            self.address = address
            self.businessName = businessName
            self.email = email
            self.individualName = individualName
            self.name = name
            self.phone = phone
            self.taxExempt = taxExempt
            self.taxIds = taxIds
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionCustomerDetails.TaxExempt {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exempt": .exempt
            case "none": .none
            case "reverse": .reverse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exempt: "exempt"
        case .none: "none"
        case .reverse: "reverse"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionCustomerDetails {
    public enum TaxExempt: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exempt
        case none
        case reverse
        case other(String)
    }
}
