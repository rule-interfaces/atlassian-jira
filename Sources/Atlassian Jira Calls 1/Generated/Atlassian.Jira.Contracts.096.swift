import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Group {
    public struct Member: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Group {
    public var member: Atlassian.Jira.Path.Group.Member { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Group.Member {
    public func list(
        groupname: String? = nil,
        groupId: String? = nil,
        includeInactiveUsers: Bool? = nil,
        startAt: Int64? = nil,
        maxResults: Int32? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UserDetailsPage {
        try await self.contract.group.member.list(
            AtlassianJiraContracts2.Group.Member.Request.ListQuery(groupname: groupname, groupId: groupId, includeInactiveUsers: includeInactiveUsers, startAt: startAt, maxResults: maxResults)
        )
    }
}
