import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
public import IETF_RFC_3986

extension Atlassian.Jira.Path {
    public struct IssueLinkType: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var issueLinkType: Atlassian.Jira.Path.IssueLinkType { .init(contract: contract) }
}

extension Atlassian.Jira.Path.IssueLinkType {
    public func list() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueLinkTypes { try await self.contract.issueLinkType.list() }

    public func create(
        id: String? = nil,
        inward: String? = nil,
        name: String? = nil,
        outward: String? = nil,
        self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueLinkType {
        try await self.contract.issueLinkType.create(AtlassianJiraContracts2.IssueLinkType.Request.Create(id: id, inward: inward, name: name, outward: outward, self: _self))
    }
}
