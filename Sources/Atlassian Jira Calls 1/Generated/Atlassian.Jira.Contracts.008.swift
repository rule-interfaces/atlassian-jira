import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Agents.Sessions {
    public struct Search: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Agents.Sessions {
    public var search: Atlassian.Jira.Path.Agents.Sessions.Search { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Agents.Sessions.Search {
    public func callAsFunction(workItems: [Atlassian.Jira.AgentSessionSearchWorkItem]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AgentSessionSearchResponse {
        try await self.contract.agents.sessions.search(AtlassianJiraContracts1.Agents.Sessions.Search.RequestValues.CallAsFunction(workItems: workItems))
    }
}
