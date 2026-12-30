import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986

extension Atlassian.Jira.Path {
    public struct Filter: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var filter: Atlassian.Jira.Path.Filter { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Filter {
    public func create(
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
        try await self.contract.filter.create(
            AtlassianJiraContracts2.Filter.Request.CreateQuery(expand: expand, overrideSharePermissions: overrideSharePermissions),
            AtlassianJiraContracts2.Filter.Request.Create(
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
}
