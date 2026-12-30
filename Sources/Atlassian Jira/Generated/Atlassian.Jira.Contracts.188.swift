public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Coder
import Form_IETF_RFC_3986
public import IETF_RFC_3986

extension Atlassian.Jira.Path.ScreensStep.TabsStep {
    public struct FieldsStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let screenId: Int64
        package let tabId: Int64
        package let id: String
    }
}

extension Atlassian.Jira.Path.ScreensStep.TabsStep {
    public func fields(_ id: String) -> Atlassian.Jira.Path.ScreensStep.TabsStep.FieldsStep { .init(contract: contract, screenId: screenId, tabId: tabId, id: id) }
}

extension Atlassian.Jira.Path.ScreensStep.TabsStep.FieldsStep {
    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.screens.tabs.fields.delete(screenId: self.screenId, tabId: self.tabId, id: self.id) }

    public func move(after: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, position: AtlassianJiraContracts3.Screens.Tabs.Fields.Request.Move.Position? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.screens.tabs.fields.move(
            screenId: self.screenId,
            tabId: self.tabId,
            id: self.id,
            AtlassianJiraContracts3.Screens.Tabs.Fields.Request.Move(after: after, position: position)
        )
    }
}
