import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Auditing {
    public struct Record: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Auditing {
    public var record: Atlassian.Jira.Path.Auditing.Record { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Auditing.Record {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(offset: Int32? = nil, limit: Int32? = nil, filter: String? = nil, from: String? = nil, to: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AuditRecords {
        try await self.contract.auditing.record.list(AtlassianJiraContracts1.Auditing.Record.Request.ListQuery(offset: offset, limit: limit, filter: filter, from: from, to: to))
    }
}
