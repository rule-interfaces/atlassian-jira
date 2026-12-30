import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdOrKey: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var key: String?

        public init(id: Int64? = nil, key: String? = nil) {
            self.id = id
            self.key = key
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldProjectAssociation: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String?

        public init(projectId: String? = nil) {
            self.projectId = projectId
        }
    }
}
