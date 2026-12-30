public import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Screens: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var screens: Atlassian.Jira.Path.Screens { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Screens {
    public func list(
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        id: [Int64]? = nil,
        queryString: String? = nil,
        scope: [AtlassianJiraContracts3.Screens.Request.ListQuery.Scope]? = nil,
        orderBy: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ScreenPage {
        try await self.contract.screens.list(
            AtlassianJiraContracts3.Screens.Request.ListQuery(startAt: startAt, maxResults: maxResults, id: id, queryString: queryString, scope: scope, orderBy: orderBy)
        )
    }

    public func create(name: String, description: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Screen {
        try await self.contract.screens.create(AtlassianJiraContracts3.Screens.Request.Create(name: name, description: description))
    }
}
