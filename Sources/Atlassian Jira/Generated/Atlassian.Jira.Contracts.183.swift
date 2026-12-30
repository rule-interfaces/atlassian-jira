public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.ScreensStep {
    public struct Tabs: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let screenId: Int64
    }
}

extension Atlassian.Jira.Path.ScreensStep {
    public var tabs: Atlassian.Jira.Path.ScreensStep.Tabs { .init(contract: contract, screenId: screenId) }
}

extension Atlassian.Jira.Path.ScreensStep.Tabs {
    public func list(projectKey: String? = nil) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ScreenableTab] {
        try await self.contract.screens.tabs.list(screenId: self.screenId, AtlassianJiraContracts3.Screens.Tabs.Request.ListQuery(projectKey: projectKey))
    }

    public func add(name: String, id: Int64? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ScreenableTab {
        try await self.contract.screens.tabs.add(screenId: self.screenId, AtlassianJiraContracts3.Screens.Tabs.Request.Add(name: name, id: id))
    }
}
