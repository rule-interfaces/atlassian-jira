public import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Jql {
    public struct Parse: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Jql {
    public var parse: Atlassian.Jira.Path.Jql.Parse { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Jql.Parse {
    public func callAsFunction(
        validation: AtlassianJiraContracts2.Jql.Parse.RequestValues.CallAsFunctionQuery.Validation,
        queries: [String]
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ParsedJqlQueries {
        try await self.contract.jql.parse(
            AtlassianJiraContracts2.Jql.Parse.RequestValues.CallAsFunctionQuery(validation: validation),
            AtlassianJiraContracts2.Jql.Parse.RequestValues.CallAsFunction(queries: queries)
        )
    }
}
