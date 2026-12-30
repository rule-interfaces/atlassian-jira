public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.ProjectStep {
    public struct Properties: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public var properties: Atlassian.Jira.Path.ProjectStep.Properties { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.ProjectStep.Properties {
    public func list() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PropertyKeys { try await self.contract.project.properties.list(projectIdOrKey: self.projectIdOrKey) }
}
