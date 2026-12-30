public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration.Workflow {
    public struct Rule: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration.Workflow {
    public var rule: Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration.Workflow.Rule { .init(contract: contract) }
}
