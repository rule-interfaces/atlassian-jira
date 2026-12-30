import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Coder
public import IETF_RFC_9562

extension Atlassian.Jira.Path.Agents.Bulk.Invoke {
    public struct Uniform: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Agents.Bulk.Invoke {
    public var uniform: Atlassian.Jira.Path.Agents.Bulk.Invoke.Uniform { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Agents.Bulk.Invoke.Uniform {
    public func callAsFunction(
        agentId: String,
        clientMutationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        issueIds: [String],
        userPrompt: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkAgentSessionsResponse {
        try await self.contract.agents.bulk.invoke.uniform(
            AtlassianJiraContracts1.Agents.Bulk.Invoke.Uniform.RequestValues.CallAsFunction(agentId: agentId, clientMutationId: clientMutationId, issueIds: issueIds, userPrompt: userPrompt)
        )
    }
}
