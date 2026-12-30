public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueUpdateDetails: Hashable, Sendable, JSON.Coded {
        public var fields: JSON?
        @Named("historyMetadata")
        public var historyMetadata: Atlassian.Jira.HistoryMetadata?
        public var properties: [Atlassian.Jira.EntityProperty]?
        public var transition: Atlassian.Jira.IssueTransition?
        public var update: [String: [Atlassian.Jira.FieldUpdateOperation]]?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            fields: JSON? = nil,
            historyMetadata: Atlassian.Jira.HistoryMetadata? = nil,
            properties: [Atlassian.Jira.EntityProperty]? = nil,
            transition: Atlassian.Jira.IssueTransition? = nil,
            update: [String: [Atlassian.Jira.FieldUpdateOperation]]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.fields = fields
            self.historyMetadata = historyMetadata
            self.properties = properties
            self.transition = transition
            self.update = update
            self.additional = additional
        }
    }
}
