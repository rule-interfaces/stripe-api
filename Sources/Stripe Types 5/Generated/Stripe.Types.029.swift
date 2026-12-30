public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalLocation: Hashable, Sendable, JSON.Coded {
        public var address: Stripe.AddressApiResourceTerminal
        public var displayName: String
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.TerminalLocation.Object
        public var addressKana: Stripe.LegalEntityJapanAddress?
        public var addressKanji: Stripe.LegalEntityJapanAddress?
        public var configurationOverrides: String?
        public var deviceDeployGroupDetails: JSON?
        public var deviceDeployGroups: [String]?
        public var displayNameKana: String?
        public var displayNameKanji: String?
        public var phone: String?

        public init(
            address: Stripe.AddressApiResourceTerminal,
            displayName: String,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            addressKana: Stripe.LegalEntityJapanAddress? = nil,
            addressKanji: Stripe.LegalEntityJapanAddress? = nil,
            configurationOverrides: String? = nil,
            deviceDeployGroupDetails: JSON? = nil,
            deviceDeployGroups: [String]? = nil,
            displayNameKana: String? = nil,
            displayNameKanji: String? = nil,
            phone: String? = nil
        ) {
            self.address = address
            self.displayName = displayName
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.addressKana = addressKana
            self.addressKanji = addressKanji
            self.configurationOverrides = configurationOverrides
            self.deviceDeployGroupDetails = deviceDeployGroupDetails
            self.deviceDeployGroups = deviceDeployGroups
            self.displayNameKana = displayNameKana
            self.displayNameKanji = displayNameKanji
            self.phone = phone
            self.object = .terminalLocation
        }

        private init(
            address: Stripe.AddressApiResourceTerminal,
            displayName: String,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.TerminalLocation.Object,
            addressKana: Stripe.LegalEntityJapanAddress?,
            addressKanji: Stripe.LegalEntityJapanAddress?,
            configurationOverrides: String?,
            deviceDeployGroupDetails: JSON?,
            deviceDeployGroups: [String]?,
            displayNameKana: String?,
            displayNameKanji: String?,
            phone: String?
        ) {
            self.address = address
            self.displayName = displayName
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.addressKana = addressKana
            self.addressKanji = addressKanji
            self.configurationOverrides = configurationOverrides
            self.deviceDeployGroupDetails = deviceDeployGroupDetails
            self.deviceDeployGroups = deviceDeployGroups
            self.displayNameKana = displayNameKana
            self.displayNameKanji = displayNameKanji
            self.phone = phone
        }
    }
}

extension Stripe.TerminalLocation.Object {
    public var description: String { rawValue }
}

extension Stripe.TerminalLocation {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case terminalLocation = "terminal.location"
    }
}
