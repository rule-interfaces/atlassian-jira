public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueFieldOption: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var value: String
        public var config: Atlassian.Jira.IssueFieldOptionConfiguration?
        public var properties: JSON?

        public init(id: Int64, value: String, config: Atlassian.Jira.IssueFieldOptionConfiguration? = nil, properties: JSON? = nil) {
            self.id = id
            self.value = value
            self.config = config
            self.properties = properties
        }
    }
}
