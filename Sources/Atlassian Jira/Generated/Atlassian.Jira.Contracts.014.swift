public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1 {
    public struct App: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1 {
    public var app: Atlassian.Jira.Path.Rest.AtlassianConnect.V1.App { .init(contract: contract) }
}
