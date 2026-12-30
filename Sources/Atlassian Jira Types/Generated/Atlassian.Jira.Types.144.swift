public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectIssueTypeHierarchy: Hashable, Sendable, JSON.Coded {
        public var hierarchy: [Atlassian.Jira.ProjectIssueTypesHierarchyLevel]?
        @Named("projectId")
        public var projectId: Int64?

        public init(hierarchy: [Atlassian.Jira.ProjectIssueTypesHierarchyLevel]? = nil, projectId: Int64? = nil) {
            self.hierarchy = hierarchy
            self.projectId = projectId
        }
    }
}
