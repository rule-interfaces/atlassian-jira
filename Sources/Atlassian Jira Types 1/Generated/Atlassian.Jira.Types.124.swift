import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookDetails: Hashable, Sendable, JSON.Coded {
        public var events: [Atlassian.Jira.WebhookDetails.Events]
        @Named("jqlFilter")
        public var jqlFilter: String
        @Named("fieldIdsFilter")
        public var fieldIdsFilter: [String]?
        @Named("issuePropertyKeysFilter")
        public var issuePropertyKeysFilter: [String]?

        public init(events: [Atlassian.Jira.WebhookDetails.Events], jqlFilter: String, fieldIdsFilter: [String]? = nil, issuePropertyKeysFilter: [String]? = nil) {
            self.events = events
            self.jqlFilter = jqlFilter
            self.fieldIdsFilter = fieldIdsFilter
            self.issuePropertyKeysFilter = issuePropertyKeysFilter
        }
    }
}

extension Atlassian.Jira.WebhookDetails.Events {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "jira:issue_created": .jiraIssueCreated
            case "jira:issue_updated": .jiraIssueUpdated
            case "jira:issue_deleted": .jiraIssueDeleted
            case "comment_created": .commentCreated
            case "comment_updated": .commentUpdated
            case "comment_deleted": .commentDeleted
            case "issue_property_set": .issuePropertySet
            case "issue_property_deleted": .issuePropertyDeleted
            case "sprint_created": .sprintCreated
            case "sprint_updated": .sprintUpdated
            case "sprint_closed": .sprintClosed
            case "sprint_deleted": .sprintDeleted
            case "sprint_started": .sprintStarted
            case "jira:version_released": .jiraVersionReleased
            case "jira:version_unreleased": .jiraVersionUnreleased
            case "jira:version_created": .jiraVersionCreated
            case "jira:version_moved": .jiraVersionMoved
            case "jira:version_updated": .jiraVersionUpdated
            case "jira:version_merged": .jiraVersionMerged
            case "jira:version_deleted": .jiraVersionDeleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .jiraIssueCreated: "jira:issue_created"
        case .jiraIssueUpdated: "jira:issue_updated"
        case .jiraIssueDeleted: "jira:issue_deleted"
        case .commentCreated: "comment_created"
        case .commentUpdated: "comment_updated"
        case .commentDeleted: "comment_deleted"
        case .issuePropertySet: "issue_property_set"
        case .issuePropertyDeleted: "issue_property_deleted"
        case .sprintCreated: "sprint_created"
        case .sprintUpdated: "sprint_updated"
        case .sprintClosed: "sprint_closed"
        case .sprintDeleted: "sprint_deleted"
        case .sprintStarted: "sprint_started"
        case .jiraVersionReleased: "jira:version_released"
        case .jiraVersionUnreleased: "jira:version_unreleased"
        case .jiraVersionCreated: "jira:version_created"
        case .jiraVersionMoved: "jira:version_moved"
        case .jiraVersionUpdated: "jira:version_updated"
        case .jiraVersionMerged: "jira:version_merged"
        case .jiraVersionDeleted: "jira:version_deleted"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.WebhookDetails {
    public enum Events: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jiraIssueCreated
        case jiraIssueUpdated
        case jiraIssueDeleted
        case commentCreated
        case commentUpdated
        case commentDeleted
        case issuePropertySet
        case issuePropertyDeleted
        case sprintCreated
        case sprintUpdated
        case sprintClosed
        case sprintDeleted
        case sprintStarted
        case jiraVersionReleased
        case jiraVersionUnreleased
        case jiraVersionCreated
        case jiraVersionMoved
        case jiraVersionUpdated
        case jiraVersionMerged
        case jiraVersionDeleted
        case other(String)
    }
}
