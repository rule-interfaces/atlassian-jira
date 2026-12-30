public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.WorkflowschemeStep {
    public struct IssuetypeStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let workflowSchemeId: String
        package let issueType: String
    }
}

extension Atlassian.Jira.Path.WorkflowschemeStep {
    public func issuetype(_ issueType: String) -> Atlassian.Jira.Path.WorkflowschemeStep.IssuetypeStep { .init(contract: contract, workflowSchemeId: workflowSchemeId, issueType: issueType) }
}

extension Atlassian.Jira.Path.WorkflowschemeStep.IssuetypeStep {
    public func get(returnDraftIfExists: Bool? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeWorkflowMapping {
        try await self.contract.workflowscheme.issuetype.get(
            workflowSchemeId: self.workflowSchemeId,
            issueType: self.issueType,
            AtlassianJiraContracts4.Workflowscheme.Issuetype.Request.GetQuery(returnDraftIfExists: returnDraftIfExists)
        )
    }

    public func set(issueType: String? = nil, updateDraftIfNeeded: Bool? = nil, workflow: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme {
        try await self.contract.workflowscheme.issuetype.set(
            workflowSchemeId: self.workflowSchemeId,
            issueType: self.issueType,
            AtlassianJiraContracts4.Workflowscheme.Issuetype.Request.Set(issueType: issueType, updateDraftIfNeeded: updateDraftIfNeeded, workflow: workflow)
        )
    }

    public func delete(updateDraftIfNeeded: Bool? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme {
        try await self.contract.workflowscheme.issuetype.delete(
            workflowSchemeId: self.workflowSchemeId,
            issueType: self.issueType,
            AtlassianJiraContracts4.Workflowscheme.Issuetype.Request.DeleteQuery(updateDraftIfNeeded: updateDraftIfNeeded)
        )
    }
}
