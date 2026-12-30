import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Jql {
    public struct Sanitize: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Jql {
    public var sanitize: Atlassian.Jira.Path.Jql.Sanitize { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Jql.Sanitize {
    public func callAsFunction(queries: [Atlassian.Jira.JqlQueryToSanitize]) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SanitizedJqlQueries {
        try await self.contract.jql.sanitize(AtlassianJiraContracts2.Jql.Sanitize.RequestValues.CallAsFunction(queries: queries))
    }
}
