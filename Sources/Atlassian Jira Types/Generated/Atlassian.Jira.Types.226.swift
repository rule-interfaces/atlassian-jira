public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectWithDataPolicy: Hashable, Sendable, JSON.Coded {
        @Named("dataPolicy")
        public var dataPolicy: Atlassian.Jira.ProjectDataPolicy?
        public var id: Int64?

        public init(dataPolicy: Atlassian.Jira.ProjectDataPolicy? = nil, id: Int64? = nil) {
            self.dataPolicy = dataPolicy
            self.id = id
        }
    }
}
