import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        @Named("attachmentsEnabled")
        public var attachmentsEnabled: Bool?
        @Named("issueLinkingEnabled")
        public var issueLinkingEnabled: Bool?
        @Named("subTasksEnabled")
        public var subTasksEnabled: Bool?
        @Named("timeTrackingConfiguration")
        public var timeTrackingConfiguration: Atlassian.Jira.TimeTrackingConfiguration?
        @Named("timeTrackingEnabled")
        public var timeTrackingEnabled: Bool?
        @Named("unassignedIssuesAllowed")
        public var unassignedIssuesAllowed: Bool?
        @Named("votingEnabled")
        public var votingEnabled: Bool?
        @Named("watchingEnabled")
        public var watchingEnabled: Bool?

        public init(
            attachmentsEnabled: Bool? = nil,
            issueLinkingEnabled: Bool? = nil,
            subTasksEnabled: Bool? = nil,
            timeTrackingConfiguration: Atlassian.Jira.TimeTrackingConfiguration? = nil,
            timeTrackingEnabled: Bool? = nil,
            unassignedIssuesAllowed: Bool? = nil,
            votingEnabled: Bool? = nil,
            watchingEnabled: Bool? = nil
        ) {
            self.attachmentsEnabled = attachmentsEnabled
            self.issueLinkingEnabled = issueLinkingEnabled
            self.subTasksEnabled = subTasksEnabled
            self.timeTrackingConfiguration = timeTrackingConfiguration
            self.timeTrackingEnabled = timeTrackingEnabled
            self.unassignedIssuesAllowed = unassignedIssuesAllowed
            self.votingEnabled = votingEnabled
            self.watchingEnabled = watchingEnabled
        }
    }
}
