import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Jql {
    public struct Match: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Jql {
    public var match: Atlassian.Jira.Path.Jql.Match { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Jql.Match {
    public func callAsFunction(issueIds: [Int64], jqls: [String]) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueMatches {
        try await self.contract.jql.match(AtlassianJiraContracts2.Jql.Match.RequestValues.CallAsFunction(issueIds: issueIds, jqls: jqls))
    }
}
