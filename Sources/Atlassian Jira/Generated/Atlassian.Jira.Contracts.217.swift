public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.WorkflowschemeStep {
    public struct Default: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let workflowSchemeId: String
    }
}

extension Atlassian.Jira.Path.WorkflowschemeStep {
    public var `default`: Atlassian.Jira.Path.WorkflowschemeStep.Default { .init(contract: contract, workflowSchemeId: workflowSchemeId) }
}

extension Atlassian.Jira.Path.WorkflowschemeStep.Default {
    public func get(returnDraftIfExists: Bool? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.DefaultWorkflow {
        try await self.contract.workflowscheme.`default`.get(
            workflowSchemeId: self.workflowSchemeId,
            AtlassianJiraContracts4.Workflowscheme.Default.Request.GetQuery(returnDraftIfExists: returnDraftIfExists)
        )
    }

    public func update(workflow: String, updateDraftIfNeeded: Bool? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme {
        try await self.contract.workflowscheme.`default`.update(
            workflowSchemeId: self.workflowSchemeId,
            AtlassianJiraContracts4.Workflowscheme.Default.Request.Update(workflow: workflow, updateDraftIfNeeded: updateDraftIfNeeded)
        )
    }

    public func delete(updateDraftIfNeeded: Bool? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme {
        try await self.contract.workflowscheme.`default`.delete(
            workflowSchemeId: self.workflowSchemeId,
            AtlassianJiraContracts4.Workflowscheme.Default.Request.DeleteQuery(updateDraftIfNeeded: updateDraftIfNeeded)
        )
    }
}
