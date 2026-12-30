public import Atlassian_Jira_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts1.Auditing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Record: Record.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts1.Auditing.Record.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AuditRecords
        }
    }
}

extension AtlassianJiraContracts1.Auditing.Record: HTTP.Interface {}

extension AtlassianJiraContracts1.Auditing.Record.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/auditing/record"
        HTTP.Query.form(AtlassianJiraContracts1.Auditing.Record.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.Auditing.Record {
    public enum Request {}
}

extension AtlassianJiraContracts1.Auditing.Record.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int32?
        public var limit: Int32?
        public var filter: String?
        public var from: String?
        public var to: String?

        public init(offset: Int32? = nil, limit: Int32? = nil, filter: String? = nil, from: String? = nil, to: String? = nil) {
            self.offset = offset
            self.limit = limit
            self.filter = filter
            self.from = from
            self.to = to
        }
    }
}
