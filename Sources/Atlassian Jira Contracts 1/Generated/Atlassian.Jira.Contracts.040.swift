public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClassificationLevels: ClassificationLevels.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts1.ClassificationLevels.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.DataClassificationLevels
        }
    }
}

extension AtlassianJiraContracts1.ClassificationLevels: HTTP.Interface {}

extension AtlassianJiraContracts1.ClassificationLevels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/classification-levels"
        HTTP.Query.form(AtlassianJiraContracts1.ClassificationLevels.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.ClassificationLevels {
    public enum Request {}
}

extension AtlassianJiraContracts1.ClassificationLevels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: [AtlassianJiraContracts1.ClassificationLevels.Request.ListQuery.Status]?
        @Named("orderBy")
        public var orderBy: String?

        public init(status: [AtlassianJiraContracts1.ClassificationLevels.Request.ListQuery.Status]? = nil, orderBy: String? = nil) {
            self.status = status
            self.orderBy = orderBy
        }
    }
}

extension AtlassianJiraContracts1.ClassificationLevels.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts1.ClassificationLevels.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case published = "PUBLISHED"
        case archived = "ARCHIVED"
        case draft = "DRAFT"
    }
}
