import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeInfo: Hashable, Sendable, JSON.Coded {
        @Named("avatarId")
        public var avatarId: Int64?
        public var id: Int64?
        public var name: String?

        public init(avatarId: Int64? = nil, id: Int64? = nil, name: String? = nil) {
            self.avatarId = avatarId
            self.id = id
            self.name = name
        }
    }
}
