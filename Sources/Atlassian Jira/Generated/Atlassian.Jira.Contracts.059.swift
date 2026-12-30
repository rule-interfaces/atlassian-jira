public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.DashboardStep.ItemsStep {
    public struct Properties: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let dashboardId: String
        package let itemId: String
    }
}

extension Atlassian.Jira.Path.DashboardStep.ItemsStep {
    public var properties: Atlassian.Jira.Path.DashboardStep.ItemsStep.Properties { .init(contract: contract, dashboardId: dashboardId, itemId: itemId) }
}

extension Atlassian.Jira.Path.DashboardStep.ItemsStep.Properties {
    public func list() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PropertyKeys {
        try await self.contract.dashboard.items.properties.list(dashboardId: self.dashboardId, itemId: self.itemId)
    }
}
