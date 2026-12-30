import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct Issuetypescheme: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var issuetypescheme: Atlassian.Jira.Path.Issuetypescheme { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issuetypescheme {
    public func list(
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        id: [Int64]? = nil,
        orderBy: String? = nil,
        expand: String? = nil,
        queryString: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeSchemePage {
        try await self.contract.issuetypescheme.list(
            AtlassianJiraContracts2.Issuetypescheme.Request.ListQuery(startAt: startAt, maxResults: maxResults, id: id, orderBy: orderBy, expand: expand, queryString: queryString)
        )
    }

    public func create(issueTypeIds: [String], name: String, defaultIssueTypeId: String? = nil, description: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeSchemeID {
        try await self.contract.issuetypescheme.create(
            AtlassianJiraContracts2.Issuetypescheme.Request.Create(issueTypeIds: issueTypeIds, name: name, defaultIssueTypeId: defaultIssueTypeId, description: description)
        )
    }
}
