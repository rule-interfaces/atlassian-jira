import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusMapping: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeId")
        public var issueTypeId: String
        @Named("newStatusId")
        public var newStatusId: String
        @Named("statusId")
        public var statusId: String

        public init(issueTypeId: String, newStatusId: String, statusId: String) {
            self.issueTypeId = issueTypeId
            self.newStatusId = newStatusId
            self.statusId = statusId
        }
    }
}
