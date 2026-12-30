import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Screens {
    public struct AddToDefaultStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
    }
}

extension Atlassian.Jira.Path.Screens {
    public func addToDefault(_ fieldId: String) -> Atlassian.Jira.Path.Screens.AddToDefaultStep { .init(contract: contract, fieldId: fieldId) }
}

extension Atlassian.Jira.Path.Screens.AddToDefaultStep {
    public func add() async throws(Atlassian.Jira.Failure) { try await self.contract.screens.addToDefault.add(fieldId: self.fieldId) }
}
