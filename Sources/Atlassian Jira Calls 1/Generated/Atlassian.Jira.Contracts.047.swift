public import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
public import IETF_RFC_3986

extension Atlassian.Jira.Path {
    public struct Component: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var component: Atlassian.Jira.Path.Component { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Component {
    public func list(
        projectIdsOrKeys: [String]? = nil,
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        orderBy: String? = nil,
        query: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ComponentPage {
        try await self.contract.component.list(
            AtlassianJiraContracts1.Component.Request.ListQuery(projectIdsOrKeys: projectIdsOrKeys, startAt: startAt, maxResults: maxResults, orderBy: orderBy, query: query)
        )
    }

    public func create(
        ari: String? = nil,
        assignee: Atlassian.Jira.User? = nil,
        assigneeType: AtlassianJiraContracts1.Component.Request.Create.AssigneeType? = nil,
        description: String? = nil,
        id: String? = nil,
        isAssigneeTypeValid: Bool? = nil,
        lead: Atlassian.Jira.User? = nil,
        leadAccountId: String? = nil,
        leadUserName: String? = nil,
        metadata: [String: String]? = nil,
        name: String? = nil,
        project: String? = nil,
        projectId: Int64? = nil,
        realAssignee: Atlassian.Jira.User? = nil,
        realAssigneeType: AtlassianJiraContracts1.Component.Request.Create.RealAssigneeType? = nil,
        self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectComponent {
        try await self.contract.component.create(
            AtlassianJiraContracts1.Component.Request.Create(
                ari: ari,
                assignee: assignee,
                assigneeType: assigneeType,
                description: description,
                id: id,
                isAssigneeTypeValid: isAssigneeTypeValid,
                lead: lead,
                leadAccountId: leadAccountId,
                leadUserName: leadUserName,
                metadata: metadata,
                name: name,
                project: project,
                projectId: projectId,
                realAssignee: realAssignee,
                realAssigneeType: realAssigneeType,
                self: _self
            )
        )
    }
}
