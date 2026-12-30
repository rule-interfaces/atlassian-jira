public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.DashboardStep {
    public struct Items: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let dashboardId: String
    }
}

extension Atlassian.Jira.Path.DashboardStep {
    public var items: Atlassian.Jira.Path.DashboardStep.Items { .init(contract: contract, dashboardId: dashboardId) }
}
