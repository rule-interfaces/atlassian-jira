import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldAssociationSchemeMatchedFilters: Hashable, Sendable, JSON.Coded {
        @Named("projectIds")
        public var projectIds: [Int64]?
        public var query: String?

        public init(projectIds: [Int64]? = nil, query: String? = nil) {
            self.projectIds = projectIds
            self.query = query
        }
    }
}
