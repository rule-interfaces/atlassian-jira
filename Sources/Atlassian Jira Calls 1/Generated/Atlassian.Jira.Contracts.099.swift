import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Groups {
    public struct Picker: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Groups {
    public var picker: Atlassian.Jira.Path.Groups.Picker { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Groups.Picker {
    public func callAsFunction(
        accountId: String? = nil,
        query: String? = nil,
        exclude: [String]? = nil,
        excludeId: [String]? = nil,
        maxResults: Int32? = nil,
        caseInsensitive: Bool? = nil,
        userName: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FoundGroups {
        try await self.contract.groups.picker(
            AtlassianJiraContracts2.Groups.Picker.RequestValues.CallAsFunctionQuery(
                accountId: accountId,
                query: query,
                exclude: exclude,
                excludeId: excludeId,
                maxResults: maxResults,
                caseInsensitive: caseInsensitive,
                userName: userName
            )
        )
    }
}
