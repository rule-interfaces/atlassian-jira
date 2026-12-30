public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MinimalFieldSchemeToFieldsResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Atlassian.Jira.MinimalFieldSchemeToFieldsPartialFailure]

        public init(results: [Atlassian.Jira.MinimalFieldSchemeToFieldsPartialFailure]) {
            self.results = results
        }
    }
}
