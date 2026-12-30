public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionCode: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var code: String
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.PromotionCode.Object
        public var restrictions: Stripe.PromotionCodesResourceRestrictions
        public var timesRedeemed: Int64
        public var customer: Stripe.PromotionCode.Customer?
        public var customerAccount: String?
        public var expiresAt: Int64?
        public var maxRedemptions: Int64?
        public var metadata: [String: String]?
        public var promotion: Stripe.PromotionCodesResourcePromotion?

        public init(
            active: Bool,
            code: String,
            created: Int64,
            id: String,
            livemode: Bool,
            restrictions: Stripe.PromotionCodesResourceRestrictions,
            timesRedeemed: Int64,
            customer: Stripe.PromotionCode.Customer? = nil,
            customerAccount: String? = nil,
            expiresAt: Int64? = nil,
            maxRedemptions: Int64? = nil,
            metadata: [String: String]? = nil,
            promotion: Stripe.PromotionCodesResourcePromotion? = nil
        ) {
            self.active = active
            self.code = code
            self.created = created
            self.id = id
            self.livemode = livemode
            self.restrictions = restrictions
            self.timesRedeemed = timesRedeemed
            self.customer = customer
            self.customerAccount = customerAccount
            self.expiresAt = expiresAt
            self.maxRedemptions = maxRedemptions
            self.metadata = metadata
            self.promotion = promotion
            self.object = .promotionCode
        }

        private init(
            active: Bool,
            code: String,
            created: Int64,
            id: String,
            livemode: Bool,
            object: Stripe.PromotionCode.Object,
            restrictions: Stripe.PromotionCodesResourceRestrictions,
            timesRedeemed: Int64,
            customer: Stripe.PromotionCode.Customer?,
            customerAccount: String?,
            expiresAt: Int64?,
            maxRedemptions: Int64?,
            metadata: [String: String]?,
            promotion: Stripe.PromotionCodesResourcePromotion?
        ) {
            self.active = active
            self.code = code
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.restrictions = restrictions
            self.timesRedeemed = timesRedeemed
            self.customer = customer
            self.customerAccount = customerAccount
            self.expiresAt = expiresAt
            self.maxRedemptions = maxRedemptions
            self.metadata = metadata
            self.promotion = promotion
        }
    }
}

extension Stripe.PromotionCode.Customer {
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

extension Stripe.PromotionCode.Object {
    public var description: String { rawValue }
}

extension Stripe.PromotionCode {
    public enum Customer: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case customer(Stripe.Customer)
        indirect case deletedCustomer(Stripe.DeletedCustomer)
        case other(JSON)
    }
}

extension Stripe.PromotionCode {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case promotionCode = "promotion_code"
    }
}
