public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct ApplicationPropertiesStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: String
    }
}

extension Atlassian.Jira.Path {
    public func applicationProperties(_ id: String) -> Atlassian.Jira.Path.ApplicationPropertiesStep { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.ApplicationPropertiesStep {
    public func set(id: String? = nil, value: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ApplicationProperty {
        try await self.contract.applicationProperties.set(id: self.id, AtlassianJiraContracts1.ApplicationProperties.Request.Set(id: id, value: value))
    }
}
