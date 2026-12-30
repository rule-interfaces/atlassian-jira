public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.ScreensStep.TabsStep {
    public struct Move: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let screenId: Int64
        package let tabId: Int64
    }
}

extension Atlassian.Jira.Path.ScreensStep.TabsStep {
    public var move: Atlassian.Jira.Path.ScreensStep.TabsStep.Move { .init(contract: contract, screenId: screenId, tabId: tabId) }
}
