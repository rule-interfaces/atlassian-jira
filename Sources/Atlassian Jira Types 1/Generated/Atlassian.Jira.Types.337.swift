public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentSessionRepositoryChoice: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var provider: String?
        public var url: String?

        public init(id: String? = nil, name: String? = nil, provider: String? = nil, url: String? = nil) {
            self.id = id
            self.name = name
            self.provider = provider
            self.url = url
        }
    }
}
