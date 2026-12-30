public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceProcessSetupIntentAction: Hashable, Sendable, JSON.Coded {
        public var setupIntent: Stripe.Expandable<Stripe.SetupIntent>
        public var generatedCard: String?
        public var processConfig: Stripe.TerminalReaderReaderResourceProcessSetupConfig?

        public init(setupIntent: Stripe.Expandable<Stripe.SetupIntent>, generatedCard: String? = nil, processConfig: Stripe.TerminalReaderReaderResourceProcessSetupConfig? = nil) {
            self.setupIntent = setupIntent
            self.generatedCard = generatedCard
            self.processConfig = processConfig
        }
    }
}
