import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardGadget: Hashable, Sendable, JSON.Coded {
        public var color: Atlassian.Jira.DashboardGadget.Color
        public var id: Int64
        public var position: Atlassian.Jira.DashboardGadgetPosition
        public var title: String
        @Named("moduleKey")
        public var moduleKey: String?
        public var uri: String?

        public init(color: Atlassian.Jira.DashboardGadget.Color, id: Int64, position: Atlassian.Jira.DashboardGadgetPosition, title: String, moduleKey: String? = nil, uri: String? = nil) {
            self.color = color
            self.id = id
            self.position = position
            self.title = title
            self.moduleKey = moduleKey
            self.uri = uri
        }
    }
}

extension Atlassian.Jira.DashboardGadget.Color {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "blue": .blue
            case "red": .red
            case "yellow": .yellow
            case "green": .green
            case "cyan": .cyan
            case "purple": .purple
            case "gray": .gray
            case "white": .white
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blue: "blue"
        case .red: "red"
        case .yellow: "yellow"
        case .green: "green"
        case .cyan: "cyan"
        case .purple: "purple"
        case .gray: "gray"
        case .white: "white"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.DashboardGadget {
    public enum Color: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blue
        case red
        case yellow
        case green
        case cyan
        case purple
        case gray
        case white
        case other(String)
    }
}
