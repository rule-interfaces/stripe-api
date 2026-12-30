public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceProcessConfig: Hashable, Sendable, JSON.Coded {
        public var enableCustomerCancellation: Bool?
        public var returnUrl: String?
        public var skipTipping: Bool?
        public var tipping: Stripe.TerminalReaderReaderResourceTippingConfig?

        public init(enableCustomerCancellation: Bool? = nil, returnUrl: String? = nil, skipTipping: Bool? = nil, tipping: Stripe.TerminalReaderReaderResourceTippingConfig? = nil) {
            self.enableCustomerCancellation = enableCustomerCancellation
            self.returnUrl = returnUrl
            self.skipTipping = skipTipping
            self.tipping = tipping
        }
    }
}
