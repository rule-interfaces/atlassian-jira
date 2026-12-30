public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Atlassian.Jira.Path.Workflowscheme {
    public struct Update: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Workflowscheme {
    public var update: Atlassian.Jira.Path.Workflowscheme.Update { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflowscheme.Update {
    public func callAsFunction(
        description: String,
        id: String,
        name: String,
        version: Atlassian.Jira.DocumentVersion,
        defaultWorkflowId: String? = nil,
        statusMappingsByIssueTypeOverride: [Atlassian.Jira.MappingsByIssueTypeOverride]? = nil,
        statusMappingsByWorkflows: [Atlassian.Jira.MappingsByWorkflow]? = nil,
        workflowsForIssueTypes: [Atlassian.Jira.WorkflowSchemeAssociation]? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> AtlassianJiraContracts4.Workflowscheme.Update.Reply.CallAsFunctionReply {
        try await self.contract.workflowscheme.update(
            AtlassianJiraContracts4.Workflowscheme.Update.RequestValues.CallAsFunction(
                description: description,
                id: id,
                name: name,
                version: version,
                defaultWorkflowId: defaultWorkflowId,
                statusMappingsByIssueTypeOverride: statusMappingsByIssueTypeOverride,
                statusMappingsByWorkflows: statusMappingsByWorkflows,
                workflowsForIssueTypes: workflowsForIssueTypes,
                additional: additional
            )
        ).body
    }

    public func reply(
        description: String,
        id: String,
        name: String,
        version: Atlassian.Jira.DocumentVersion,
        defaultWorkflowId: String? = nil,
        statusMappingsByIssueTypeOverride: [Atlassian.Jira.MappingsByIssueTypeOverride]? = nil,
        statusMappingsByWorkflows: [Atlassian.Jira.MappingsByWorkflow]? = nil,
        workflowsForIssueTypes: [Atlassian.Jira.WorkflowSchemeAssociation]? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, AtlassianJiraContracts4.Workflowscheme.Update.Reply.CallAsFunctionReply> {
        try await self.contract.workflowscheme.update(
            AtlassianJiraContracts4.Workflowscheme.Update.RequestValues.CallAsFunction(
                description: description,
                id: id,
                name: name,
                version: version,
                defaultWorkflowId: defaultWorkflowId,
                statusMappingsByIssueTypeOverride: statusMappingsByIssueTypeOverride,
                statusMappingsByWorkflows: statusMappingsByWorkflows,
                workflowsForIssueTypes: workflowsForIssueTypes,
                additional: additional
            )
        )
    }
}
