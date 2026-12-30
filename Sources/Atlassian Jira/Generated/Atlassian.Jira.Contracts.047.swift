public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.AvatarStep {
    public struct System: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let type: String
    }
}

extension Atlassian.Jira.Path.AvatarStep {
    public var system: Atlassian.Jira.Path.AvatarStep.System { .init(contract: contract, type: type) }
}

extension Atlassian.Jira.Path.AvatarStep.System {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SystemAvatars { try await self.contract.avatar.system.get(type: self.type) }
}
