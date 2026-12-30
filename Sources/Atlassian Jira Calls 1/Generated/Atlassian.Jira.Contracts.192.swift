import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Project {
    public struct TypeStep: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Project {
    public var type: Atlassian.Jira.Path.Project.TypeStep { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Project.TypeStep {
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ProjectType] { try await self.contract.project.typeValue.list() }
}
