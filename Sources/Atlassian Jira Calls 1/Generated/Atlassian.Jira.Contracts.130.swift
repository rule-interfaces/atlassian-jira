import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Issuesecurityschemes.Level {
    public struct Member: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issuesecurityschemes.Level {
    public var member: Atlassian.Jira.Path.Issuesecurityschemes.Level.Member { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issuesecurityschemes.Level.Member {
    public func list(
        startAt: String? = nil,
        maxResults: String? = nil,
        id: [String]? = nil,
        schemeId: [String]? = nil,
        levelId: [String]? = nil,
        expand: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SecurityLevelMemberPage {
        try await self.contract.issuesecurityschemes.level.member.list(
            AtlassianJiraContracts2.Issuesecurityschemes.Level.Member.Request.ListQuery(startAt: startAt, maxResults: maxResults, id: id, schemeId: schemeId, levelId: levelId, expand: expand)
        )
    }
}
