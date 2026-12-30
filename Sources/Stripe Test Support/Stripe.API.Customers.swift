import Interface
import Interface_Test_Support
public import Stripe

extension Stripe.API.Customers {
    public static func holding(_ customers: [Stripe.Customer] = [], methods: [Stripe.PaymentMethod] = []) -> Self {
        var held = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        held = Self(answering: Interface::Interface.Replaced(held, Get.self) { input throws(Stripe.Failure) in .customer(try customers.held(input.customer, "customer")) })
        held = Self(
            answering: Interface::Interface.Replaced(held, Create.self) { input throws(Stripe.Failure) in
                let create = input.request
                var customer = Stripe.Customer.invented("cus_test_" + (input.headers.idempotencyKey ?? "1"), balance: create.balance ?? 0)
                customer.email = create.email
                customer.description = create.description
                if case .set(let metadata)? = create.metadata { customer.metadata = metadata }
                var settings = Stripe.InvoiceSettingCustomerSetting()
                settings.defaultPaymentMethod = (create.invoiceSettings?.defaultPaymentMethod ?? create.paymentMethod).map { .id($0) }
                customer.invoiceSettings = settings
                return customer
            }
        )
        held = Self(
            answering: Interface::Interface.Replaced(held, Update.self) { input throws(Stripe.Failure) in
                var customer = try customers.held(input.customer, "customer")
                let update = input.request
                if let balance = update.balance { customer.balance = balance }
                if case .set(let metadata)? = update.metadata { customer.metadata = (customer.metadata ?? [:]).merging(metadata) { $1 } }
                if let method = update.invoiceSettings?.defaultPaymentMethod {
                    var settings = customer.invoiceSettings ?? .init()
                    settings.defaultPaymentMethod = .id(method)
                    customer.invoiceSettings = settings
                }
                return customer
            }
        )
        held.paymentMethods = PaymentMethods(
            answering: Interface::Interface.Replaced(held.paymentMethods, PaymentMethods.List.self) { input throws(Stripe.Failure) in
                let query = input.query
                let own = methods.filter { $0.customer?.id == input.customer && (query.type == nil || $0.type.description == query.type?.description) }
                let page = own.page(after: query.startingAfter, limit: query.limit)
                return .init(data: page.data, hasMore: page.hasMore, url: "/v1/customers/\(input.customer)/payment_methods")
            }
        )
        return held
    }
}
