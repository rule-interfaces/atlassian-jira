public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.DashboardStep {
    public struct ItemsStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let dashboardId: String
        package let itemId: String
    }
}

extension Atlassian.Jira.Path.DashboardStep {
    public func items(_ itemId: String) -> Atlassian.Jira.Path.DashboardStep.ItemsStep { .init(contract: contract, dashboardId: dashboardId, itemId: itemId) }
}
