public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.ProjectStep {
    public struct Statuses: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public var statuses: Atlassian.Jira.Path.ProjectStep.Statuses { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.ProjectStep.Statuses {
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.IssueTypeWithStatus] { try await self.contract.project.statuses.list(projectIdOrKey: self.projectIdOrKey) }
}
