public import Atlassian_Jira_Types
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Redact: Redact.Interface, Sendable {
        public protocol Interface {
            var status: AtlassianJiraContracts3.Redact.Status { get }
            func create(_ request: AtlassianJiraContracts3.Redact.Request.Create) async throws(Atlassian.Jira.Failure) -> Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        }
    }
}

extension AtlassianJiraContracts3.Redact: HTTP.Interface {}

extension AtlassianJiraContracts3.Redact.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/redact"
        HTTP.Body.json(AtlassianJiraContracts3.Redact.Request.Create.self)
    }
}

extension AtlassianJiraContracts3.Redact {
    public enum Request {}
}

extension AtlassianJiraContracts3.Redact.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var redactions: [Atlassian.Jira.SingleRedactionRequest]?

        public init(redactions: [Atlassian.Jira.SingleRedactionRequest]? = nil) {
            self.redactions = redactions
        }
    }
}
