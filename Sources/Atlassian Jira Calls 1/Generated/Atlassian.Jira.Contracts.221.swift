public import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Search: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var search: Atlassian.Jira.Path.Search { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Search {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func callAsFunction(
        jql: String? = nil,
        startAt: Int32? = nil,
        maxResults: Int32? = nil,
        validateQuery: AtlassianJiraContracts4.Search.RequestValues.CallAsFunctionQuery.ValidateQuery? = nil,
        fields: [String]? = nil,
        expand: String? = nil,
        properties: [String]? = nil,
        fieldsByKeys: Bool? = nil,
        failFast: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SearchResults {
        try await self.contract.search(
            AtlassianJiraContracts4.Search.RequestValues.CallAsFunctionQuery(
                jql: jql,
                startAt: startAt,
                maxResults: maxResults,
                validateQuery: validateQuery,
                fields: fields,
                expand: expand,
                properties: properties,
                fieldsByKeys: fieldsByKeys,
                failFast: failFast
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func post(
        expand: [String]? = nil,
        fields: [String]? = nil,
        fieldsByKeys: Bool? = nil,
        jql: String? = nil,
        maxResults: Int32? = nil,
        properties: [String]? = nil,
        startAt: Int32? = nil,
        validateQuery: AtlassianJiraContracts4.Search.RequestValues.Post.ValidateQuery? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SearchResults {
        try await self.contract.search.post(
            AtlassianJiraContracts4.Search.RequestValues.Post(
                expand: expand,
                fields: fields,
                fieldsByKeys: fieldsByKeys,
                jql: jql,
                maxResults: maxResults,
                properties: properties,
                startAt: startAt,
                validateQuery: validateQuery
            )
        )
    }
}
