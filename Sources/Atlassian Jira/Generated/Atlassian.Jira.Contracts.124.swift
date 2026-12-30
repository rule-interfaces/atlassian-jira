public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.IssuesecurityschemesStep {
    public struct Level: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let schemeId: String
    }
}

extension Atlassian.Jira.Path.IssuesecurityschemesStep {
    public var level: Atlassian.Jira.Path.IssuesecurityschemesStep.Level { .init(contract: contract, schemeId: schemeId) }
}

extension Atlassian.Jira.Path.IssuesecurityschemesStep.Level {
    public func update(levels: [Atlassian.Jira.SecuritySchemeLevel]? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issuesecurityschemes.level.update(schemeId: self.schemeId, AtlassianJiraContracts2.Issuesecurityschemes.Level.Request.UpdateSchemeIdRequest(levels: levels))
    }
}
