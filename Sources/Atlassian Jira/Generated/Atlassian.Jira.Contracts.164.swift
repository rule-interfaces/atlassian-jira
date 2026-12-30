public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.ProjectStep {
    public struct Roledetails: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public var roledetails: Atlassian.Jira.Path.ProjectStep.Roledetails { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.ProjectStep.Roledetails {
    public func list(currentMember: Bool? = nil, excludeConnectAddons: Bool? = nil, excludeOtherServiceRoles: Bool? = nil) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ProjectRoleDetails] {
        try await self.contract.project.roledetails.list(
            projectIdOrKey: self.projectIdOrKey,
            AtlassianJiraContracts3.Project.Roledetails.Request.ListQuery(currentMember: currentMember, excludeConnectAddons: excludeConnectAddons, excludeOtherServiceRoles: excludeOtherServiceRoles)
        )
    }
}
