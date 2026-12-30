public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.ProjectStep {
    public struct Components: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public var components: Atlassian.Jira.Path.ProjectStep.Components { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.ProjectStep.Components {
    public func list(componentSource: AtlassianJiraContracts3.Project.Components.Request.ListQuery.ComponentSource? = nil) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ProjectComponent] {
        try await self.contract.project.components.list(projectIdOrKey: self.projectIdOrKey, AtlassianJiraContracts3.Project.Components.Request.ListQuery(componentSource: componentSource))
    }
}
