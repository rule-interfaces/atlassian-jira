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
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Field: Field.Interface, Sendable {
        public protocol Interface {
            func update(
                _ headers: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Field.Request.UpdateHeaders,
                _ request: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Field.Request.Update
            ) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Field: HTTP.Interface {}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Field.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/atlassian-connect/1/migration/field"
        HTTP.Header.record(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Field.Request.UpdateHeaders.self)
        HTTP.Body.json(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Field.Request.Update.self)
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Field {
    public enum Request {}
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Field.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var atlassianTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(atlassianTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.atlassianTransferId = atlassianTransferId
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Field.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("updateValueList")
        public var updateValueList: [Atlassian.Jira.ConnectCustomFieldValue]?

        public init(updateValueList: [Atlassian.Jira.ConnectCustomFieldValue]? = nil) {
            self.updateValueList = updateValueList
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Field.Request.UpdateHeaders {
    public static var names: [String] { ["Atlassian-Transfer-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(atlassianTransferId: values.atlassianTransferId)
    }

    public var values: Values { .init(atlassianTransferId: atlassianTransferId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Field.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Atlassian-Transfer-Id")
        public var atlassianTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(atlassianTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.atlassianTransferId = atlassianTransferId
        }
    }
}
