public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import JSON

extension Atlassian.Jira.Path.ProjectStep {
    public struct ClassificationConfig: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public var classificationConfig: Atlassian.Jira.Path.ProjectStep.ClassificationConfig { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.ProjectStep.ClassificationConfig {
    public func get() async throws(Atlassian.Jira.Failure) -> JSON { try await self.contract.project.classificationConfig.get(projectIdOrKey: self.projectIdOrKey) }
}
