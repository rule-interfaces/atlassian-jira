import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentItem: Hashable, Sendable, JSON.Coded {
        @Named("entityId")
        public var entityId: String
        @Named("entityType")
        public var entityType: Atlassian.Jira.ContentItem.EntityType
        public var id: String

        public init(entityId: String, entityType: Atlassian.Jira.ContentItem.EntityType, id: String) {
            self.entityId = entityId
            self.entityType = entityType
            self.id = id
        }
    }
}

extension Atlassian.Jira.ContentItem.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "issuefieldvalue": .issuefieldvalue
            case "issue-comment": .issueComment
            case "issue-worklog": .issueWorklog
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .issuefieldvalue: "issuefieldvalue"
        case .issueComment: "issue-comment"
        case .issueWorklog: "issue-worklog"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.ContentItem {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case issuefieldvalue
        case issueComment
        case issueWorklog
        case other(String)
    }
}
