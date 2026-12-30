public import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Project {
    public struct Search: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Project {
    public var search: Atlassian.Jira.Path.Project.Search { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Project.Search {
    public func callAsFunction(
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        orderBy: String? = nil,
        id: [Int64]? = nil,
        keys: [String]? = nil,
        query: String? = nil,
        typeKey: String? = nil,
        categoryId: Int64? = nil,
        action: AtlassianJiraContracts3.Project.Search.RequestValues.CallAsFunctionQuery.Action? = nil,
        expand: String? = nil,
        status: [AtlassianJiraContracts3.Project.Search.RequestValues.CallAsFunctionQuery.Status]? = nil,
        properties: [[String: String]]? = nil,
        propertyQuery: String? = nil,
        nullsLast: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectPage {
        try await self.contract.project.search(
            AtlassianJiraContracts3.Project.Search.RequestValues.CallAsFunctionQuery(
                startAt: startAt,
                maxResults: maxResults,
                orderBy: orderBy,
                id: id,
                keys: keys,
                query: query,
                typeKey: typeKey,
                categoryId: categoryId,
                action: action,
                expand: expand,
                status: status,
                properties: properties,
                propertyQuery: propertyQuery,
                nullsLast: nullsLast
            )
        )
    }
}
