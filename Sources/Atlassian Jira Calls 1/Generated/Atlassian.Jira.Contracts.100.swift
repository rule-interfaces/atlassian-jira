public import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Groupuserpicker: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var groupuserpicker: Atlassian.Jira.Path.Groupuserpicker { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Groupuserpicker {
    public func get(
        query: String,
        maxResults: Int32? = nil,
        showAvatar: Bool? = nil,
        fieldId: String? = nil,
        projectId: [String]? = nil,
        issueTypeId: [String]? = nil,
        avatarSize: AtlassianJiraContracts2.Groupuserpicker.Request.GetQuery.AvatarSize? = nil,
        caseInsensitive: Bool? = nil,
        excludeConnectAddons: Bool? = nil,
        includeAiAgents: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FoundUsersAndGroups {
        try await self.contract.groupuserpicker.get(
            AtlassianJiraContracts2.Groupuserpicker.Request.GetQuery(
                query: query,
                maxResults: maxResults,
                showAvatar: showAvatar,
                fieldId: fieldId,
                projectId: projectId,
                issueTypeId: issueTypeId,
                avatarSize: avatarSize,
                caseInsensitive: caseInsensitive,
                excludeConnectAddons: excludeConnectAddons,
                includeAiAgents: includeAiAgents
            )
        )
    }
}
