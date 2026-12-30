import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import JSON

extension Atlassian.Jira.Path.Issuesecurityschemes.Level {
    public struct Default: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issuesecurityschemes.Level {
    public var `default`: Atlassian.Jira.Path.Issuesecurityschemes.Level.Default { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issuesecurityschemes.Level.Default {
    public func set(defaultValues: [Atlassian.Jira.DefaultLevelValue], additional: [String: JSON] = [:]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issuesecurityschemes.level.`default`.set(AtlassianJiraContracts2.Issuesecurityschemes.Level.Default.Request.Set(defaultValues: defaultValues, additional: additional))
    }
}
