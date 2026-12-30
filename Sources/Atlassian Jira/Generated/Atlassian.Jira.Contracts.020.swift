public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration {
    public struct Workflow: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration {
    public var workflow: Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration.Workflow { .init(contract: contract) }
}
