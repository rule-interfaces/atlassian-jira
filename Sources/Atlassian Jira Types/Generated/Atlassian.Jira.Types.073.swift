public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueUpdateMetadata: Hashable, Sendable, JSON.Coded {
        public var fields: [String: Atlassian.Jira.FieldMetadata]?

        public init(fields: [String: Atlassian.Jira.FieldMetadata]? = nil) {
            self.fields = fields
        }
    }
}
