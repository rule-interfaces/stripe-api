public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppServiceResourceInstallContentSecurityPolicy: Hashable, Sendable, JSON.Coded {
        public var connectSrc: [String]
        public var imageSrc: [String]

        public init(connectSrc: [String], imageSrc: [String]) {
            self.connectSrc = connectSrc
            self.imageSrc = imageSrc
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fee: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var type: String
        public var application: String?
        public var description: String?

        public init(amount: Int64, currency: Coder::Coder.Text<ISO.`4217`.Code>, type: String, application: String? = nil, description: String? = nil) {
            self.amount = amount
            self.currency = currency
            self.type = type
            self.application = application
            self.description = description
        }
    }
}
