public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.ScreensStep {
    public struct AvailableFields: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let screenId: Int64
    }
}

extension Atlassian.Jira.Path.ScreensStep {
    public var availableFields: Atlassian.Jira.Path.ScreensStep.AvailableFields { .init(contract: contract, screenId: screenId) }
}

extension Atlassian.Jira.Path.ScreensStep.AvailableFields {
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ScreenableField] { try await self.contract.screens.availableFields.list(screenId: self.screenId) }
}
