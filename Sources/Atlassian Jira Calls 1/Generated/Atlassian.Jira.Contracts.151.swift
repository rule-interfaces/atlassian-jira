import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct Label: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var label: Atlassian.Jira.Path.Label { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Label {
    public func list(startAt: Int64? = nil, maxResults: Int32? = nil, query: String? = nil, scope: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.StringPage {
        try await self.contract.label.list(AtlassianJiraContracts3.Label.Request.ListQuery(startAt: startAt, maxResults: maxResults, query: query, scope: scope))
    }
}
