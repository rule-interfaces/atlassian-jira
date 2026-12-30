public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Coder
public import IETF_RFC_3986

extension Atlassian.Jira.Path {
    public struct WorkflowschemeStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let workflowSchemeId: String
    }
}

extension Atlassian.Jira.Path {
    public func workflowscheme(_ workflowSchemeId: String) -> Atlassian.Jira.Path.WorkflowschemeStep { .init(contract: contract, workflowSchemeId: workflowSchemeId) }
}

extension Atlassian.Jira.Path.WorkflowschemeStep {
    public func get(returnDraftIfExists: Bool? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme {
        try await self.contract.workflowscheme.get(workflowSchemeId: self.workflowSchemeId, AtlassianJiraContracts4.Workflowscheme.Request.GetQuery(returnDraftIfExists: returnDraftIfExists))
    }

    public func replace(
        defaultWorkflow: String? = nil,
        description: String? = nil,
        draft: Bool? = nil,
        id: Int64? = nil,
        issueTypeMappings: [String: String]? = nil,
        issueTypes: [String: Atlassian.Jira.IssueTypeDetails]? = nil,
        lastModified: String? = nil,
        lastModifiedUser: Atlassian.Jira.User? = nil,
        name: String? = nil,
        originalDefaultWorkflow: String? = nil,
        originalIssueTypeMappings: [String: String]? = nil,
        self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        updateDraftIfNeeded: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme {
        try await self.contract.workflowscheme.replace(
            workflowSchemeId: self.workflowSchemeId,
            AtlassianJiraContracts4.Workflowscheme.Request.Replace(
                defaultWorkflow: defaultWorkflow,
                description: description,
                draft: draft,
                id: id,
                issueTypeMappings: issueTypeMappings,
                issueTypes: issueTypes,
                lastModified: lastModified,
                lastModifiedUser: lastModifiedUser,
                name: name,
                originalDefaultWorkflow: originalDefaultWorkflow,
                originalIssueTypeMappings: originalIssueTypeMappings,
                self: _self,
                updateDraftIfNeeded: updateDraftIfNeeded
            )
        )
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.workflowscheme.delete(workflowSchemeId: self.workflowSchemeId) }

    public func createDraft() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme { try await self.contract.workflowscheme.createDraft(workflowSchemeId: self.workflowSchemeId) }
}
