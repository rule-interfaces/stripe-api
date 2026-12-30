public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerSessionResourceComponents: Hashable, Sendable, JSON.Coded {
        public var activeEntitlements: Stripe.CustomerSessionResourceComponentsResourceActiveEntitlements
        public var buyButton: Stripe.CustomerSessionResourceComponentsResourceBuyButton
        public var customerPortal: Stripe.CustomerSessionResourceComponentsResourceCustomerPortal
        public var customerSheet: Stripe.CustomerSessionResourceComponentsResourceCustomerSheet
        public var mobilePaymentElement: Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElement
        public var paymentElement: Stripe.CustomerSessionResourceComponentsResourcePaymentElement
        public var pricingTable: Stripe.CustomerSessionResourceComponentsResourcePricingTable

        public init(
            activeEntitlements: Stripe.CustomerSessionResourceComponentsResourceActiveEntitlements,
            buyButton: Stripe.CustomerSessionResourceComponentsResourceBuyButton,
            customerPortal: Stripe.CustomerSessionResourceComponentsResourceCustomerPortal,
            customerSheet: Stripe.CustomerSessionResourceComponentsResourceCustomerSheet,
            mobilePaymentElement: Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElement,
            paymentElement: Stripe.CustomerSessionResourceComponentsResourcePaymentElement,
            pricingTable: Stripe.CustomerSessionResourceComponentsResourcePricingTable
        ) {
            self.activeEntitlements = activeEntitlements
            self.buyButton = buyButton
            self.customerPortal = customerPortal
            self.customerSheet = customerSheet
            self.mobilePaymentElement = mobilePaymentElement
            self.paymentElement = paymentElement
            self.pricingTable = pricingTable
        }
    }
}
