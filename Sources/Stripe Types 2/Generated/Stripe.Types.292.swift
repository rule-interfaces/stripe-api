public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSecureStandaloneResourceBrowserDetails: Hashable, Sendable, JSON.Coded {
        public var acceptHeader: String
        public var ipAddress: String
        public var javascriptEnabled: Bool
        public var language: String
        public var userAgent: String
        public var colorDepth: Int64?
        public var javaEnabled: Bool?
        public var screenHeight: Int64?
        public var screenWidth: Int64?
        public var timezoneOffset: Int64?

        public init(
            acceptHeader: String,
            ipAddress: String,
            javascriptEnabled: Bool,
            language: String,
            userAgent: String,
            colorDepth: Int64? = nil,
            javaEnabled: Bool? = nil,
            screenHeight: Int64? = nil,
            screenWidth: Int64? = nil,
            timezoneOffset: Int64? = nil
        ) {
            self.acceptHeader = acceptHeader
            self.ipAddress = ipAddress
            self.javascriptEnabled = javascriptEnabled
            self.language = language
            self.userAgent = userAgent
            self.colorDepth = colorDepth
            self.javaEnabled = javaEnabled
            self.screenHeight = screenHeight
            self.screenWidth = screenWidth
            self.timezoneOffset = timezoneOffset
        }
    }
}
