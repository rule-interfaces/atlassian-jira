import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct Screenscheme: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var screenscheme: Atlassian.Jira.Path.Screenscheme { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Screenscheme {
    public func list(
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        id: [Int64]? = nil,
        expand: String? = nil,
        queryString: String? = nil,
        orderBy: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ScreenSchemePage {
        try await self.contract.screenscheme.list(
            AtlassianJiraContracts4.Screenscheme.Request.ListQuery(startAt: startAt, maxResults: maxResults, id: id, expand: expand, queryString: queryString, orderBy: orderBy)
        )
    }

    public func create(name: String, screens: Atlassian.Jira.ScreenTypes, description: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ScreenSchemeId {
        try await self.contract.screenscheme.create(AtlassianJiraContracts4.Screenscheme.Request.Create(name: name, screens: screens, description: description))
    }
}
