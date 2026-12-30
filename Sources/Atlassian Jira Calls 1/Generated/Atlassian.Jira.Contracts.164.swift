import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Permissions {
    public struct Project: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Permissions {
    public var project: Atlassian.Jira.Path.Permissions.Project { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Permissions.Project {
    public func permitted(permissions: [String]) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PermittedProjects {
        try await self.contract.permissions.project.permitted(AtlassianJiraContracts3.Permissions.Project.Request.Permitted(permissions: permissions))
    }
}
