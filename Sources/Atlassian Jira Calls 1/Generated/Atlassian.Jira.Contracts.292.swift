import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Coder
public import IETF_RFC_3986

extension Atlassian.Jira.Path {
    public struct Workflowscheme: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var workflowscheme: Atlassian.Jira.Path.Workflowscheme { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflowscheme {
    public func list(startAt: Int64? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowSchemePage {
        try await self.contract.workflowscheme.list(AtlassianJiraContracts4.Workflowscheme.Request.ListQuery(startAt: startAt, maxResults: maxResults))
    }

    public func create(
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
        try await self.contract.workflowscheme.create(
            AtlassianJiraContracts4.Workflowscheme.Request.Create(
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
}
