import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Group {
    public struct Bulk: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Group {
    public var bulk: Atlassian.Jira.Path.Group.Bulk { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Group.Bulk {
    public func list(
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        groupId: [String]? = nil,
        groupName: [String]? = nil,
        accessType: String? = nil,
        applicationKey: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.GroupDetailsPage {
        try await self.contract.group.bulk.list(
            AtlassianJiraContracts2.Group.Bulk.Request.ListQuery(
                startAt: startAt,
                maxResults: maxResults,
                groupId: groupId,
                groupName: groupName,
                accessType: accessType,
                applicationKey: applicationKey
            )
        )
    }
}
