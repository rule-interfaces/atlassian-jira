import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Search {
    public struct Jql: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Search {
    public var jql: Atlassian.Jira.Path.Search.Jql { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Search.Jql {
    public func callAsFunction(
        jql: String? = nil,
        nextPageToken: String? = nil,
        maxResults: Int32? = nil,
        fields: [String]? = nil,
        expand: String? = nil,
        properties: [String]? = nil,
        fieldsByKeys: Bool? = nil,
        failFast: Bool? = nil,
        reconcileIssues: [Int64]? = nil,
        includeArchivedProjects: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SearchAndReconcileResults {
        try await self.contract.search.jql(
            AtlassianJiraContracts4.Search.Jql.RequestValues.CallAsFunctionQuery(
                jql: jql,
                nextPageToken: nextPageToken,
                maxResults: maxResults,
                fields: fields,
                expand: expand,
                properties: properties,
                fieldsByKeys: fieldsByKeys,
                failFast: failFast,
                reconcileIssues: reconcileIssues,
                includeArchivedProjects: includeArchivedProjects
            )
        )
    }

    public func post(
        expand: String? = nil,
        fields: [String]? = nil,
        fieldsByKeys: Bool? = nil,
        includeArchivedProjects: Bool? = nil,
        jql: String? = nil,
        maxResults: Int32? = nil,
        nextPageToken: String? = nil,
        properties: [String]? = nil,
        reconcileIssues: [Int64]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SearchAndReconcileResults {
        try await self.contract.search.jql.post(
            AtlassianJiraContracts4.Search.Jql.RequestValues.Post(
                expand: expand,
                fields: fields,
                fieldsByKeys: fieldsByKeys,
                includeArchivedProjects: includeArchivedProjects,
                jql: jql,
                maxResults: maxResults,
                nextPageToken: nextPageToken,
                properties: properties,
                reconcileIssues: reconcileIssues
            )
        )
    }
}
