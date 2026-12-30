import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Filter {
    public struct My: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Filter {
    public var my: Atlassian.Jira.Path.Filter.My { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Filter.My {
    public func list(expand: String? = nil, includeFavourites: Bool? = nil) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.Filter] {
        try await self.contract.filter.my.list(AtlassianJiraContracts2.Filter.My.Request.ListQuery(expand: expand, includeFavourites: includeFavourites))
    }
}
