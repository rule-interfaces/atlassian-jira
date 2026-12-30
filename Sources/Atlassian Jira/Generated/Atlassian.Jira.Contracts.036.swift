public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.Rest.Internal {
    public struct Api: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest.Internal {
    public var api: Atlassian.Jira.Path.Rest.Internal.Api { .init(contract: contract) }
}
