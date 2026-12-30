import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateRangeFilterRequest: Hashable, Sendable, JSON.Coded {
        @Named("dateAfter")
        public var dateAfter: String
        @Named("dateBefore")
        public var dateBefore: String

        public init(dateAfter: String, dateBefore: String) {
            self.dateAfter = dateAfter
            self.dateBefore = dateBefore
        }
    }
}
