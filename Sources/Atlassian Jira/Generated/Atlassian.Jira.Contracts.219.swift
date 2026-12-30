public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.WorkflowschemeStep.Draft {
    public struct Default: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let workflowSchemeId: String
    }
}

extension Atlassian.Jira.Path.WorkflowschemeStep.Draft {
    public var `default`: Atlassian.Jira.Path.WorkflowschemeStep.Draft.Default { .init(contract: contract, workflowSchemeId: workflowSchemeId) }
}

extension Atlassian.Jira.Path.WorkflowschemeStep.Draft.Default {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.DefaultWorkflow { try await self.contract.workflowscheme.draft.`default`.get(workflowSchemeId: self.workflowSchemeId) }

    public func update(workflow: String, updateDraftIfNeeded: Bool? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme {
        try await self.contract.workflowscheme.draft.`default`.update(
            workflowSchemeId: self.workflowSchemeId,
            AtlassianJiraContracts4.Workflowscheme.Draft.Default.Request.Update(workflow: workflow, updateDraftIfNeeded: updateDraftIfNeeded)
        )
    }

    public func delete() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme {
        try await self.contract.workflowscheme.draft.`default`.delete(workflowSchemeId: self.workflowSchemeId)
    }
}
