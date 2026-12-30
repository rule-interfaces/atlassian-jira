import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FailedWebhook: Hashable, Sendable, JSON.Coded {
        @Named("failureTime")
        public var failureTime: Int64
        public var id: String
        public var url: String
        public var body: String?

        public init(failureTime: Int64, id: String, url: String, body: String? = nil) {
            self.failureTime = failureTime
            self.id = id
            self.url = url
            self.body = body
        }
    }
}
