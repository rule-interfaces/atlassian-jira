public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.ScreensStep {
    public struct TabsStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let screenId: Int64
        package let tabId: Int64
    }
}

extension Atlassian.Jira.Path.ScreensStep {
    public func tabs(_ tabId: Int64) -> Atlassian.Jira.Path.ScreensStep.TabsStep { .init(contract: contract, screenId: screenId, tabId: tabId) }
}

extension Atlassian.Jira.Path.ScreensStep.TabsStep {
    public func update(name: String, id: Int64? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ScreenableTab {
        try await self.contract.screens.tabs.update(screenId: self.screenId, tabId: self.tabId, AtlassianJiraContracts3.Screens.Tabs.Request.Update(name: name, id: id))
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.screens.tabs.delete(screenId: self.screenId, tabId: self.tabId) }
}
