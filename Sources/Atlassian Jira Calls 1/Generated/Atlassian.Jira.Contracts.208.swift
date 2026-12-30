import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Coder
public import IETF_RFC_9562

extension Atlassian.Jira.Path {
    public struct Redact: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var redact: Atlassian.Jira.Path.Redact { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Redact {
    public func create(redactions: [Atlassian.Jira.SingleRedactionRequest]? = nil) async throws(Atlassian.Jira.Failure) -> Coder::Coder.Text<IETF.RFC.`9562`.UUID> {
        try await self.contract.redact.create(AtlassianJiraContracts3.Redact.Request.Create(redactions: redactions))
    }
}
