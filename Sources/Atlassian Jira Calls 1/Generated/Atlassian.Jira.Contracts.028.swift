public import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Reply

extension Atlassian.Jira.Path.Attachment {
    public struct ThumbnailStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: String
    }
}

extension Atlassian.Jira.Path.Attachment {
    public func thumbnail(_ id: String) -> Atlassian.Jira.Path.Attachment.ThumbnailStep { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.Attachment.ThumbnailStep {
    public func get(
        redirect: Bool? = nil,
        fallbackToDefault: Bool? = nil,
        width: Int32? = nil,
        height: Int32? = nil
    ) async throws(Atlassian.Jira.Failure) -> AtlassianJiraContracts1.Attachment.Thumbnail.Reply.GetReply {
        try await self.contract.attachment.thumbnail.get(
            id: self.id,
            AtlassianJiraContracts1.Attachment.Thumbnail.Request.GetQuery(redirect: redirect, fallbackToDefault: fallbackToDefault, width: width, height: height)
        ).body
    }

    public func getReply(
        redirect: Bool? = nil,
        fallbackToDefault: Bool? = nil,
        width: Int32? = nil,
        height: Int32? = nil
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<AtlassianJiraContracts1.Attachment.Thumbnail.Reply.GetHeaders, AtlassianJiraContracts1.Attachment.Thumbnail.Reply.GetReply> {
        try await self.contract.attachment.thumbnail.get(
            id: self.id,
            AtlassianJiraContracts1.Attachment.Thumbnail.Request.GetQuery(redirect: redirect, fallbackToDefault: fallbackToDefault, width: width, height: height)
        )
    }
}
