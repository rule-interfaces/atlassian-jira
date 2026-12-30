import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Priorityscheme.Priorities {
    public struct Available: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Priorityscheme.Priorities {
    public var available: Atlassian.Jira.Path.Priorityscheme.Priorities.Available { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Priorityscheme.Priorities.Available {
    public func list(
        schemeId: String,
        startAt: String? = nil,
        maxResults: String? = nil,
        query: String? = nil,
        exclude: [String]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PriorityWithSequencePage {
        try await self.contract.priorityscheme.priorities.available.list(
            AtlassianJiraContracts3.Priorityscheme.Priorities.Available.Request.ListQuery(schemeId: schemeId, startAt: startAt, maxResults: maxResults, query: query, exclude: exclude)
        )
    }
}
