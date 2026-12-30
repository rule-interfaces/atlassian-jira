public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.ProjectStep {
    public struct Features: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public var features: Atlassian.Jira.Path.ProjectStep.Features { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.ProjectStep.Features {
    public func list() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ContainerForProjectFeatures { try await self.contract.project.features.list(projectIdOrKey: self.projectIdOrKey) }
}
