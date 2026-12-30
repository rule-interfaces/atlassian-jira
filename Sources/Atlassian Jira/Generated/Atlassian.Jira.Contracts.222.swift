public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.WorkflowschemeStep.Draft {
    public struct Workflow: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let workflowSchemeId: String
    }
}

extension Atlassian.Jira.Path.WorkflowschemeStep.Draft {
    public var workflow: Atlassian.Jira.Path.WorkflowschemeStep.Draft.Workflow { .init(contract: contract, workflowSchemeId: workflowSchemeId) }
}

extension Atlassian.Jira.Path.WorkflowschemeStep.Draft.Workflow {
    public func get(workflowName: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypesWorkflowMapping {
        try await self.contract.workflowscheme.draft.workflow.get(
            workflowSchemeId: self.workflowSchemeId,
            AtlassianJiraContracts4.Workflowscheme.Draft.Workflow.Request.GetQuery(workflowName: workflowName)
        )
    }

    public func update(
        workflowName: String,
        defaultMapping: Bool? = nil,
        issueTypes: [String]? = nil,
        updateDraftIfNeeded: Bool? = nil,
        workflow: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme {
        try await self.contract.workflowscheme.draft.workflow.update(
            workflowSchemeId: self.workflowSchemeId,
            AtlassianJiraContracts4.Workflowscheme.Draft.Workflow.Request.UpdateQuery(workflowName: workflowName),
            AtlassianJiraContracts4.Workflowscheme.Draft.Workflow.Request.Update(defaultMapping: defaultMapping, issueTypes: issueTypes, updateDraftIfNeeded: updateDraftIfNeeded, workflow: workflow)
        )
    }

    public func delete(workflowName: String) async throws(Atlassian.Jira.Failure) {
        try await self.contract.workflowscheme.draft.workflow.delete(
            workflowSchemeId: self.workflowSchemeId,
            AtlassianJiraContracts4.Workflowscheme.Draft.Workflow.Request.DeleteQuery(workflowName: workflowName)
        )
    }
}
