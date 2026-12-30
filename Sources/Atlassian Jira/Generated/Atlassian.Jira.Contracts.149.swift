public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Atlassian.Jira.Path {
    public struct PriorityStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: String
    }
}

extension Atlassian.Jira.Path {
    public func priority(_ id: String) -> Atlassian.Jira.Path.PriorityStep { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.PriorityStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Priority { try await self.contract.priority.get(id: self.id) }

    public func update(
        avatarId: Int64? = nil,
        description: String? = nil,
        iconUrl: AtlassianJiraContracts3.Priority.Request.Update.IconUrl? = nil,
        name: String? = nil,
        statusColor: String? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) {
        try await self.contract.priority.update(
            id: self.id,
            AtlassianJiraContracts3.Priority.Request.Update(avatarId: avatarId, description: description, iconUrl: iconUrl, name: name, statusColor: statusColor, additional: additional)
        )
    }

    public func delete() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TaskProgressOfAny? { try await self.contract.priority.delete(id: self.id).body }

    public func deleteReply() async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TaskProgressOfAny?> {
        try await self.contract.priority.delete(id: self.id)
    }
}
