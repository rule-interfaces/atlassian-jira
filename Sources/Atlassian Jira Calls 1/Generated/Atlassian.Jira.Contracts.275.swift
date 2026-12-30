public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Workflow: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var workflow: Atlassian.Jira.Path.Workflow { .init(contract: contract) }
}
