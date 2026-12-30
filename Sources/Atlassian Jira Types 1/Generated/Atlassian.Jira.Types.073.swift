public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeScreenSchemeId: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoCompleteSuggestions: Hashable, Sendable, JSON.Coded {
        public var results: [Atlassian.Jira.AutoCompleteSuggestion]?

        public init(results: [Atlassian.Jira.AutoCompleteSuggestion]? = nil) {
            self.results = results
        }
    }
}
