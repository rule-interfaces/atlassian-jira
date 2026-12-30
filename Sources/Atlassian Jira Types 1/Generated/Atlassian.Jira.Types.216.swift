import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FoundGroup: Hashable, Sendable, JSON.Coded {
        @Named("avatarUrl")
        public var avatarUrl: String?
        @Named("groupId")
        public var groupId: String?
        public var html: String?
        public var labels: [Atlassian.Jira.GroupLabel]?
        @Named("managedBy")
        public var managedBy: Atlassian.Jira.FoundGroup.ManagedBy?
        public var name: String?
        @Named("usageType")
        public var usageType: Atlassian.Jira.FoundGroup.UsageType?

        public init(
            avatarUrl: String? = nil,
            groupId: String? = nil,
            html: String? = nil,
            labels: [Atlassian.Jira.GroupLabel]? = nil,
            managedBy: Atlassian.Jira.FoundGroup.ManagedBy? = nil,
            name: String? = nil,
            usageType: Atlassian.Jira.FoundGroup.UsageType? = nil
        ) {
            self.avatarUrl = avatarUrl
            self.groupId = groupId
            self.html = html
            self.labels = labels
            self.managedBy = managedBy
            self.name = name
            self.usageType = usageType
        }
    }
}

extension Atlassian.Jira.FoundGroup.ManagedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXTERNAL": .external
            case "ADMINS": .admins
            case "TEAM_MEMBERS": .teamMembers
            case "OPEN": .open
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .external: "EXTERNAL"
        case .admins: "ADMINS"
        case .teamMembers: "TEAM_MEMBERS"
        case .open: "OPEN"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.FoundGroup.UsageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "USERBASE_GROUP": .userbaseGroup
            case "TEAM_COLLABORATION": .teamCollaboration
            case "ADMIN_OVERSIGHT": .adminOversight
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .userbaseGroup: "USERBASE_GROUP"
        case .teamCollaboration: "TEAM_COLLABORATION"
        case .adminOversight: "ADMIN_OVERSIGHT"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.FoundGroup {
    public enum ManagedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case admins
        case teamMembers
        case open
        case other(String)
    }
}

extension Atlassian.Jira.FoundGroup {
    public enum UsageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case userbaseGroup
        case teamCollaboration
        case adminOversight
        case other(String)
    }
}
