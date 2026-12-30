public import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Reply

extension Atlassian.Jira.Path.Attachment {
    public struct ContentStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: String
    }
}

extension Atlassian.Jira.Path.Attachment {
    public func content(_ id: String) -> Atlassian.Jira.Path.Attachment.ContentStep { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.Attachment.ContentStep {
    public func get(redirect: Bool? = nil) async throws(Atlassian.Jira.Failure) -> AtlassianJiraContracts1.Attachment.Content.Reply.GetReply {
        try await self.contract.attachment.content.get(id: self.id, AtlassianJiraContracts1.Attachment.Content.Request.GetQuery(redirect: redirect)).body
    }

    public func getReply(
        redirect: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<AtlassianJiraContracts1.Attachment.Content.Reply.GetHeaders, AtlassianJiraContracts1.Attachment.Content.Reply.GetReply> {
        try await self.contract.attachment.content.get(id: self.id, AtlassianJiraContracts1.Attachment.Content.Request.GetQuery(redirect: redirect))
    }
}
