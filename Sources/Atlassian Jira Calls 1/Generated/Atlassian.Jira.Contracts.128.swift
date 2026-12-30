import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Issuesecurityschemes {
    public struct Level: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issuesecurityschemes {
    public var level: Atlassian.Jira.Path.Issuesecurityschemes.Level { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issuesecurityschemes.Level {
    public func list(
        startAt: String? = nil,
        maxResults: String? = nil,
        id: [String]? = nil,
        schemeId: [String]? = nil,
        onlyDefault: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SecurityLevelPage {
        try await self.contract.issuesecurityschemes.level.list(
            AtlassianJiraContracts2.Issuesecurityschemes.Level.Request.ListQuery(startAt: startAt, maxResults: maxResults, id: id, schemeId: schemeId, onlyDefault: onlyDefault)
        )
    }
}
