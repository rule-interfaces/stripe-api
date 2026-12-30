public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalFeatures: Hashable, Sendable, JSON.Coded {
        public var customerUpdate: Stripe.PortalCustomerUpdate
        public var invoiceHistory: Stripe.PortalInvoiceList
        public var paymentMethodUpdate: Stripe.PortalPaymentMethodUpdate
        public var subscriptionCancel: Stripe.PortalSubscriptionCancel
        public var subscriptionUpdate: Stripe.PortalSubscriptionUpdate
        public var browserBinding: Stripe.PortalBrowserBinding?
        public var subscriptionPause: Stripe.PortalSubscriptionPause?

        public init(
            customerUpdate: Stripe.PortalCustomerUpdate,
            invoiceHistory: Stripe.PortalInvoiceList,
            paymentMethodUpdate: Stripe.PortalPaymentMethodUpdate,
            subscriptionCancel: Stripe.PortalSubscriptionCancel,
            subscriptionUpdate: Stripe.PortalSubscriptionUpdate,
            browserBinding: Stripe.PortalBrowserBinding? = nil,
            subscriptionPause: Stripe.PortalSubscriptionPause? = nil
        ) {
            self.customerUpdate = customerUpdate
            self.invoiceHistory = invoiceHistory
            self.paymentMethodUpdate = paymentMethodUpdate
            self.subscriptionCancel = subscriptionCancel
            self.subscriptionUpdate = subscriptionUpdate
            self.browserBinding = browserBinding
            self.subscriptionPause = subscriptionPause
        }
    }
}
