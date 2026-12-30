public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Atlassian.Jira.Path {
    public struct ResolutionStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: String
    }
}

extension Atlassian.Jira.Path {
    public func resolution(_ id: String) -> Atlassian.Jira.Path.ResolutionStep { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.ResolutionStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Resolution { try await self.contract.resolution.get(id: self.id) }

    public func update(name: String, description: String? = nil, additional: [String: JSON] = [:]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.resolution.update(id: self.id, AtlassianJiraContracts3.Resolution.Request.Update(name: name, description: description, additional: additional))
    }

    public func delete(replaceWith: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TaskProgressOfAny? {
        try await self.contract.resolution.delete(id: self.id, AtlassianJiraContracts3.Resolution.Request.DeleteQuery(replaceWith: replaceWith)).body
    }

    public func deleteReply(replaceWith: String) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TaskProgressOfAny?> {
        try await self.contract.resolution.delete(id: self.id, AtlassianJiraContracts3.Resolution.Request.DeleteQuery(replaceWith: replaceWith))
    }
}
