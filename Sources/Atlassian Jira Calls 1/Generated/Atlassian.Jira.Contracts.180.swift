import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Policies.ProjectStep {
    public struct Rules: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.Policies.ProjectStep {
    public var rules: Atlassian.Jira.Path.Policies.ProjectStep.Rules { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.Policies.ProjectStep.Rules {
    public func list(ruleTypeIds: [String]? = nil) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.StatePolicyRule] {
        try await self.contract.policies.project.rules.list(projectIdOrKey: self.projectIdOrKey, AtlassianJiraContracts3.Policies.Project.Rules.Request.ListQuery(ruleTypeIds: ruleTypeIds))
    }
}
