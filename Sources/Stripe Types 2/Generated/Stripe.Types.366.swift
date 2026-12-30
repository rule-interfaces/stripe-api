public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceConfirmConfig: Hashable, Sendable, JSON.Coded {
        public var returnUrl: String?

        public init(returnUrl: String? = nil) {
            self.returnUrl = returnUrl
        }
    }
}
