import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceDataPolicy: Hashable, Sendable, JSON.Coded {
        @Named("anyContentBlocked")
        public var anyContentBlocked: Bool?

        public init(anyContentBlocked: Bool? = nil) {
            self.anyContentBlocked = anyContentBlocked
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueEvent: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: String?

        public init(id: Int64? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}
