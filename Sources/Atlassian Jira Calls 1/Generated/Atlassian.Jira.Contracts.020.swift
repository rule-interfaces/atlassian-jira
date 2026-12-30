import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct ApplicationProperties: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var applicationProperties: Atlassian.Jira.Path.ApplicationProperties { .init(contract: contract) }
}

extension Atlassian.Jira.Path.ApplicationProperties {
    public func list(key: String? = nil, permissionLevel: String? = nil, keyFilter: String? = nil) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ApplicationProperty] {
        try await self.contract.applicationProperties.list(AtlassianJiraContracts1.ApplicationProperties.Request.ListQuery(key: key, permissionLevel: permissionLevel, keyFilter: keyFilter))
    }
}
