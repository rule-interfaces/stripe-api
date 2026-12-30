public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts1.V2.Core {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vault: Vault.Interface, Sendable {
        public protocol Interface {
            var gbBankAccounts: StripeContracts1.V2.Core.Vault.GbBankAccounts { get }
            var usBankAccounts: StripeContracts1.V2.Core.Vault.UsBankAccounts { get }
        }
    }
}

extension StripeContracts1.V2.Core.Vault: HTTP.Interface {}
