public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct CustomFieldOption: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var customFieldOption: Atlassian.Jira.Path.CustomFieldOption { .init(contract: contract) }
}
