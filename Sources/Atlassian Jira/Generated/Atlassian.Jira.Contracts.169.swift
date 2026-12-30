public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.ProjectStep {
    public struct Hierarchy: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public var hierarchy: Atlassian.Jira.Path.ProjectStep.Hierarchy { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.ProjectStep.Hierarchy {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectIssueTypeHierarchy { try await self.contract.project.hierarchy.get(projectIdOrKey: self.projectIdOrKey) }
}
