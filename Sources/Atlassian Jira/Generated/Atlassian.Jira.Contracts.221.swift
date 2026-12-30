public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply

extension Atlassian.Jira.Path.WorkflowschemeStep.Draft {
    public struct Publish: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let workflowSchemeId: String
    }
}

extension Atlassian.Jira.Path.WorkflowschemeStep.Draft {
    public var publish: Atlassian.Jira.Path.WorkflowschemeStep.Draft.Publish { .init(contract: contract, workflowSchemeId: workflowSchemeId) }
}

extension Atlassian.Jira.Path.WorkflowschemeStep.Draft.Publish {
    public func callAsFunction(validateOnly: Bool? = nil, statusMappings: [Atlassian.Jira.StatusMapping]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TaskProgressOfAny? {
        try await self.contract.workflowscheme.draft.publish(
            workflowSchemeId: self.workflowSchemeId,
            AtlassianJiraContracts4.Workflowscheme.Draft.Publish.RequestValues.CallAsFunctionQuery(validateOnly: validateOnly),
            AtlassianJiraContracts4.Workflowscheme.Draft.Publish.RequestValues.CallAsFunction(statusMappings: statusMappings)
        ).body
    }

    public func reply(
        validateOnly: Bool? = nil,
        statusMappings: [Atlassian.Jira.StatusMapping]? = nil
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TaskProgressOfAny?> {
        try await self.contract.workflowscheme.draft.publish(
            workflowSchemeId: self.workflowSchemeId,
            AtlassianJiraContracts4.Workflowscheme.Draft.Publish.RequestValues.CallAsFunctionQuery(validateOnly: validateOnly),
            AtlassianJiraContracts4.Workflowscheme.Draft.Publish.RequestValues.CallAsFunction(statusMappings: statusMappings)
        )
    }
}
