import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Forge.Panel.Action.Bulk {
    public struct Async: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Forge.Panel.Action.Bulk {
    public var async: Atlassian.Jira.Path.Forge.Panel.Action.Bulk.Async { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Forge.Panel.Action.Bulk.Async {
    public func submit(moduleId: String, projectList: [Atlassian.Jira.ProjectPinAction]) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ForgePanelProjectPinAsyncResponse {
        try await self.contract.forge.panel.action.bulk.async.submit(AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Async.Request.Submit(moduleId: moduleId, projectList: projectList))
    }
}
