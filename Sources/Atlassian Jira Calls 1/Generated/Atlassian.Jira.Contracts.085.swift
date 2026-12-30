import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Filter {
    public struct Favourite: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Filter {
    public var favourite: Atlassian.Jira.Path.Filter.Favourite { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Filter.Favourite {
    public func list(expand: String? = nil) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.Filter] {
        try await self.contract.filter.favourite.list(AtlassianJiraContracts2.Filter.Favourite.Request.ListQuery(expand: expand))
    }
}
