import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowChangeSummary: Hashable, Sendable, JSON.Coded {
        @Named("fromVersion")
        public var fromVersion: Int64?
        public var summary: String?
        @Named("writtenAt")
        public var writtenAt: String?

        public init(fromVersion: Int64? = nil, summary: String? = nil, writtenAt: String? = nil) {
            self.fromVersion = fromVersion
            self.summary = summary
            self.writtenAt = writtenAt
        }
    }
}
