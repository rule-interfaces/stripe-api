public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionInvoiceSettings: Hashable, Sendable, JSON.Coded {
        public var accountTaxIds: [Stripe.PaymentPagesCheckoutSessionInvoiceSettings.AccountTaxIds]?
        public var customFields: [Stripe.InvoiceSettingCustomField]?
        public var description: String?
        public var footer: String?
        public var issuer: Stripe.ConnectAccountReference?
        public var metadata: [String: String]?
        public var renderingOptions: Stripe.InvoiceSettingCheckoutRenderingOptions?

        public init(
            accountTaxIds: [Stripe.PaymentPagesCheckoutSessionInvoiceSettings.AccountTaxIds]? = nil,
            customFields: [Stripe.InvoiceSettingCustomField]? = nil,
            description: String? = nil,
            footer: String? = nil,
            issuer: Stripe.ConnectAccountReference? = nil,
            metadata: [String: String]? = nil,
            renderingOptions: Stripe.InvoiceSettingCheckoutRenderingOptions? = nil
        ) {
            self.accountTaxIds = accountTaxIds
            self.customFields = customFields
            self.description = description
            self.footer = footer
            self.issuer = issuer
            self.metadata = metadata
            self.renderingOptions = renderingOptions
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionInvoiceSettings.AccountTaxIds {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("tax_id") { return .deletedTaxId(try Stripe.DeletedTaxId.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("tax_id") { return .taxId(try Stripe.TaxId.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .taxId(let value): try Stripe.TaxId.coder.json(value)
                case .deletedTaxId(let value): try Stripe.DeletedTaxId.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentPagesCheckoutSessionInvoiceSettings {
    public enum AccountTaxIds: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case taxId(Stripe.TaxId)
        indirect case deletedTaxId(Stripe.DeletedTaxId)
        case other(JSON)
    }
}
