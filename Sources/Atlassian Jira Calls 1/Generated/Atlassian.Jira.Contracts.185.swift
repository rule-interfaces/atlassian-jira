import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply

extension Atlassian.Jira.Path {
    public struct Priorityscheme: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var priorityscheme: Atlassian.Jira.Path.Priorityscheme { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Priorityscheme {
    public func list(
        startAt: String? = nil,
        maxResults: String? = nil,
        priorityId: [Int64]? = nil,
        schemeId: [Int64]? = nil,
        schemeName: String? = nil,
        onlyDefault: Bool? = nil,
        orderBy: String? = nil,
        expand: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PrioritySchemeWithPaginatedPrioritiesAndProjectsPage {
        try await self.contract.priorityscheme.list(
            AtlassianJiraContracts3.Priorityscheme.Request.ListQuery(
                startAt: startAt,
                maxResults: maxResults,
                priorityId: priorityId,
                schemeId: schemeId,
                schemeName: schemeName,
                onlyDefault: onlyDefault,
                orderBy: orderBy,
                expand: expand
            )
        )
    }

    public func create(
        defaultPriorityId: Int64,
        name: String,
        priorityIds: [Int64],
        description: String? = nil,
        mappings: Atlassian.Jira.PriorityMapping? = nil,
        projectIds: [Int64]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PrioritySchemeId {
        try await self.contract.priorityscheme.create(
            AtlassianJiraContracts3.Priorityscheme.Request.Create(
                defaultPriorityId: defaultPriorityId,
                name: name,
                priorityIds: priorityIds,
                description: description,
                mappings: mappings,
                projectIds: projectIds
            )
        ).body
    }

    public func createReply(
        defaultPriorityId: Int64,
        name: String,
        priorityIds: [Int64],
        description: String? = nil,
        mappings: Atlassian.Jira.PriorityMapping? = nil,
        projectIds: [Int64]? = nil
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.PrioritySchemeId> {
        try await self.contract.priorityscheme.create(
            AtlassianJiraContracts3.Priorityscheme.Request.Create(
                defaultPriorityId: defaultPriorityId,
                name: name,
                priorityIds: priorityIds,
                description: description,
                mappings: mappings,
                projectIds: projectIds
            )
        )
    }
}
