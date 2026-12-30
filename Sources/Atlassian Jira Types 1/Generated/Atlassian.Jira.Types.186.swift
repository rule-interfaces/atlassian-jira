import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldContextDefaultValueURL: Hashable, Sendable, JSON.Coded {
        @Named("contextId")
        public var contextId: String
        public var type: String
        public var url: String

        public init(contextId: String, type: String, url: String) {
            self.contextId = contextId
            self.type = type
            self.url = url
        }
    }
}
