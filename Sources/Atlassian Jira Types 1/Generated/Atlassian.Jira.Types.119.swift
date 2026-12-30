import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VersionIssuesStatus: Hashable, Sendable, JSON.Coded {
        public var done: Int64?
        @Named("inProgress")
        public var inProgress: Int64?
        @Named("toDo")
        public var toDo: Int64?
        public var unmapped: Int64?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(done: Int64? = nil, inProgress: Int64? = nil, toDo: Int64? = nil, unmapped: Int64? = nil, additional: [String: JSON] = [:]) {
            self.done = done
            self.inProgress = inProgress
            self.toDo = toDo
            self.unmapped = unmapped
            self.additional = additional
        }
    }
}
