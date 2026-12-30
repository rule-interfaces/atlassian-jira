public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.Rest {
    public struct Forge: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest {
    public var forge: Atlassian.Jira.Path.Rest.Forge { .init(contract: contract) }
}
