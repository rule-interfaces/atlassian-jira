import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply

extension Atlassian.Jira.Path.Configuration {
    public struct Timetracking: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Configuration {
    public var timetracking: Atlassian.Jira.Path.Configuration.Timetracking { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Configuration.Timetracking {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TimeTrackingProvider? { try await self.contract.configuration.timetracking.get().body }

    public func set(key: String, name: String? = nil, url: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.configuration.timetracking.set(AtlassianJiraContracts1.Configuration.Timetracking.Request.Set(key: key, name: name, url: url))
    }

    public func getReply() async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TimeTrackingProvider?> {
        try await self.contract.configuration.timetracking.get()
    }
}
