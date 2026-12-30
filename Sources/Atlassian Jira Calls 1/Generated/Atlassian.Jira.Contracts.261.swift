import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.User {
    public struct Picker: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.User {
    public var picker: Atlassian.Jira.Path.User.Picker { .init(contract: contract) }
}

extension Atlassian.Jira.Path.User.Picker {
    public func callAsFunction(
        query: String,
        maxResults: Int32? = nil,
        showAvatar: Bool? = nil,
        exclude: [String]? = nil,
        excludeAccountIds: [String]? = nil,
        avatarSize: String? = nil,
        excludeConnectUsers: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FoundUsers {
        try await self.contract.user.picker(
            AtlassianJiraContracts4.User.Picker.RequestValues.CallAsFunctionQuery(
                query: query,
                maxResults: maxResults,
                showAvatar: showAvatar,
                exclude: exclude,
                excludeAccountIds: excludeAccountIds,
                avatarSize: avatarSize,
                excludeConnectUsers: excludeConnectUsers
            )
        )
    }
}
