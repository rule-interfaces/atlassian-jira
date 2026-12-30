public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.FilterStep {
    public struct Favourite: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: Int64
    }
}

extension Atlassian.Jira.Path.FilterStep {
    public var favourite: Atlassian.Jira.Path.FilterStep.Favourite { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.FilterStep.Favourite {
    public func set(expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Filter {
        try await self.contract.filter.favourite.set(id: self.id, AtlassianJiraContracts2.Filter.Favourite.Request.SetQuery(expand: expand))
    }

    public func delete(expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Filter {
        try await self.contract.filter.favourite.delete(id: self.id, AtlassianJiraContracts2.Filter.Favourite.Request.DeleteQuery(expand: expand))
    }
}
