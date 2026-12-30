import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegisteredWebhook: Hashable, Sendable, JSON.Coded {
        @Named("createdWebhookId")
        public var createdWebhookId: Int64?
        public var errors: [String]?

        public init(createdWebhookId: Int64? = nil, errors: [String]? = nil) {
            self.createdWebhookId = createdWebhookId
            self.errors = errors
        }
    }
}
