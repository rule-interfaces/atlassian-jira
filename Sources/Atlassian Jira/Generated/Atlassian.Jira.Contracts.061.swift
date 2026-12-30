public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply

extension Atlassian.Jira.Path {
    public struct FieldStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
    }
}

extension Atlassian.Jira.Path {
    public func field(_ fieldId: String) -> Atlassian.Jira.Path.FieldStep { .init(contract: contract, fieldId: fieldId) }
}

extension Atlassian.Jira.Path.FieldStep {
    public func update(description: String? = nil, name: String? = nil, searcherKey: AtlassianJiraContracts1.Field.Request.Update.SearcherKey? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.field.update(fieldId: self.fieldId, AtlassianJiraContracts1.Field.Request.Update(description: description, name: name, searcherKey: searcherKey))
    }

    public func delete() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TaskProgressOfAny? { try await self.contract.field.delete(fieldId: self.fieldId).body }

    public func restore() async throws(Atlassian.Jira.Failure) { try await self.contract.field.restore(fieldId: self.fieldId) }

    public func trash() async throws(Atlassian.Jira.Failure) { try await self.contract.field.trash(fieldId: self.fieldId) }

    public func deleteReply() async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TaskProgressOfAny?> {
        try await self.contract.field.delete(fieldId: self.fieldId)
    }
}
