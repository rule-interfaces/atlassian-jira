public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct ScreenschemeStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let screenSchemeId: String
    }
}

extension Atlassian.Jira.Path {
    public func screenscheme(_ screenSchemeId: String) -> Atlassian.Jira.Path.ScreenschemeStep { .init(contract: contract, screenSchemeId: screenSchemeId) }
}

extension Atlassian.Jira.Path.ScreenschemeStep {
    public func update(description: String? = nil, name: String? = nil, screens: Atlassian.Jira.UpdateScreenTypes? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.screenscheme.update(screenSchemeId: self.screenSchemeId, AtlassianJiraContracts4.Screenscheme.Request.Update(description: description, name: name, screens: screens))
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.screenscheme.delete(screenSchemeId: self.screenSchemeId) }
}
