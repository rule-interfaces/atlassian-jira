public import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import JSON

extension Atlassian.Jira.Path {
    public struct Priority: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var priority: Atlassian.Jira.Path.Priority { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Priority {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.Priority] { try await self.contract.priority.list() }

    public func create(
        name: String,
        statusColor: String,
        avatarId: Int64? = nil,
        description: String? = nil,
        iconUrl: AtlassianJiraContracts3.Priority.Request.Create.IconUrl? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PriorityId {
        try await self.contract.priority.create(
            AtlassianJiraContracts3.Priority.Request.Create(name: name, statusColor: statusColor, avatarId: avatarId, description: description, iconUrl: iconUrl, additional: additional)
        )
    }
}
