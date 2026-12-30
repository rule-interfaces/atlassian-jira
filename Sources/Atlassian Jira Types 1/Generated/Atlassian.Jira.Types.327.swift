import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFilter: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var groups: [String]?
        @Named("roleIds")
        public var roleIds: [Int64]?

        public init(enabled: Bool, groups: [String]? = nil, roleIds: [Int64]? = nil) {
            self.enabled = enabled
            self.groups = groups
            self.roleIds = roleIds
        }
    }
}
