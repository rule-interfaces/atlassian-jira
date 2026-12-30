public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path {
    public struct Rest: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var rest: Atlassian.Jira.Path.Rest { .init(contract: contract) }
}
