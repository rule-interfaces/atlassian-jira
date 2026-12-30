public import Atlassian_Jira_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow.Rule {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ headers: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow.Rule.Search.RequestValues.CallAsFunctionHeaders,
                _ request: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow.Rule.Search.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowRulesSearchDetails
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow.Rule.Search: HTTP.Interface {}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow.Rule.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/atlassian-connect/1/migration/workflow/rule/search"
        HTTP.Header.record(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow.Rule.Search.RequestValues.CallAsFunctionHeaders.self)
        HTTP.Body.json(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow.Rule.Search.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow.Rule.Search {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow.Rule.Search.RequestValues {
    public struct CallAsFunctionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var atlassianTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(atlassianTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.atlassianTransferId = atlassianTransferId
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow.Rule.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("ruleIds")
        public var ruleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        @Named("workflowEntityId")
        public var workflowEntityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var expand: String?

        public init(ruleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], workflowEntityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, expand: String? = nil) {
            self.ruleIds = ruleIds
            self.workflowEntityId = workflowEntityId
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow.Rule.Search.RequestValues.CallAsFunctionHeaders {
    public static var names: [String] { ["Atlassian-Transfer-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(atlassianTransferId: values.atlassianTransferId)
    }

    public var values: Values { .init(atlassianTransferId: atlassianTransferId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow.Rule.Search.RequestValues.CallAsFunctionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Atlassian-Transfer-Id")
        public var atlassianTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(atlassianTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.atlassianTransferId = atlassianTransferId
        }
    }
}
