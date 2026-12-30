public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowSchemeReadResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var scope: Atlassian.Jira.WorkflowScope
        public var version: Atlassian.Jira.DocumentVersion
        @Named("workflowsForIssueTypes")
        public var workflowsForIssueTypes: [Atlassian.Jira.WorkflowMetadataAndIssueTypeRestModel]
        @Named("defaultWorkflow")
        public var defaultWorkflow: Atlassian.Jira.WorkflowMetadataRestModel?
        public var description: String?
        @Named("taskId")
        public var taskId: String?

        public init(
            id: String,
            name: String,
            scope: Atlassian.Jira.WorkflowScope,
            version: Atlassian.Jira.DocumentVersion,
            workflowsForIssueTypes: [Atlassian.Jira.WorkflowMetadataAndIssueTypeRestModel],
            defaultWorkflow: Atlassian.Jira.WorkflowMetadataRestModel? = nil,
            description: String? = nil,
            taskId: String? = nil
        ) {
            self.id = id
            self.name = name
            self.scope = scope
            self.version = version
            self.workflowsForIssueTypes = workflowsForIssueTypes
            self.defaultWorkflow = defaultWorkflow
            self.description = description
            self.taskId = taskId
        }
    }
}
