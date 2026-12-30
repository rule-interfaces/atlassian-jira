import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Priority {
    public struct Search: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Priority {
    public var search: Atlassian.Jira.Path.Priority.Search { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Priority.Search {
    public func callAsFunction(
        startAt: String? = nil,
        maxResults: String? = nil,
        id: [String]? = nil,
        projectId: [String]? = nil,
        priorityName: String? = nil,
        onlyDefault: Bool? = nil,
        expand: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PriorityPage {
        try await self.contract.priority.search(
            AtlassianJiraContracts3.Priority.Search.RequestValues.CallAsFunctionQuery(
                startAt: startAt,
                maxResults: maxResults,
                id: id,
                projectId: projectId,
                priorityName: priorityName,
                onlyDefault: onlyDefault,
                expand: expand
            )
        )
    }
}
