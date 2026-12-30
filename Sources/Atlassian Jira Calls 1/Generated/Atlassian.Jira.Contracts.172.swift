public import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Plans.PlanStep.Team {
    public struct Planonly: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let planId: Int64
    }
}

extension Atlassian.Jira.Path.Plans.PlanStep.Team {
    public var planonly: Atlassian.Jira.Path.Plans.PlanStep.Team.Planonly { .init(contract: contract, planId: planId) }
}

extension Atlassian.Jira.Path.Plans.PlanStep.Team.Planonly {
    public func create(
        name: String,
        planningStyle: AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Request.Create.PlanningStyle,
        capacity: Double? = nil,
        issueSourceId: Int64? = nil,
        memberAccountIds: [String]? = nil,
        sprintLength: Int64? = nil
    ) async throws(Atlassian.Jira.Failure) -> Int64 {
        try await self.contract.plans.plan.team.planonly.create(
            planId: self.planId,
            AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Request.Create(
                name: name,
                planningStyle: planningStyle,
                capacity: capacity,
                issueSourceId: issueSourceId,
                memberAccountIds: memberAccountIds,
                sprintLength: sprintLength
            )
        )
    }
}
