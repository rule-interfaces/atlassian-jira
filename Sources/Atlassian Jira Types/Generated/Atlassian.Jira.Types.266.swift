public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleActor: Hashable, Sendable, JSON.Coded {
        @Named("actorGroup")
        public var actorGroup: Atlassian.Jira.ProjectRoleGroup?
        @Named("actorUser")
        public var actorUser: Atlassian.Jira.ProjectRoleUser?
        @Named("avatarUrl")
        public var avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("displayName")
        public var displayName: String?
        public var id: Int64?
        public var name: String?
        public var type: Atlassian.Jira.RoleActor.TypeValue?

        public init(
            actorGroup: Atlassian.Jira.ProjectRoleGroup? = nil,
            actorUser: Atlassian.Jira.ProjectRoleUser? = nil,
            avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            displayName: String? = nil,
            id: Int64? = nil,
            name: String? = nil,
            type: Atlassian.Jira.RoleActor.TypeValue? = nil
        ) {
            self.actorGroup = actorGroup
            self.actorUser = actorUser
            self.avatarUrl = avatarUrl
            self.displayName = displayName
            self.id = id
            self.name = name
            self.type = type
        }
    }
}

extension Atlassian.Jira.RoleActor.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "atlassian-group-role-actor": .atlassianGroupRoleActor
            case "atlassian-user-role-actor": .atlassianUserRoleActor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .atlassianGroupRoleActor: "atlassian-group-role-actor"
        case .atlassianUserRoleActor: "atlassian-user-role-actor"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.RoleActor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case atlassianGroupRoleActor
        case atlassianUserRoleActor
        case other(String)
    }
}
