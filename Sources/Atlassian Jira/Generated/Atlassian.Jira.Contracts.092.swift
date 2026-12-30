public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986

extension Atlassian.Jira.Path {
    public struct FilterStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: Int64
    }
}

extension Atlassian.Jira.Path {
    public func filter(_ id: Int64) -> Atlassian.Jira.Path.FilterStep { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.FilterStep {
    public func get(expand: String? = nil, overrideSharePermissions: Bool? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Filter {
        try await self.contract.filter.get(id: self.id, AtlassianJiraContracts2.Filter.Request.GetQuery(expand: expand, overrideSharePermissions: overrideSharePermissions))
    }

    public func update(
        name: String,
        expand: String? = nil,
        overrideSharePermissions: Bool? = nil,
        approximateLastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        editPermissions: [Atlassian.Jira.SharePermission]? = nil,
        favourite: Bool? = nil,
        favouritedCount: Int64? = nil,
        id: String? = nil,
        jql: String? = nil,
        owner: Atlassian.Jira.User? = nil,
        searchUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        sharePermissions: [Atlassian.Jira.SharePermission]? = nil,
        sharedUsers: Atlassian.Jira.UserList? = nil,
        subscriptions: Atlassian.Jira.FilterSubscriptionsList? = nil,
        viewUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Filter {
        try await self.contract.filter.update(
            id: self.id,
            AtlassianJiraContracts2.Filter.Request.UpdateQuery(expand: expand, overrideSharePermissions: overrideSharePermissions),
            AtlassianJiraContracts2.Filter.Request.Update(
                name: name,
                approximateLastUsed: approximateLastUsed,
                description: description,
                editPermissions: editPermissions,
                favourite: favourite,
                favouritedCount: favouritedCount,
                id: id,
                jql: jql,
                owner: owner,
                searchUrl: searchUrl,
                self: _self,
                sharePermissions: sharePermissions,
                sharedUsers: sharedUsers,
                subscriptions: subscriptions,
                viewUrl: viewUrl
            )
        )
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.filter.delete(id: self.id) }
}
