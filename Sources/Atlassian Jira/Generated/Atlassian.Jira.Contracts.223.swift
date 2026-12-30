public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.WorkflowschemeStep.Draft {
    public struct IssuetypeStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let workflowSchemeId: String
        package let issueType: String
    }
}

extension Atlassian.Jira.Path.WorkflowschemeStep.Draft {
    public func issuetype(_ issueType: String) -> Atlassian.Jira.Path.WorkflowschemeStep.Draft.IssuetypeStep { .init(contract: contract, workflowSchemeId: workflowSchemeId, issueType: issueType) }
}

extension Atlassian.Jira.Path.WorkflowschemeStep.Draft.IssuetypeStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeWorkflowMapping {
        try await self.contract.workflowscheme.draft.issuetype.get(workflowSchemeId: self.workflowSchemeId, issueType: self.issueType)
    }

    public func set(issueType: String? = nil, updateDraftIfNeeded: Bool? = nil, workflow: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme {
        try await self.contract.workflowscheme.draft.issuetype.set(
            workflowSchemeId: self.workflowSchemeId,
            issueType: self.issueType,
            AtlassianJiraContracts4.Workflowscheme.Draft.Issuetype.Request.Set(issueType: issueType, updateDraftIfNeeded: updateDraftIfNeeded, workflow: workflow)
        )
    }

    public func delete() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme {
        try await self.contract.workflowscheme.draft.issuetype.delete(workflowSchemeId: self.workflowSchemeId, issueType: self.issueType)
    }
}
