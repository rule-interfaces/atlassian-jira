import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Issuetypescreenscheme {
    public struct Mapping: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issuetypescreenscheme {
    public var mapping: Atlassian.Jira.Path.Issuetypescreenscheme.Mapping { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issuetypescreenscheme.Mapping {
    public func list(startAt: Int64? = nil, maxResults: Int32? = nil, issueTypeScreenSchemeId: [Int64]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeScreenSchemeItemPage {
        try await self.contract.issuetypescreenscheme.mapping.list(
            AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Request.ListQuery(startAt: startAt, maxResults: maxResults, issueTypeScreenSchemeId: issueTypeScreenSchemeId)
        )
    }
}
