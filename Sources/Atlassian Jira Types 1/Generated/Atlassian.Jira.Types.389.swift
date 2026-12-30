import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTransitionStatus: Hashable, Sendable, JSON.Coded {
        @Named("statusId")
        public var statusId: Int32?
        @Named("statusName")
        public var statusName: String?

        public init(statusId: Int32? = nil, statusName: String? = nil) {
            self.statusId = statusId
            self.statusName = statusName
        }
    }
}
