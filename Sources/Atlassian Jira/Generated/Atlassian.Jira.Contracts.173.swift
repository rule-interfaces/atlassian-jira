public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.ProjectStep {
    public struct Securitylevel: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public var securitylevel: Atlassian.Jira.Path.ProjectStep.Securitylevel { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.ProjectStep.Securitylevel {
    public func list() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectIssueSecurityLevels { try await self.contract.project.securitylevel.list(projectIdOrKey: self.projectIdOrKey) }
}
