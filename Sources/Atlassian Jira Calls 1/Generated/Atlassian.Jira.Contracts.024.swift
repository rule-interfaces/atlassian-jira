public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Attachment {
    public struct Content: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Attachment {
    public var content: Atlassian.Jira.Path.Attachment.Content { .init(contract: contract) }
}
