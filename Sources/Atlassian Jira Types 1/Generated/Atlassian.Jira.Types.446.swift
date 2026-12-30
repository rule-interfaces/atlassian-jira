import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NonWorkingDay: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        @Named("iso8601Date")
        public var iso8601Date: String?

        public init(id: Int64? = nil, iso8601Date: String? = nil) {
            self.id = id
            self.iso8601Date = iso8601Date
        }
    }
}
