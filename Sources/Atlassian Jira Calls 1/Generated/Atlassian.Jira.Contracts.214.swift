import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Resolution {
    public struct Search: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Resolution {
    public var search: Atlassian.Jira.Path.Resolution.Search { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Resolution.Search {
    public func callAsFunction(startAt: String? = nil, maxResults: String? = nil, id: [String]? = nil, onlyDefault: Bool? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ResolutionPage {
        try await self.contract.resolution.search(
            AtlassianJiraContracts3.Resolution.Search.RequestValues.CallAsFunctionQuery(startAt: startAt, maxResults: maxResults, id: id, onlyDefault: onlyDefault)
        )
    }
}
