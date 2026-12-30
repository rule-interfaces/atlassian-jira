import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangedWorklog: Hashable, Sendable, JSON.Coded {
        public var properties: [Atlassian.Jira.EntityProperty]?
        @Named("updatedTime")
        public var updatedTime: Int64?
        @Named("worklogId")
        public var worklogId: Int64?

        public init(properties: [Atlassian.Jira.EntityProperty]? = nil, updatedTime: Int64? = nil, worklogId: Int64? = nil) {
            self.properties = properties
            self.updatedTime = updatedTime
            self.worklogId = worklogId
        }
    }
}
