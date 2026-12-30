import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeTrackingConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("defaultUnit")
        public var defaultUnit: Atlassian.Jira.TimeTrackingConfiguration.DefaultUnit
        @Named("timeFormat")
        public var timeFormat: Atlassian.Jira.TimeTrackingConfiguration.TimeFormat
        @Named("workingDaysPerWeek")
        public var workingDaysPerWeek: Double
        @Named("workingHoursPerDay")
        public var workingHoursPerDay: Double

        public init(
            defaultUnit: Atlassian.Jira.TimeTrackingConfiguration.DefaultUnit,
            timeFormat: Atlassian.Jira.TimeTrackingConfiguration.TimeFormat,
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

extension Atlassian.Jira.TimeTrackingConfiguration.DefaultUnit {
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

extension Atlassian.Jira.TimeTrackingConfiguration.TimeFormat {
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

extension Atlassian.Jira.TimeTrackingConfiguration {
    public enum DefaultUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case minute
        case hour
        case day
        case week
        case other(String)
    }
}

extension Atlassian.Jira.TimeTrackingConfiguration {
    public enum TimeFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pretty
        case days
        case hours
        case other(String)
    }
}
