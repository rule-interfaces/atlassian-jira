public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct ScreensStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let screenId: Int64
    }
}

extension Atlassian.Jira.Path {
    public func screens(_ screenId: Int64) -> Atlassian.Jira.Path.ScreensStep { .init(contract: contract, screenId: screenId) }
}

extension Atlassian.Jira.Path.ScreensStep {
    public func update(description: String? = nil, name: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Screen {
        try await self.contract.screens.update(screenId: self.screenId, AtlassianJiraContracts3.Screens.Request.Update(description: description, name: name))
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.screens.delete(screenId: self.screenId) }
}
