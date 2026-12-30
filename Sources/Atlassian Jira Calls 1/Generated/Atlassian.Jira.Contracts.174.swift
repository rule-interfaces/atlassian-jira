import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Plans.PlanStep.Team {
    public struct PlanonlyStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let planId: Int64
        package let planOnlyTeamId: Int64
    }
}

extension Atlassian.Jira.Path.Plans.PlanStep.Team {
    public func planonly(_ planOnlyTeamId: Int64) -> Atlassian.Jira.Path.Plans.PlanStep.Team.PlanonlyStep { .init(contract: contract, planId: planId, planOnlyTeamId: planOnlyTeamId) }
}

extension Atlassian.Jira.Path.Plans.PlanStep.Team.PlanonlyStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.GetPlanOnlyTeamResponse {
        try await self.contract.plans.plan.team.planonly.get(planId: self.planId, planOnlyTeamId: self.planOnlyTeamId)
    }

    public func update(_ request: [Atlassian.Jira.PatchOperation]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.plans.plan.team.planonly.update(planId: self.planId, planOnlyTeamId: self.planOnlyTeamId, request)
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.plans.plan.team.planonly.delete(planId: self.planId, planOnlyTeamId: self.planOnlyTeamId) }
}
