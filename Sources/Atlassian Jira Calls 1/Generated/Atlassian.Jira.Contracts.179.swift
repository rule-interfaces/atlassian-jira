import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Policies.ProjectStep {
    public struct Policies: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.Policies.ProjectStep {
    public var policies: Atlassian.Jira.Path.Policies.ProjectStep.Policies { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.Policies.ProjectStep.Policies {
    public func set(policyIds: [String]? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.policies.project.policies.set(projectIdOrKey: self.projectIdOrKey, AtlassianJiraContracts3.Policies.Project.Policies.Request.Set(policyIds: policyIds))
    }
}
