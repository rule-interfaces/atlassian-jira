public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Workflow: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: Atlassian.Jira.PublishedWorkflowId
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("hasDraftWorkflow")
        public var hasDraftWorkflow: Bool?
        @Named("isDefault")
        public var isDefault: Bool?
        public var operations: Atlassian.Jira.WorkflowOperations?
        public var projects: [Atlassian.Jira.ProjectDetails]?
        public var schemes: [Atlassian.Jira.WorkflowSchemeIdName]?
        public var statuses: [Atlassian.Jira.WorkflowStatus]?
        public var transitions: [Atlassian.Jira.Transition]?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            description: String,
            id: Atlassian.Jira.PublishedWorkflowId,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hasDraftWorkflow: Bool? = nil,
            isDefault: Bool? = nil,
            operations: Atlassian.Jira.WorkflowOperations? = nil,
            projects: [Atlassian.Jira.ProjectDetails]? = nil,
            schemes: [Atlassian.Jira.WorkflowSchemeIdName]? = nil,
            statuses: [Atlassian.Jira.WorkflowStatus]? = nil,
            transitions: [Atlassian.Jira.Transition]? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.description = description
            self.id = id
            self.created = created
            self.hasDraftWorkflow = hasDraftWorkflow
            self.isDefault = isDefault
            self.operations = operations
            self.projects = projects
            self.schemes = schemes
            self.statuses = statuses
            self.transitions = transitions
            self.updated = updated
        }
    }
}
