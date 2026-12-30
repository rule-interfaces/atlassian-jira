public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.Rest.Forge {
    public struct V1: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest.Forge {
    public var v1: Atlassian.Jira.Path.Rest.Forge.V1 { .init(contract: contract) }
}
