public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.DashboardStep {
    public struct GadgetStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let dashboardId: String
        package let gadgetId: Int64
    }
}

extension Atlassian.Jira.Path.DashboardStep {
    public func gadget(_ gadgetId: Int64) -> Atlassian.Jira.Path.DashboardStep.GadgetStep { .init(contract: contract, dashboardId: dashboardId, gadgetId: gadgetId) }
}

extension Atlassian.Jira.Path.DashboardStep.GadgetStep {
    public func update(color: String? = nil, position: Atlassian.Jira.DashboardGadgetPosition? = nil, title: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.dashboard.gadget.update(
            dashboardId: self.dashboardId,
            gadgetId: self.gadgetId,
            AtlassianJiraContracts1.Dashboard.Gadget.Request.Update(color: color, position: position, title: title)
        )
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.dashboard.gadget.delete(dashboardId: self.dashboardId, gadgetId: self.gadgetId) }
}
