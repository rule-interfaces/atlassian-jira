public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RolesCapabilityPayload: Hashable, Sendable, JSON.Coded {
        @Named("roleToProjectActors")
        public var roleToProjectActors: [String: [String]]?
        public var roles: [Atlassian.Jira.RolePayload]?

        public init(roleToProjectActors: [String: [String]]? = nil, roles: [Atlassian.Jira.RolePayload]? = nil) {
            self.roleToProjectActors = roleToProjectActors
            self.roles = roles
        }
    }
}
