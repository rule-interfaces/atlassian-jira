public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.ProjectStep {
    public struct Versions: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public var versions: Atlassian.Jira.Path.ProjectStep.Versions { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.ProjectStep.Versions {
    public func list(expand: String? = nil) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.Version] {
        try await self.contract.project.versions.list(projectIdOrKey: self.projectIdOrKey, AtlassianJiraContracts3.Project.Versions.Request.ListQuery(expand: expand))
    }
}
