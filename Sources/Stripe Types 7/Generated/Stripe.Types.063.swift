public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceSettingCustomerSetting: Hashable, Sendable, JSON.Coded {
        public var customFields: [Stripe.InvoiceSettingCustomField]?
        public var defaultPaymentMethod: Stripe.Expandable<Stripe.PaymentMethod>?
        public var footer: String?
        public var renderingOptions: Stripe.InvoiceSettingCustomerRenderingOptions?

        public init(
            customFields: [Stripe.InvoiceSettingCustomField]? = nil,
            defaultPaymentMethod: Stripe.Expandable<Stripe.PaymentMethod>? = nil,
            footer: String? = nil,
            renderingOptions: Stripe.InvoiceSettingCustomerRenderingOptions? = nil
        ) {
            self.customFields = customFields
            self.defaultPaymentMethod = defaultPaymentMethod
            self.footer = footer
            self.renderingOptions = renderingOptions
        }
    }
}
