public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.IssuesecurityschemesStep.LevelStep {
    public struct MemberStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let schemeId: String
        package let levelId: String
        package let memberId: String
    }
}

extension Atlassian.Jira.Path.IssuesecurityschemesStep.LevelStep {
    public func member(_ memberId: String) -> Atlassian.Jira.Path.IssuesecurityschemesStep.LevelStep.MemberStep { .init(contract: contract, schemeId: schemeId, levelId: levelId, memberId: memberId) }
}

extension Atlassian.Jira.Path.IssuesecurityschemesStep.LevelStep.MemberStep {
    public func delete() async throws(Atlassian.Jira.Failure) {
        try await self.contract.issuesecurityschemes.level.member.delete(schemeId: self.schemeId, levelId: self.levelId, memberId: self.memberId)
    }
}
