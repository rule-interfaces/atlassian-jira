public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Projectvalidate: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var projectvalidate: Atlassian.Jira.Path.Projectvalidate { .init(contract: contract) }
}
