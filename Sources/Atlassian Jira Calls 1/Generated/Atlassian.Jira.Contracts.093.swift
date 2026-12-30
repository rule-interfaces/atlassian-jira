import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Forge.Panel.Action.Bulk {
    public struct Status: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Forge.Panel.Action.Bulk {
    public var status: Atlassian.Jira.Path.Forge.Panel.Action.Bulk.Status { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Forge.Panel.Action.Bulk.Status {
    public func read(moduleId: String, projectList: [String]) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ForgePanelProjectPinStatusResponse {
        try await self.contract.forge.panel.action.bulk.status.read(AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Status.Request.Read(moduleId: moduleId, projectList: projectList))
    }
}
