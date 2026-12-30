public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.AttachmentStep.Expand {
    public struct Human: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: String
    }
}

extension Atlassian.Jira.Path.AttachmentStep.Expand {
    public var human: Atlassian.Jira.Path.AttachmentStep.Expand.Human { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.AttachmentStep.Expand.Human {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AttachmentArchiveMetadataReadable { try await self.contract.attachment.expand.human.get(id: self.id) }
}
