public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharePermission: Hashable, Sendable, JSON.Coded {
        public var type: Atlassian.Jira.SharePermission.TypeValue
        public var group: Atlassian.Jira.GroupName?
        public var id: Int64?
        public var project: Atlassian.Jira.Project?
        public var role: Atlassian.Jira.ProjectRole?
        public var user: Atlassian.Jira.UserBean?

        @inline(never)
        public init(
            type: Atlassian.Jira.SharePermission.TypeValue,
            group: Atlassian.Jira.GroupName? = nil,
            id: Int64? = nil,
            project: Atlassian.Jira.Project? = nil,
            role: Atlassian.Jira.ProjectRole? = nil,
            user: Atlassian.Jira.UserBean? = nil
        ) {
            self.type = type
            self.group = group
            self.id = id
            self.project = project
            self.role = role
            self.user = user
        }
    }
}

extension Atlassian.Jira.SharePermission.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "group": .group
            case "project": .project
            case "projectRole": .projectRole
            case "global": .global
            case "loggedin": .loggedin
            case "authenticated": .authenticated
            case "project-unknown": .projectUnknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .group: "group"
        case .project: "project"
        case .projectRole: "projectRole"
        case .global: "global"
        case .loggedin: "loggedin"
        case .authenticated: "authenticated"
        case .projectUnknown: "project-unknown"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.SharePermission {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case group
        case project
        case projectRole
        case global
        case loggedin
        case authenticated
        case projectUnknown
        case other(String)
    }
}
