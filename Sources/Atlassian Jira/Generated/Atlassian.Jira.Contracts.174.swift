public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.ProjectStep {
    public struct AvatarStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
        package let id: Int64
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public func avatar(_ id: Int64) -> Atlassian.Jira.Path.ProjectStep.AvatarStep { .init(contract: contract, projectIdOrKey: projectIdOrKey, id: id) }
}

extension Atlassian.Jira.Path.ProjectStep.AvatarStep {
    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.project.avatar.delete(projectIdOrKey: self.projectIdOrKey, id: self.id) }
}
