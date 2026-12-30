public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.ScreensStep.TabsStep {
    public struct Fields: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let screenId: Int64
        package let tabId: Int64
    }
}

extension Atlassian.Jira.Path.ScreensStep.TabsStep {
    public var fields: Atlassian.Jira.Path.ScreensStep.TabsStep.Fields { .init(contract: contract, screenId: screenId, tabId: tabId) }
}

extension Atlassian.Jira.Path.ScreensStep.TabsStep.Fields {
    public func list(projectKey: String? = nil) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ScreenableField] {
        try await self.contract.screens.tabs.fields.list(screenId: self.screenId, tabId: self.tabId, AtlassianJiraContracts3.Screens.Tabs.Fields.Request.ListQuery(projectKey: projectKey))
    }

    public func add(fieldId: String, skipFieldAssociation: Bool? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ScreenableField {
        try await self.contract.screens.tabs.fields.add(
            screenId: self.screenId,
            tabId: self.tabId,
            AtlassianJiraContracts3.Screens.Tabs.Fields.Request.AddQuery(skipFieldAssociation: skipFieldAssociation),
            AtlassianJiraContracts3.Screens.Tabs.Fields.Request.Add(fieldId: fieldId)
        )
    }
}
