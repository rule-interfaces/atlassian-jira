import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Jql {
    public struct Pdcleaner: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Jql {
    public var pdcleaner: Atlassian.Jira.Path.Jql.Pdcleaner { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Jql.Pdcleaner {
    public func callAsFunction(queryStrings: [String]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ConvertedJQLQueries {
        try await self.contract.jql.pdcleaner(AtlassianJiraContracts2.Jql.Pdcleaner.RequestValues.CallAsFunction(queryStrings: queryStrings))
    }
}
