public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts1.Field.Context.Option {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Move: Move.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(fieldId: String, contextId: Int64, _ request: AtlassianJiraContracts1.Field.Context.Option.Move.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Field.Context.Option.Move: HTTP.Interface {}

extension AtlassianJiraContracts1.Field.Context.Option.Move.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/field"
        \.fieldId
        "context"
        \.contextId
        "option/move"
        HTTP.Body.json(AtlassianJiraContracts1.Field.Context.Option.Move.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts1.Field.Context.Option.Move {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.Field.Context.Option.Move.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("customFieldOptionIds")
        public var customFieldOptionIds: [String]
        public var after: String?
        public var position: AtlassianJiraContracts1.Field.Context.Option.Move.RequestValues.CallAsFunction.Position?

        public init(customFieldOptionIds: [String], after: String? = nil, position: AtlassianJiraContracts1.Field.Context.Option.Move.RequestValues.CallAsFunction.Position? = nil) {
            self.customFieldOptionIds = customFieldOptionIds
            self.after = after
            self.position = position
        }
    }
}

extension AtlassianJiraContracts1.Field.Context.Option.Move.RequestValues.CallAsFunction.Position {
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

extension AtlassianJiraContracts1.Field.Context.Option.Move.RequestValues.CallAsFunction {
    public enum Position: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case first
        case last
        case other(String)
    }
}
