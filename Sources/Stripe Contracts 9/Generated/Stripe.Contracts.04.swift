public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts9.TestHelpers.Issuing.Authorizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FraudChallenges: FraudChallenges.Interface, Sendable {
        public protocol Interface {
            var respond: StripeContracts9.TestHelpers.Issuing.Authorizations.FraudChallenges.Respond { get }
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Authorizations.FraudChallenges: HTTP.Interface {}
