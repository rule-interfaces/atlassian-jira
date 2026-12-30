import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Policies {
    public struct ProjectStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.Policies {
    public func project(_ projectIdOrKey: String) -> Atlassian.Jira.Path.Policies.ProjectStep { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.Policies.ProjectStep {
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.StatePolicyDocument] { try await self.contract.policies.project.list(projectIdOrKey: self.projectIdOrKey) }

    public func validate(policyIds: [String]? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.policies.project.validate(projectIdOrKey: self.projectIdOrKey, AtlassianJiraContracts3.Policies.Project.Request.Validate(policyIds: policyIds))
    }
}
