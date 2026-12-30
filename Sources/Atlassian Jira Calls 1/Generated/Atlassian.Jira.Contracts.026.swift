public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Attachment {
    public struct Thumbnail: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Attachment {
    public var thumbnail: Atlassian.Jira.Path.Attachment.Thumbnail { .init(contract: contract) }
}
