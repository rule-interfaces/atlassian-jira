public import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Configuration.Timetracking {
    public struct Options: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Configuration.Timetracking {
    public var options: Atlassian.Jira.Path.Configuration.Timetracking.Options { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Configuration.Timetracking.Options {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TimeTrackingConfiguration { try await self.contract.configuration.timetracking.options.get() }

    public func set(
        defaultUnit: AtlassianJiraContracts1.Configuration.Timetracking.Options.Request.Set.DefaultUnit,
        timeFormat: AtlassianJiraContracts1.Configuration.Timetracking.Options.Request.Set.TimeFormat,
        workingDaysPerWeek: Double,
        workingHoursPerDay: Double
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TimeTrackingConfiguration {
        try await self.contract.configuration.timetracking.options.set(
            AtlassianJiraContracts1.Configuration.Timetracking.Options.Request.Set(
                defaultUnit: defaultUnit,
                timeFormat: timeFormat,
                workingDaysPerWeek: workingDaysPerWeek,
                workingHoursPerDay: workingHoursPerDay
            )
        )
    }
}
