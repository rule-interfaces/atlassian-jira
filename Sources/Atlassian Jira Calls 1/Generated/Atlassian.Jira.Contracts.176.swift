import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Policies: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var policies: Atlassian.Jira.Path.Policies { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Policies {
    public func list(startAt: Int64? = nil, maxResults: Int32? = nil, cursor: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PolicySummaryResponse {
        try await self.contract.policies.list(AtlassianJiraContracts3.Policies.Request.ListQuery(startAt: startAt, maxResults: maxResults, cursor: cursor))
    }
}
