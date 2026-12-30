import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectRoleGroup: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        @Named("groupId")
        public var groupId: String?
        public var name: String?

        public init(displayName: String? = nil, groupId: String? = nil, name: String? = nil) {
            self.displayName = displayName
            self.groupId = groupId
            self.name = name
        }
    }
}
