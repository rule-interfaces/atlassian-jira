import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerForRegisteredWebhooks: Hashable, Sendable, JSON.Coded {
        @Named("webhookRegistrationResult")
        public var webhookRegistrationResult: [Atlassian.Jira.RegisteredWebhook]?

        public init(webhookRegistrationResult: [Atlassian.Jira.RegisteredWebhook]? = nil) {
            self.webhookRegistrationResult = webhookRegistrationResult
        }
    }
}
