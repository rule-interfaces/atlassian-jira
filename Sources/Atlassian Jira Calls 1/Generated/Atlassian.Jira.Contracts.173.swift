import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Plans.PlanStep.Team {
    public struct AtlassianStep2: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let planId: Int64
        package let atlassianTeamId: String
    }
}

extension Atlassian.Jira.Path.Plans.PlanStep.Team {
    public func atlassian(_ atlassianTeamId: String) -> Atlassian.Jira.Path.Plans.PlanStep.Team.AtlassianStep2 { .init(contract: contract, planId: planId, atlassianTeamId: atlassianTeamId) }
}

extension Atlassian.Jira.Path.Plans.PlanStep.Team.AtlassianStep2 {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.GetAtlassianTeamResponse {
        try await self.contract.plans.plan.team.atlassianValue.get(planId: self.planId, atlassianTeamId: self.atlassianTeamId)
    }

    public func update(_ request: [Atlassian.Jira.PatchOperation]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.plans.plan.team.atlassianValue.update(planId: self.planId, atlassianTeamId: self.atlassianTeamId, request)
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.plans.plan.team.atlassianValue.delete(planId: self.planId, atlassianTeamId: self.atlassianTeamId) }
}
