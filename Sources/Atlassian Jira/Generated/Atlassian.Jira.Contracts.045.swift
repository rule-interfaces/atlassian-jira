public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.AttachmentStep.Expand {
    public struct Raw: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: String
    }
}

extension Atlassian.Jira.Path.AttachmentStep.Expand {
    public var raw: Atlassian.Jira.Path.AttachmentStep.Expand.Raw { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.AttachmentStep.Expand.Raw {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AttachmentArchiveImpl { try await self.contract.attachment.expand.raw.get(id: self.id) }
}
