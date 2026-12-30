public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts1.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Core: Core.Interface, Sendable {
        public protocol Interface {
            var accountLinks: StripeContracts1.V2.Core.AccountLinks { get }
            var accountTokens: StripeContracts1.V2.Core.AccountTokens { get }
            var accounts: StripeContracts1.V2.Core.Accounts { get }
            var claimableSandboxes: StripeContracts1.V2.Core.ClaimableSandboxes { get }
            var eventDestinations: StripeContracts1.V2.Core.EventDestinations { get }
            var events: StripeContracts1.V2.Core.Events { get }
            var vault: StripeContracts1.V2.Core.Vault { get }
        }
    }
}

extension StripeContracts1.V2.Core: HTTP.Interface {}
