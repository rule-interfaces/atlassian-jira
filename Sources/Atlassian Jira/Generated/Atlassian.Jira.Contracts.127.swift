public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.IssuesecurityschemesStep.LevelStep {
    public struct Member: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let schemeId: String
        package let levelId: String
    }
}

extension Atlassian.Jira.Path.IssuesecurityschemesStep.LevelStep {
    public var member: Atlassian.Jira.Path.IssuesecurityschemesStep.LevelStep.Member { .init(contract: contract, schemeId: schemeId, levelId: levelId) }
}

extension Atlassian.Jira.Path.IssuesecurityschemesStep.LevelStep.Member {
    public func update(members: [Atlassian.Jira.SecuritySchemeLevelMember]? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issuesecurityschemes.level.member.update(
            schemeId: self.schemeId,
            levelId: self.levelId,
            AtlassianJiraContracts2.Issuesecurityschemes.Level.Member.Request.Update(members: members)
        )
    }
}
