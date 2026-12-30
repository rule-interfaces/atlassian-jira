public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.Rest {
    public struct Internal: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest {
    public var `internal`: Atlassian.Jira.Path.Rest.Internal { .init(contract: contract) }
}
