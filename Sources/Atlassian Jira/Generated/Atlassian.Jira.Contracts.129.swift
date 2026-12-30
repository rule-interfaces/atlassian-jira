public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router

extension Atlassian.Jira.Path {
    public struct IssuetypeStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueTypeId: String
    }
}

extension Atlassian.Jira.Path {
    public func issuetype(_ issueTypeId: String) -> Atlassian.Jira.Path.IssuetypeStep { .init(contract: contract, issueTypeId: issueTypeId) }
}

extension Atlassian.Jira.Path.IssuetypeStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeDetails { try await self.contract.issuetype.get(issueTypeId: self.issueTypeId) }

    public func update(avatarId: Int64? = nil, description: String? = nil, name: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeDetails {
        try await self.contract.issuetype.update(issueTypeId: self.issueTypeId, AtlassianJiraContracts2.Issuetype.Request.Update(avatarId: avatarId, description: description, name: name))
    }

    public func delete(alternativeIssueTypeId: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issuetype.delete(issueTypeId: self.issueTypeId, AtlassianJiraContracts2.Issuetype.Request.DeleteQuery(alternativeIssueTypeId: alternativeIssueTypeId))
    }

    public func loadAvatar(_ query: AtlassianJiraContracts2.Issuetype.Request.LoadAvatarQuery, _ request: HTTP.Body.Media) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Avatar {
        try await self.contract.issuetype.loadAvatar(issueTypeId: self.issueTypeId, query, request)
    }
}
