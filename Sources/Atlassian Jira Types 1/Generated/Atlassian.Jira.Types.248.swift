public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTeamResponseForPage: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Atlassian.Jira.GetTeamResponseForPage.TypeValue
        public var name: String?

        public init(id: String, type: Atlassian.Jira.GetTeamResponseForPage.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension Atlassian.Jira.GetTeamResponseForPage.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PlanOnly": .planOnly
            case "Atlassian": .atlassian
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .planOnly: "PlanOnly"
        case .atlassian: "Atlassian"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.GetTeamResponseForPage {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case planOnly
        case atlassian
        case other(String)
    }
}
