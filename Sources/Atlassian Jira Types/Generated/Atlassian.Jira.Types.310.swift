public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventNotification: Hashable, Sendable, JSON.Coded {
        @Named("emailAddress")
        public var emailAddress: String?
        public var expand: String?
        public var field: Atlassian.Jira.FieldDetails?
        public var group: Atlassian.Jira.GroupName?
        public var id: Int64?
        @Named("notificationType")
        public var notificationType: Atlassian.Jira.EventNotification.NotificationType?
        public var parameter: String?
        @Named("projectRole")
        public var projectRole: Atlassian.Jira.ProjectRole?
        public var recipient: String?
        public var user: Atlassian.Jira.UserDetails?

        @inline(never)
        public init(
            emailAddress: String? = nil,
            expand: String? = nil,
            field: Atlassian.Jira.FieldDetails? = nil,
            group: Atlassian.Jira.GroupName? = nil,
            id: Int64? = nil,
            notificationType: Atlassian.Jira.EventNotification.NotificationType? = nil,
            parameter: String? = nil,
            projectRole: Atlassian.Jira.ProjectRole? = nil,
            recipient: String? = nil,
            user: Atlassian.Jira.UserDetails? = nil
        ) {
            self.emailAddress = emailAddress
            self.expand = expand
            self.field = field
            self.group = group
            self.id = id
            self.notificationType = notificationType
            self.parameter = parameter
            self.projectRole = projectRole
            self.recipient = recipient
            self.user = user
        }
    }
}

extension Atlassian.Jira.EventNotification.NotificationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CurrentAssignee": .currentAssignee
            case "Reporter": .reporter
            case "CurrentUser": .currentUser
            case "ProjectLead": .projectLead
            case "ComponentLead": .componentLead
            case "User": .user
            case "Group": .group
            case "ProjectRole": .projectRole
            case "EmailAddress": .emailAddress
            case "AllWatchers": .allWatchers
            case "UserCustomField": .userCustomField
            case "GroupCustomField": .groupCustomField
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .currentAssignee: "CurrentAssignee"
        case .reporter: "Reporter"
        case .currentUser: "CurrentUser"
        case .projectLead: "ProjectLead"
        case .componentLead: "ComponentLead"
        case .user: "User"
        case .group: "Group"
        case .projectRole: "ProjectRole"
        case .emailAddress: "EmailAddress"
        case .allWatchers: "AllWatchers"
        case .userCustomField: "UserCustomField"
        case .groupCustomField: "GroupCustomField"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.EventNotification {
    public enum NotificationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case currentAssignee
        case reporter
        case currentUser
        case projectLead
        case componentLead
        case user
        case group
        case projectRole
        case emailAddress
        case allWatchers
        case userCustomField
        case groupCustomField
        case other(String)
    }
}
