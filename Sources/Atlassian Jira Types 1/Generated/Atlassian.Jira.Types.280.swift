public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhook: Hashable, Sendable, JSON.Coded {
        public var events: [Atlassian.Jira.Webhook.Events]
        public var id: Int64
        @Named("jqlFilter")
        public var jqlFilter: String
        public var url: String
        @Named("expirationDate")
        public var expirationDate: Atlassian.Jira.Webhook.ExpirationDate?
        @Named("fieldIdsFilter")
        public var fieldIdsFilter: [String]?
        @Named("issuePropertyKeysFilter")
        public var issuePropertyKeysFilter: [String]?

        public init(
            events: [Atlassian.Jira.Webhook.Events],
            id: Int64,
            jqlFilter: String,
            url: String,
            expirationDate: Atlassian.Jira.Webhook.ExpirationDate? = nil,
            fieldIdsFilter: [String]? = nil,
            issuePropertyKeysFilter: [String]? = nil
        ) {
            self.events = events
            self.id = id
            self.jqlFilter = jqlFilter
            self.url = url
            self.expirationDate = expirationDate
            self.fieldIdsFilter = fieldIdsFilter
            self.issuePropertyKeysFilter = issuePropertyKeysFilter
        }
    }
}

extension Atlassian.Jira.Webhook.Events {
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

extension Atlassian.Jira.Webhook.ExpirationDate {
    public static var coder: Atlassian.Jira.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Atlassian.Jira.Webhook {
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

extension Atlassian.Jira.Webhook {
    public enum ExpirationDate: Hashable, Sendable, JSON.Coded {
        indirect case text(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case integer(Int64)
        case other(JSON)
    }
}
