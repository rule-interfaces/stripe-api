public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedDiscount: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedDiscount.Deleted
        public var id: String
        public let object: Stripe.DeletedDiscount.Object
        public var start: Int64
        public var checkoutSession: String?
        public var customer: Stripe.DeletedDiscount.Customer?
        public var customerAccount: String?
        public var invoice: String?
        public var invoiceItem: String?
        public var promotionCode: Stripe.Expandable<Stripe.PromotionCode>?
        public var source: Stripe.DiscountSource?
        public var subscription: String?
        public var subscriptionItem: String?

        public init(
            id: String,
            start: Int64,
            checkoutSession: String? = nil,
            customer: Stripe.DeletedDiscount.Customer? = nil,
            customerAccount: String? = nil,
            invoice: String? = nil,
            invoiceItem: String? = nil,
            promotionCode: Stripe.Expandable<Stripe.PromotionCode>? = nil,
            source: Stripe.DiscountSource? = nil,
            subscription: String? = nil,
            subscriptionItem: String? = nil
        ) {
            self.id = id
            self.start = start
            self.checkoutSession = checkoutSession
            self.customer = customer
            self.customerAccount = customerAccount
            self.invoice = invoice
            self.invoiceItem = invoiceItem
            self.promotionCode = promotionCode
            self.source = source
            self.subscription = subscription
            self.subscriptionItem = subscriptionItem
            self.deleted = .`true`
            self.object = .discount
        }

        private init(
            deleted: Stripe.DeletedDiscount.Deleted,
            id: String,
            object: Stripe.DeletedDiscount.Object,
            start: Int64,
            checkoutSession: String?,
            customer: Stripe.DeletedDiscount.Customer?,
            customerAccount: String?,
            invoice: String?,
            invoiceItem: String?,
            promotionCode: Stripe.Expandable<Stripe.PromotionCode>?,
            source: Stripe.DiscountSource?,
            subscription: String?,
            subscriptionItem: String?
        ) {
            self.deleted = deleted
            self.id = id
            self.object = object
            self.start = start
            self.checkoutSession = checkoutSession
            self.customer = customer
            self.customerAccount = customerAccount
            self.invoice = invoice
            self.invoiceItem = invoiceItem
            self.promotionCode = promotionCode
            self.source = source
            self.subscription = subscription
            self.subscriptionItem = subscriptionItem
        }
    }
}

extension Stripe.DeletedDiscount.Customer {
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

extension Stripe.DeletedDiscount.Deleted {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Stripe.DeletedDiscount.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedDiscount {
    public enum Customer: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case customer(Stripe.Customer)
        indirect case deletedCustomer(Stripe.DeletedCustomer)
        case other(JSON)
    }
}

extension Stripe.DeletedDiscount {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedDiscount {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case discount
    }
}
