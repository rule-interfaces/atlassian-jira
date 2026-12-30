public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Coder
public import IETF_RFC_3986

extension Atlassian.Jira.Path.ProjectStep {
    public struct Role: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public var role: Atlassian.Jira.Path.ProjectStep.Role { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.ProjectStep.Role {
    public func get() async throws(Atlassian.Jira.Failure) -> [String: Coder::Coder.Text<IETF.RFC.`3986`.URI>] { try await self.contract.project.role.get(projectIdOrKey: self.projectIdOrKey) }
}
