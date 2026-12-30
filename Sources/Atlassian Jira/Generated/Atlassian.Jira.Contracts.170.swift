public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.ProjectStep {
    public struct Issuesecuritylevelscheme: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public var issuesecuritylevelscheme: Atlassian.Jira.Path.ProjectStep.Issuesecuritylevelscheme { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.ProjectStep.Issuesecuritylevelscheme {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SecurityScheme { try await self.contract.project.issuesecuritylevelscheme.get(projectIdOrKey: self.projectIdOrKey) }
}
