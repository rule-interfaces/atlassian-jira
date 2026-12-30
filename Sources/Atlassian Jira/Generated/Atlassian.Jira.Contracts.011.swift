public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.Rest {
    public struct AtlassianConnect: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest {
    public var atlassianConnect: Atlassian.Jira.Path.Rest.AtlassianConnect { .init(contract: contract) }
}
