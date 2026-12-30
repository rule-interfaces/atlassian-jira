public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Issuetypescheme.Issuetype {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Move: Move.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(issueTypeSchemeId: Int64, _ request: AtlassianJiraContracts2.Issuetypescheme.Issuetype.Move.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Issuetypescheme.Issuetype.Move: HTTP.Interface {}

extension AtlassianJiraContracts2.Issuetypescheme.Issuetype.Move.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issuetypescheme"
        \.issueTypeSchemeId
        "issuetype/move"
        HTTP.Body.json(AtlassianJiraContracts2.Issuetypescheme.Issuetype.Move.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts2.Issuetypescheme.Issuetype.Move {
    public enum RequestValues {}
}

extension AtlassianJiraContracts2.Issuetypescheme.Issuetype.Move.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeIds")
        public var issueTypeIds: [String]
        public var after: String?
        public var position: AtlassianJiraContracts2.Issuetypescheme.Issuetype.Move.RequestValues.CallAsFunction.Position?

        public init(issueTypeIds: [String], after: String? = nil, position: AtlassianJiraContracts2.Issuetypescheme.Issuetype.Move.RequestValues.CallAsFunction.Position? = nil) {
            self.issueTypeIds = issueTypeIds
            self.after = after
            self.position = position
        }
    }
}

extension AtlassianJiraContracts2.Issuetypescheme.Issuetype.Move.RequestValues.CallAsFunction.Position {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "First": .first
            case "Last": .last
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .first: "First"
        case .last: "Last"
        case .other(let value): value
        }
    }
}

extension AtlassianJiraContracts2.Issuetypescheme.Issuetype.Move.RequestValues.CallAsFunction {
    public enum Position: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case first
        case last
        case other(String)
    }
}
