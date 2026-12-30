public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Atlassian.Jira.Path.IssuesecurityschemesStep {
    public struct LevelStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let schemeId: String
        package let levelId: String
    }
}

extension Atlassian.Jira.Path.IssuesecurityschemesStep {
    public func level(_ levelId: String) -> Atlassian.Jira.Path.IssuesecurityschemesStep.LevelStep { .init(contract: contract, schemeId: schemeId, levelId: levelId) }
}

extension Atlassian.Jira.Path.IssuesecurityschemesStep.LevelStep {
    public func update(description: String? = nil, name: String? = nil, additional: [String: JSON] = [:]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issuesecurityschemes.level.update(
            schemeId: self.schemeId,
            levelId: self.levelId,
            AtlassianJiraContracts2.Issuesecurityschemes.Level.Request.UpdateSchemeIdLevelId(description: description, name: name, additional: additional)
        )
    }

    public func delete(replaceWith: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TaskProgressOfAny? {
        try await self.contract.issuesecurityschemes.level.delete(
            schemeId: self.schemeId,
            levelId: self.levelId,
            AtlassianJiraContracts2.Issuesecurityschemes.Level.Request.DeleteQuery(replaceWith: replaceWith)
        ).body
    }

    public func deleteReply(replaceWith: String? = nil) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TaskProgressOfAny?> {
        try await self.contract.issuesecurityschemes.level.delete(
            schemeId: self.schemeId,
            levelId: self.levelId,
            AtlassianJiraContracts2.Issuesecurityschemes.Level.Request.DeleteQuery(replaceWith: replaceWith)
        )
    }
}
