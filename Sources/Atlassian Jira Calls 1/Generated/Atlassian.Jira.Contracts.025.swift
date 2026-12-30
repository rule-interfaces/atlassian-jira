import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Attachment {
    public struct Meta: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Attachment {
    public var meta: Atlassian.Jira.Path.Attachment.Meta { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Attachment.Meta {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AttachmentSettings { try await self.contract.attachment.meta.get() }
}
