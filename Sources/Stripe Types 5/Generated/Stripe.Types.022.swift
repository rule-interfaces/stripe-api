public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxTransaction: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var currency: String
        public var customerDetails: Stripe.TaxProductResourceCustomerDetails
        public var id: String
        public var livemode: Bool
        public let object: Stripe.TaxTransaction.Object
        public var postedAt: Int64
        public var reference: String
        public var taxDate: Int64
        public var type: Stripe.TaxTransaction.TypeValue
        public var customer: String?
        public var lineItems: Stripe.TaxTransaction.LineItems?
        public var metadata: [String: String]?
        public var reversal: Stripe.TaxProductResourceTaxTransactionResourceReversal?
        public var shipFromDetails: Stripe.TaxProductResourceShipFromDetails?
        public var shippingCost: Stripe.TaxProductResourceTaxTransactionShippingCost?

        public init(
            created: Int64,
            currency: String,
            customerDetails: Stripe.TaxProductResourceCustomerDetails,
            id: String,
            livemode: Bool,
            postedAt: Int64,
            reference: String,
            taxDate: Int64,
            type: Stripe.TaxTransaction.TypeValue,
            customer: String? = nil,
            lineItems: Stripe.TaxTransaction.LineItems? = nil,
            metadata: [String: String]? = nil,
            reversal: Stripe.TaxProductResourceTaxTransactionResourceReversal? = nil,
            shipFromDetails: Stripe.TaxProductResourceShipFromDetails? = nil,
            shippingCost: Stripe.TaxProductResourceTaxTransactionShippingCost? = nil
        ) {
            self.created = created
            self.currency = currency
            self.customerDetails = customerDetails
            self.id = id
            self.livemode = livemode
            self.postedAt = postedAt
            self.reference = reference
            self.taxDate = taxDate
            self.type = type
            self.customer = customer
            self.lineItems = lineItems
            self.metadata = metadata
            self.reversal = reversal
            self.shipFromDetails = shipFromDetails
            self.shippingCost = shippingCost
            self.object = .taxTransaction
        }

        private init(
            created: Int64,
            currency: String,
            customerDetails: Stripe.TaxProductResourceCustomerDetails,
            id: String,
            livemode: Bool,
            object: Stripe.TaxTransaction.Object,
            postedAt: Int64,
            reference: String,
            taxDate: Int64,
            type: Stripe.TaxTransaction.TypeValue,
            customer: String?,
            lineItems: Stripe.TaxTransaction.LineItems?,
            metadata: [String: String]?,
            reversal: Stripe.TaxProductResourceTaxTransactionResourceReversal?,
            shipFromDetails: Stripe.TaxProductResourceShipFromDetails?,
            shippingCost: Stripe.TaxProductResourceTaxTransactionShippingCost?
        ) {
            self.created = created
            self.currency = currency
            self.customerDetails = customerDetails
            self.id = id
            self.livemode = livemode
            self.object = object
            self.postedAt = postedAt
            self.reference = reference
            self.taxDate = taxDate
            self.type = type
            self.customer = customer
            self.lineItems = lineItems
            self.metadata = metadata
            self.reversal = reversal
            self.shipFromDetails = shipFromDetails
            self.shippingCost = shippingCost
        }
    }
}

extension Stripe.TaxTransaction.LineItems.Object {
    public var description: String { rawValue }
}

extension Stripe.TaxTransaction.LineItems {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.TaxTransaction.Object {
    public var description: String { rawValue }
}

extension Stripe.TaxTransaction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "reversal": .reversal
            case "transaction": .transaction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reversal: "reversal"
        case .transaction: "transaction"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxTransaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TaxTransactionLineItem]
        public var hasMore: Bool
        public let object: Stripe.TaxTransaction.LineItems.Object
        public var url: String

        public init(data: [Stripe.TaxTransactionLineItem], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TaxTransactionLineItem], hasMore: Bool, object: Stripe.TaxTransaction.LineItems.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension Stripe.TaxTransaction {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case taxTransaction = "tax.transaction"
    }
}

extension Stripe.TaxTransaction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reversal
        case transaction
        case other(String)
    }
}
