public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.ProjectStep {
    public struct Avatars: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public var avatars: Atlassian.Jira.Path.ProjectStep.Avatars { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.ProjectStep.Avatars {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectAvatars { try await self.contract.project.avatars.get(projectIdOrKey: self.projectIdOrKey) }
}
