import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Project.TypeStep {
    public struct Accessible: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Project.TypeStep {
    public var accessible: Atlassian.Jira.Path.Project.TypeStep.Accessible { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Project.TypeStep.Accessible {
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ProjectType] { try await self.contract.project.typeValue.accessible.list() }
}
