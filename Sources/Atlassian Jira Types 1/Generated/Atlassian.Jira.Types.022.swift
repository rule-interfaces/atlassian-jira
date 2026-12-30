public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldSchemeToProjectsResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Atlassian.Jira.FieldSchemeToProjectsPartialFailure]

        public init(results: [Atlassian.Jira.FieldSchemeToProjectsPartialFailure]) {
            self.results = results
        }
    }
}
