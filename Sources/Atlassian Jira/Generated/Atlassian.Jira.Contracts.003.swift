public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Workflowscheme {
    public struct Read: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Workflowscheme {
    public var read: Atlassian.Jira.Path.Workflowscheme.Read { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflowscheme.Read {
    public func callAsFunction(projectIds: [String?]? = nil, workflowSchemeIds: [String?]? = nil) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.WorkflowSchemeReadResponse] {
        try await self.contract.workflowscheme.read(AtlassianJiraContracts4.Workflowscheme.Read.RequestValues.CallAsFunction(projectIds: projectIds, workflowSchemeIds: workflowSchemeIds))
    }
}
