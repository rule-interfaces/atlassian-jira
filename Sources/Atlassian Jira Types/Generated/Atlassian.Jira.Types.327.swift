public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkingDaysConfig: Hashable, Sendable, JSON.Coded {
        public var friday: Bool?
        public var id: Int64?
        public var monday: Bool?
        @Named("nonWorkingDays")
        public var nonWorkingDays: [Atlassian.Jira.NonWorkingDay]?
        public var saturday: Bool?
        public var sunday: Bool?
        public var thursday: Bool?
        @Named("timezoneId")
        public var timezoneId: String?
        public var tuesday: Bool?
        public var wednesday: Bool?

        public init(
            friday: Bool? = nil,
            id: Int64? = nil,
            monday: Bool? = nil,
            nonWorkingDays: [Atlassian.Jira.NonWorkingDay]? = nil,
            saturday: Bool? = nil,
            sunday: Bool? = nil,
            thursday: Bool? = nil,
            timezoneId: String? = nil,
            tuesday: Bool? = nil,
            wednesday: Bool? = nil
        ) {
            self.friday = friday
            self.id = id
            self.monday = monday
            self.nonWorkingDays = nonWorkingDays
            self.saturday = saturday
            self.sunday = sunday
            self.thursday = thursday
            self.timezoneId = timezoneId
            self.tuesday = tuesday
            self.wednesday = wednesday
        }
    }
}
