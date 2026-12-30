public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.ScreensStep.TabsStep {
    public struct MoveStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let screenId: Int64
        package let tabId: Int64
        package let pos: Int32
    }
}

extension Atlassian.Jira.Path.ScreensStep.TabsStep {
    public func move(_ pos: Int32) -> Atlassian.Jira.Path.ScreensStep.TabsStep.MoveStep { .init(contract: contract, screenId: screenId, tabId: tabId, pos: pos) }
}

extension Atlassian.Jira.Path.ScreensStep.TabsStep.MoveStep {
    public func apply() async throws(Atlassian.Jira.Failure) { try await self.contract.screens.tabs.move.apply(screenId: self.screenId, tabId: self.tabId, pos: self.pos) }
}
