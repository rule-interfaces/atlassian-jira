public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct AttachmentStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: String
    }
}

extension Atlassian.Jira.Path {
    public func attachment(_ id: String) -> Atlassian.Jira.Path.AttachmentStep { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.AttachmentStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AttachmentMetadata { try await self.contract.attachment.get(id: self.id) }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.attachment.delete(id: self.id) }
}
