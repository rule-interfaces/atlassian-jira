public import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Plans {
    public struct PlanStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let planId: Int64
    }
}

extension Atlassian.Jira.Path.Plans {
    public func plan(_ planId: Int64) -> Atlassian.Jira.Path.Plans.PlanStep { .init(contract: contract, planId: planId) }
}

extension Atlassian.Jira.Path.Plans.PlanStep {
    public func get(useGroupId: Bool? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.GetPlanResponse {
        try await self.contract.plans.plan.get(planId: self.planId, AtlassianJiraContracts3.Plans.Plan.Request.GetQuery(useGroupId: useGroupId))
    }

    public func update(_ query: AtlassianJiraContracts3.Plans.Plan.Request.UpdateQuery, _ request: [Atlassian.Jira.PatchOperation]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.plans.plan.update(planId: self.planId, query, request)
    }

    public func duplicate(name: String) async throws(Atlassian.Jira.Failure) -> Int64 {
        try await self.contract.plans.plan.duplicate(planId: self.planId, AtlassianJiraContracts3.Plans.Plan.Request.Duplicate(name: name))
    }
}
