import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkEditGetFields: Hashable, Sendable, JSON.Coded {
        @Named("endingBefore")
        public var endingBefore: String?
        public var fields: [Atlassian.Jira.IssueBulkEditField]?
        @Named("startingAfter")
        public var startingAfter: String?

        public init(endingBefore: String? = nil, fields: [Atlassian.Jira.IssueBulkEditField]? = nil, startingAfter: String? = nil) {
            self.endingBefore = endingBefore
            self.fields = fields
            self.startingAfter = startingAfter
        }
    }
}
