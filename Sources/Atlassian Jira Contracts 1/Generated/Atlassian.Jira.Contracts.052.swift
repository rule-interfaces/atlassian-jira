public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts1.Configuration.Timetracking {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Options: Options.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TimeTrackingConfiguration
            func set(_ request: AtlassianJiraContracts1.Configuration.Timetracking.Options.Request.Set) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TimeTrackingConfiguration
        }
    }
}

extension AtlassianJiraContracts1.Configuration.Timetracking.Options: HTTP.Interface {}

extension AtlassianJiraContracts1.Configuration.Timetracking.Options.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/configuration/timetracking/options"
    }
}

extension AtlassianJiraContracts1.Configuration.Timetracking.Options.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/configuration/timetracking/options"
        HTTP.Body.json(AtlassianJiraContracts1.Configuration.Timetracking.Options.Request.Set.self)
    }
}

extension AtlassianJiraContracts1.Configuration.Timetracking.Options {
    public enum Request {}
}

extension AtlassianJiraContracts1.Configuration.Timetracking.Options.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        @Named("defaultUnit")
        public var defaultUnit: AtlassianJiraContracts1.Configuration.Timetracking.Options.Request.Set.DefaultUnit
        @Named("timeFormat")
        public var timeFormat: AtlassianJiraContracts1.Configuration.Timetracking.Options.Request.Set.TimeFormat
        @Named("workingDaysPerWeek")
        public var workingDaysPerWeek: Double
        @Named("workingHoursPerDay")
        public var workingHoursPerDay: Double

        public init(
            defaultUnit: AtlassianJiraContracts1.Configuration.Timetracking.Options.Request.Set.DefaultUnit,
            timeFormat: AtlassianJiraContracts1.Configuration.Timetracking.Options.Request.Set.TimeFormat,
            workingDaysPerWeek: Double,
            workingHoursPerDay: Double
        ) {
            self.defaultUnit = defaultUnit
            self.timeFormat = timeFormat
            self.workingDaysPerWeek = workingDaysPerWeek
            self.workingHoursPerDay = workingHoursPerDay
        }
    }
}

extension AtlassianJiraContracts1.Configuration.Timetracking.Options.Request.Set.DefaultUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "minute": .minute
            case "hour": .hour
            case "day": .day
            case "week": .week
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .minute: "minute"
        case .hour: "hour"
        case .day: "day"
        case .week: "week"
        case .other(let value): value
        }
    }
}

extension AtlassianJiraContracts1.Configuration.Timetracking.Options.Request.Set.TimeFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pretty": .pretty
            case "days": .days
            case "hours": .hours
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pretty: "pretty"
        case .days: "days"
        case .hours: "hours"
        case .other(let value): value
        }
    }
}

extension AtlassianJiraContracts1.Configuration.Timetracking.Options.Request.Set {
    public enum DefaultUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case minute
        case hour
        case day
        case week
        case other(String)
    }
}

extension AtlassianJiraContracts1.Configuration.Timetracking.Options.Request.Set {
    public enum TimeFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pretty
        case days
        case hours
        case other(String)
    }
}
