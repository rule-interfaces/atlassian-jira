import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Filter {
    public struct Search: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Filter {
    public var search: Atlassian.Jira.Path.Filter.Search { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Filter.Search {
    public func callAsFunction(
        filterName: String? = nil,
        accountId: String? = nil,
        owner: String? = nil,
        groupname: String? = nil,
        groupId: String? = nil,
        projectId: Int64? = nil,
        id: [Int64]? = nil,
        orderBy: String? = nil,
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        expand: String? = nil,
        overrideSharePermissions: Bool? = nil,
        isSubstringMatch: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FilterDetailsPage {
        try await self.contract.filter.search(
            AtlassianJiraContracts2.Filter.Search.RequestValues.CallAsFunctionQuery(
                filterName: filterName,
                accountId: accountId,
                owner: owner,
                groupname: groupname,
                groupId: groupId,
                projectId: projectId,
                id: id,
                orderBy: orderBy,
                startAt: startAt,
                maxResults: maxResults,
                expand: expand,
                overrideSharePermissions: overrideSharePermissions,
                isSubstringMatch: isSubstringMatch
            )
        )
    }
}
