import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Project {
    public struct TypeStep2: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectTypeKey: String
    }
}

extension Atlassian.Jira.Path.Project {
    public func type(_ projectTypeKey: String) -> Atlassian.Jira.Path.Project.TypeStep2 { .init(contract: contract, projectTypeKey: projectTypeKey) }
}

extension Atlassian.Jira.Path.Project.TypeStep2 {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectType { try await self.contract.project.typeValue.get(projectTypeKey: self.projectTypeKey) }
}
