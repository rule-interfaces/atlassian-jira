import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Issuesecurityschemes {
    public struct Search: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issuesecurityschemes {
    public var search: Atlassian.Jira.Path.Issuesecurityschemes.Search { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issuesecurityschemes.Search {
    public func callAsFunction(
        startAt: String? = nil,
        maxResults: String? = nil,
        id: [String]? = nil,
        projectId: [String]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SecuritySchemeWithProjectsPage {
        try await self.contract.issuesecurityschemes.search(
            AtlassianJiraContracts2.Issuesecurityschemes.Search.RequestValues.CallAsFunctionQuery(startAt: startAt, maxResults: maxResults, id: id, projectId: projectId)
        )
    }
}
