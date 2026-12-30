public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxTransactionLineItem: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var amountTax: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.TaxTransactionLineItem.Object
        public var quantity: Int64
        public var reference: String
        public var taxBehavior: Stripe.TaxTransactionLineItem.TaxBehavior
        public var taxCode: String
        public var type: Stripe.TaxTransactionLineItem.TypeValue
        public var metadata: [String: String]?
        public var product: String?
        public var reversal: Stripe.TaxProductResourceTaxTransactionLineItemResourceReversal?

        public init(
            amount: Int64,
            amountTax: Int64,
            id: String,
            livemode: Bool,
            quantity: Int64,
            reference: String,
            taxBehavior: Stripe.TaxTransactionLineItem.TaxBehavior,
            taxCode: String,
            type: Stripe.TaxTransactionLineItem.TypeValue,
            metadata: [String: String]? = nil,
            product: String? = nil,
            reversal: Stripe.TaxProductResourceTaxTransactionLineItemResourceReversal? = nil
        ) {
            self.amount = amount
            self.amountTax = amountTax
            self.id = id
            self.livemode = livemode
            self.quantity = quantity
            self.reference = reference
            self.taxBehavior = taxBehavior
            self.taxCode = taxCode
            self.type = type
            self.metadata = metadata
            self.product = product
            self.reversal = reversal
            self.object = .taxTransactionLineItem
        }

        private init(
            amount: Int64,
            amountTax: Int64,
            id: String,
            livemode: Bool,
            object: Stripe.TaxTransactionLineItem.Object,
            quantity: Int64,
            reference: String,
            taxBehavior: Stripe.TaxTransactionLineItem.TaxBehavior,
            taxCode: String,
            type: Stripe.TaxTransactionLineItem.TypeValue,
            metadata: [String: String]?,
            product: String?,
            reversal: Stripe.TaxProductResourceTaxTransactionLineItemResourceReversal?
        ) {
            self.amount = amount
            self.amountTax = amountTax
            self.id = id
            self.livemode = livemode
            self.object = object
            self.quantity = quantity
            self.reference = reference
            self.taxBehavior = taxBehavior
            self.taxCode = taxCode
            self.type = type
            self.metadata = metadata
            self.product = product
            self.reversal = reversal
        }
    }
}

extension Stripe.TaxTransactionLineItem.Object {
    public var description: String { rawValue }
}

extension Stripe.TaxTransactionLineItem.TaxBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exclusive": .exclusive
            case "inclusive": .inclusive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exclusive: "exclusive"
        case .inclusive: "inclusive"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxTransactionLineItem.TypeValue {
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

extension Stripe.TaxTransactionLineItem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case taxTransactionLineItem = "tax.transaction_line_item"
    }
}

extension Stripe.TaxTransactionLineItem {
    public enum TaxBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exclusive
        case inclusive
        case other(String)
    }
}

extension Stripe.TaxTransactionLineItem {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reversal
        case transaction
        case other(String)
    }
}
