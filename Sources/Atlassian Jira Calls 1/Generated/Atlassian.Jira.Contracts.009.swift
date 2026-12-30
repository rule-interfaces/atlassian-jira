import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct AnnouncementBanner: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var announcementBanner: Atlassian.Jira.Path.AnnouncementBanner { .init(contract: contract) }
}

extension Atlassian.Jira.Path.AnnouncementBanner {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AnnouncementBannerConfiguration { try await self.contract.announcementBanner.get() }

    public func set(isDismissible: Bool? = nil, isEnabled: Bool? = nil, message: String? = nil, visibility: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.announcementBanner.set(
            AtlassianJiraContracts1.AnnouncementBanner.Request.Set(isDismissible: isDismissible, isEnabled: isEnabled, message: message, visibility: visibility)
        )
    }
}
