import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Project.TypeStep2 {
    public struct Accessible: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectTypeKey: String
    }
}

extension Atlassian.Jira.Path.Project.TypeStep2 {
    public var accessible: Atlassian.Jira.Path.Project.TypeStep2.Accessible { .init(contract: contract, projectTypeKey: projectTypeKey) }
}

extension Atlassian.Jira.Path.Project.TypeStep2.Accessible {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectType { try await self.contract.project.typeValue.accessible.get(projectTypeKey: self.projectTypeKey) }
}
