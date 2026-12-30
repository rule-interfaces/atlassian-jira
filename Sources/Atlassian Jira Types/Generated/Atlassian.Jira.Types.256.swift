public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParsedJqlQuery: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var errors: [String]?
        public var structure: Atlassian.Jira.JqlQuery?
        public var warnings: [String]?

        public init(query: String, errors: [String]? = nil, structure: Atlassian.Jira.JqlQuery? = nil, warnings: [String]? = nil) {
            self.query = query
            self.errors = errors
            self.structure = structure
            self.warnings = warnings
        }
    }
}
