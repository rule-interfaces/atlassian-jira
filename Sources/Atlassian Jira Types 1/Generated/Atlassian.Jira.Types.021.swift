import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldSchemeToFieldsResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Atlassian.Jira.FieldSchemeToFieldsPartialFailure]

        public init(results: [Atlassian.Jira.FieldSchemeToFieldsPartialFailure]) {
            self.results = results
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldSchemeToProjectsRequest: Hashable, Sendable, JSON.Coded {
        @Named("projectIds")
        public var projectIds: [Int64]

        public init(projectIds: [Int64]) {
            self.projectIds = projectIds
        }
    }
}
