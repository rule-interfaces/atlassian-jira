public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.DashboardStep {
    public struct Gadget: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let dashboardId: String
    }
}

extension Atlassian.Jira.Path.DashboardStep {
    public var gadget: Atlassian.Jira.Path.DashboardStep.Gadget { .init(contract: contract, dashboardId: dashboardId) }
}

extension Atlassian.Jira.Path.DashboardStep.Gadget {
    public func list(moduleKey: [String]? = nil, uri: [String]? = nil, gadgetId: [Int64]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.DashboardGadgetResponse {
        try await self.contract.dashboard.gadget.list(dashboardId: self.dashboardId, AtlassianJiraContracts1.Dashboard.Gadget.Request.ListQuery(moduleKey: moduleKey, uri: uri, gadgetId: gadgetId))
    }

    public func add(
        color: String? = nil,
        ignoreUriAndModuleKeyValidation: Bool? = nil,
        moduleKey: String? = nil,
        position: Atlassian.Jira.DashboardGadgetPosition? = nil,
        title: String? = nil,
        uri: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.DashboardGadget {
        try await self.contract.dashboard.gadget.add(
            dashboardId: self.dashboardId,
            AtlassianJiraContracts1.Dashboard.Gadget.Request.Add(
                color: color,
                ignoreUriAndModuleKeyValidation: ignoreUriAndModuleKeyValidation,
                moduleKey: moduleKey,
                position: position,
                title: title,
                uri: uri
            )
        )
    }
}
