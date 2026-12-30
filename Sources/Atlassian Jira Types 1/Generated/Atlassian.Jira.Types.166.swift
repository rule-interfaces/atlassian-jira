import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetProjectsWithFieldSchemesResponse: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: Int64?
        @Named("schemeId")
        public var schemeId: Int64?

        public init(projectId: Int64? = nil, schemeId: Int64? = nil) {
            self.projectId = projectId
            self.schemeId = schemeId
        }
    }
}
