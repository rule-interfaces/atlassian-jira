import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuickFilterPayload: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("jqlQuery")
        public var jqlQuery: String?
        public var name: String?

        public init(description: String? = nil, jqlQuery: String? = nil, name: String? = nil) {
            self.description = description
            self.jqlQuery = jqlQuery
            self.name = name
        }
    }
}
