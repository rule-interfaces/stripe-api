public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceCollectConfig: Hashable, Sendable, JSON.Coded {
        public var enableCustomerCancellation: Bool?
        public var skipTipping: Bool?
        public var tipping: Stripe.TerminalReaderReaderResourceTippingConfig?

        public init(enableCustomerCancellation: Bool? = nil, skipTipping: Bool? = nil, tipping: Stripe.TerminalReaderReaderResourceTippingConfig? = nil) {
            self.enableCustomerCancellation = enableCustomerCancellation
            self.skipTipping = skipTipping
            self.tipping = tipping
        }
    }
}
