public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.Rest.AtlassianConnect {
    public struct V1: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect {
    public var v1: Atlassian.Jira.Path.Rest.AtlassianConnect.V1 { .init(contract: contract) }
}
