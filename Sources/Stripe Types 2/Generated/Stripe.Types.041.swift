public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTypeWechat: Hashable, Sendable, JSON.Coded {
        public var prepayId: String?
        public var qrCodeUrl: String?
        public var statementDescriptor: String?

        public init(prepayId: String? = nil, qrCodeUrl: String? = nil, statementDescriptor: String? = nil) {
            self.prepayId = prepayId
            self.qrCodeUrl = qrCodeUrl
            self.statementDescriptor = statementDescriptor
        }
    }
}
