public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Coder
public import IETF_RFC_3986

extension Atlassian.Jira.Path {
    public struct ComponentStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: String
    }
}

extension Atlassian.Jira.Path {
    public func component(_ id: String) -> Atlassian.Jira.Path.ComponentStep { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.ComponentStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectComponent { try await self.contract.component.get(id: self.id) }

    public func update(
        ari: String? = nil,
        assignee: Atlassian.Jira.User? = nil,
        assigneeType: AtlassianJiraContracts1.Component.Request.Update.AssigneeType? = nil,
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
        realAssigneeType: AtlassianJiraContracts1.Component.Request.Update.RealAssigneeType? = nil,
        self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectComponent {
        try await self.contract.component.update(
            id: self.id,
            AtlassianJiraContracts1.Component.Request.Update(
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

    public func delete(moveIssuesTo: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.component.delete(id: self.id, AtlassianJiraContracts1.Component.Request.DeleteQuery(moveIssuesTo: moveIssuesTo))
    }
}
