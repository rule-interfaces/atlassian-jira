import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
public import IETF_RFC_9562

extension Atlassian.Jira.Path.Agents.Bulk.Invoke {
    public struct Batch: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Agents.Bulk.Invoke {
    public var batch: Atlassian.Jira.Path.Agents.Bulk.Invoke.Batch { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Agents.Bulk.Invoke.Batch {
    public func callAsFunction(
        clientMutationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        invocations: [Atlassian.Jira.BulkAgentSessionInvocation]
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkAgentSessionsResponse {
        try await self.contract.agents.bulk.invoke.batch(AtlassianJiraContracts1.Agents.Bulk.Invoke.Batch.RequestValues.CallAsFunction(clientMutationId: clientMutationId, invocations: invocations))
    }
}
