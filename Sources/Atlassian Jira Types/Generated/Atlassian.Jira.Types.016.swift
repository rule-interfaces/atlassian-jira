public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFieldSchemeParametersResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Atlassian.Jira.UpdateFieldSchemeParametersPartialFailure]

        public init(results: [Atlassian.Jira.UpdateFieldSchemeParametersPartialFailure]) {
            self.results = results
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveFieldParametersResult: Hashable, Sendable, JSON.Coded {
        public var results: [Atlassian.Jira.SuccessOrErrorResults]?

        public init(results: [Atlassian.Jira.SuccessOrErrorResults]? = nil) {
            self.results = results
        }
    }
}
