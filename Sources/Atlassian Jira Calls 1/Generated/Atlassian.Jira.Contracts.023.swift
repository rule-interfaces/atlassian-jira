public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Attachment: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var attachment: Atlassian.Jira.Path.Attachment { .init(contract: contract) }
}
