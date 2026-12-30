import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct Issuetypescreenscheme: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var issuetypescreenscheme: Atlassian.Jira.Path.Issuetypescreenscheme { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issuetypescreenscheme {
    public func list(
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        id: [Int64]? = nil,
        queryString: String? = nil,
        orderBy: String? = nil,
        expand: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeScreenSchemePage {
        try await self.contract.issuetypescreenscheme.list(
            AtlassianJiraContracts2.Issuetypescreenscheme.Request.ListQuery(startAt: startAt, maxResults: maxResults, id: id, queryString: queryString, orderBy: orderBy, expand: expand)
        )
    }

    public func create(
        issueTypeMappings: [Atlassian.Jira.IssueTypeScreenSchemeMapping],
        name: String,
        description: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeScreenSchemeId {
        try await self.contract.issuetypescreenscheme.create(AtlassianJiraContracts2.Issuetypescreenscheme.Request.Create(issueTypeMappings: issueTypeMappings, name: name, description: description))
    }
}
