import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Issuetypescheme {
    public struct Mapping: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issuetypescheme {
    public var mapping: Atlassian.Jira.Path.Issuetypescheme.Mapping { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issuetypescheme.Mapping {
    public func list(startAt: Int64? = nil, maxResults: Int32? = nil, issueTypeSchemeId: [Int64]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeSchemeMappingPage {
        try await self.contract.issuetypescheme.mapping.list(
            AtlassianJiraContracts2.Issuetypescheme.Mapping.Request.ListQuery(startAt: startAt, maxResults: maxResults, issueTypeSchemeId: issueTypeSchemeId)
        )
    }
}
