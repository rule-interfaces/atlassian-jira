public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowMetadataAndIssueTypeRestModel: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeIds")
        public var issueTypeIds: [String]
        public var workflow: Atlassian.Jira.WorkflowMetadataRestModel

        public init(issueTypeIds: [String], workflow: Atlassian.Jira.WorkflowMetadataRestModel) {
            self.issueTypeIds = issueTypeIds
            self.workflow = workflow
        }
    }
}
