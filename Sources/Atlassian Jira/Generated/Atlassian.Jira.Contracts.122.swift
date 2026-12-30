public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
public import IETF_RFC_3986

extension Atlassian.Jira.Path {
    public struct IssueLinkTypeStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueLinkTypeId: String
    }
}

extension Atlassian.Jira.Path {
    public func issueLinkType(_ issueLinkTypeId: String) -> Atlassian.Jira.Path.IssueLinkTypeStep { .init(contract: contract, issueLinkTypeId: issueLinkTypeId) }
}

extension Atlassian.Jira.Path.IssueLinkTypeStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueLinkType { try await self.contract.issueLinkType.get(issueLinkTypeId: self.issueLinkTypeId) }

    public func update(
        id: String? = nil,
        inward: String? = nil,
        name: String? = nil,
        outward: String? = nil,
        self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueLinkType {
        try await self.contract.issueLinkType.update(
            issueLinkTypeId: self.issueLinkTypeId,
            AtlassianJiraContracts2.IssueLinkType.Request.Update(id: id, inward: inward, name: name, outward: outward, self: _self)
        )
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.issueLinkType.delete(issueLinkTypeId: self.issueLinkTypeId) }
}
