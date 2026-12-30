public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceSettingQuoteSetting: Hashable, Sendable, JSON.Coded {
        public var issuer: Stripe.ConnectAccountReference
        public var customFields: [Stripe.InvoiceSettingCustomField]?
        public var daysUntilDue: Int64?
        public var description: String?
        public var footer: String?

        public init(issuer: Stripe.ConnectAccountReference, customFields: [Stripe.InvoiceSettingCustomField]? = nil, daysUntilDue: Int64? = nil, description: String? = nil, footer: String? = nil) {
            self.issuer = issuer
            self.customFields = customFields
            self.daysUntilDue = daysUntilDue
            self.description = description
            self.footer = footer
        }
    }
}
