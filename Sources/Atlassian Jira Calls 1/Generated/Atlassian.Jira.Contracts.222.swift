import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Search {
    public struct ApproximateCount: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Search {
    public var approximateCount: Atlassian.Jira.Path.Search.ApproximateCount { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Search.ApproximateCount {
    public func callAsFunction(jql: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.JQLCountResults {
        try await self.contract.search.approximateCount(AtlassianJiraContracts4.Search.ApproximateCount.RequestValues.CallAsFunction(jql: jql))
    }
}
