public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Properties: Properties.Interface, Sendable {
        public protocol Interface {
            func update(
                entityType: String,
                _ headers: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Properties.Request.UpdateHeaders,
                _ request: [Atlassian.Jira.EntityPropertyDetails]
            ) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Properties: HTTP.Interface {}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Properties.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/atlassian-connect/1/migration/properties"
        \.entityType
        HTTP.Header.record(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Properties.Request.UpdateHeaders.self)
        HTTP.Body.json([Atlassian.Jira.EntityPropertyDetails].self)
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Properties {
    public enum Request {}
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Properties.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var atlassianTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(atlassianTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.atlassianTransferId = atlassianTransferId
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Properties.Request.UpdateHeaders {
    public static var names: [String] { ["Atlassian-Transfer-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(atlassianTransferId: values.atlassianTransferId)
    }

    public var values: Values { .init(atlassianTransferId: atlassianTransferId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Properties.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Atlassian-Transfer-Id")
        public var atlassianTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(atlassianTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.atlassianTransferId = atlassianTransferId
        }
    }
}
