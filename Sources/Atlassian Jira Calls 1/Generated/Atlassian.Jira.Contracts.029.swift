public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Auditing: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var auditing: Atlassian.Jira.Path.Auditing { .init(contract: contract) }
}
