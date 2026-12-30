public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct CustomFieldOptionStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: String
    }
}

extension Atlassian.Jira.Path {
    public func customFieldOption(_ id: String) -> Atlassian.Jira.Path.CustomFieldOptionStep { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.CustomFieldOptionStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CustomFieldOption { try await self.contract.customFieldOption.get(id: self.id) }
}
