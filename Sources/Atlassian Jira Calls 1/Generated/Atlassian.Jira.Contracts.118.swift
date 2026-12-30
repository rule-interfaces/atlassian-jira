public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Issue {
    public struct CreatemetaStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.Issue {
    public func createmeta(_ projectIdOrKey: String) -> Atlassian.Jira.Path.Issue.CreatemetaStep { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}
