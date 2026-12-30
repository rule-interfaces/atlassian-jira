import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.ApplicationProperties {
    public struct AdvancedSettings: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.ApplicationProperties {
    public var advancedSettings: Atlassian.Jira.Path.ApplicationProperties.AdvancedSettings { .init(contract: contract) }
}

extension Atlassian.Jira.Path.ApplicationProperties.AdvancedSettings {
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ApplicationProperty] { try await self.contract.applicationProperties.advancedSettings.list() }
}
