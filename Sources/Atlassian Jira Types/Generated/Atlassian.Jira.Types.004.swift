public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditRecords: Hashable, Sendable, JSON.Coded {
        public var limit: Int32?
        public var offset: Int32?
        public var records: [Atlassian.Jira.AuditRecord]?
        public var total: Int64?

        public init(limit: Int32? = nil, offset: Int32? = nil, records: [Atlassian.Jira.AuditRecord]? = nil, total: Int64? = nil) {
            self.limit = limit
            self.offset = offset
            self.records = records
            self.total = total
        }
    }
}
