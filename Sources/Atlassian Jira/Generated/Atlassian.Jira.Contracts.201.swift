public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct UiModificationsStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let uiModificationId: String
    }
}

extension Atlassian.Jira.Path {
    public func uiModifications(_ uiModificationId: String) -> Atlassian.Jira.Path.UiModificationsStep { .init(contract: contract, uiModificationId: uiModificationId) }
}

extension Atlassian.Jira.Path.UiModificationsStep {
    public func update(contexts: [Atlassian.Jira.UiModificationContextDetails]? = nil, data: String? = nil, description: String? = nil, name: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.uiModifications.update(
            uiModificationId: self.uiModificationId,
            AtlassianJiraContracts4.UiModifications.Request.Update(contexts: contexts, data: data, description: description, name: name)
        )
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.uiModifications.delete(uiModificationId: self.uiModificationId) }
}
