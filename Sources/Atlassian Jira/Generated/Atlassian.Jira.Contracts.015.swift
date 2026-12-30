public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.App {
    public struct Module: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.App {
    public var module: Atlassian.Jira.Path.Rest.AtlassianConnect.V1.App.Module { .init(contract: contract) }
}
