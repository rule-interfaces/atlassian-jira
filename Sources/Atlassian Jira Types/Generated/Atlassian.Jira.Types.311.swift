public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoardPayload: Hashable, Sendable, JSON.Coded {
        @Named("boardFilterJQL")
        public var boardFilterJql: String?
        @Named("cardColorStrategy")
        public var cardColorStrategy: Atlassian.Jira.BoardPayload.CardColorStrategy?
        @Named("cardLayout")
        public var cardLayout: Atlassian.Jira.CardLayout?
        @Named("cardLayouts")
        public var cardLayouts: [Atlassian.Jira.CardLayoutField]?
        public var columns: [Atlassian.Jira.BoardColumnPayload]?
        @Named("enableCardCover")
        public var enableCardCover: Bool?
        public var features: [Atlassian.Jira.BoardFeaturePayload]?
        public var name: String?
        public var pcri: String?
        @Named("quickFilters")
        public var quickFilters: [Atlassian.Jira.QuickFilterPayload]?
        @Named("supportsSprint")
        public var supportsSprint: Bool?
        public var swimlanes: Atlassian.Jira.SwimlanesPayload?
        @Named("workingDaysConfig")
        public var workingDaysConfig: Atlassian.Jira.WorkingDaysConfig?

        public init(
            boardFilterJql: String? = nil,
            cardColorStrategy: Atlassian.Jira.BoardPayload.CardColorStrategy? = nil,
            cardLayout: Atlassian.Jira.CardLayout? = nil,
            cardLayouts: [Atlassian.Jira.CardLayoutField]? = nil,
            columns: [Atlassian.Jira.BoardColumnPayload]? = nil,
            enableCardCover: Bool? = nil,
            features: [Atlassian.Jira.BoardFeaturePayload]? = nil,
            name: String? = nil,
            pcri: String? = nil,
            quickFilters: [Atlassian.Jira.QuickFilterPayload]? = nil,
            supportsSprint: Bool? = nil,
            swimlanes: Atlassian.Jira.SwimlanesPayload? = nil,
            workingDaysConfig: Atlassian.Jira.WorkingDaysConfig? = nil
        ) {
            self.boardFilterJql = boardFilterJql
            self.cardColorStrategy = cardColorStrategy
            self.cardLayout = cardLayout
            self.cardLayouts = cardLayouts
            self.columns = columns
            self.enableCardCover = enableCardCover
            self.features = features
            self.name = name
            self.pcri = pcri
            self.quickFilters = quickFilters
            self.supportsSprint = supportsSprint
            self.swimlanes = swimlanes
            self.workingDaysConfig = workingDaysConfig
        }
    }
}

extension Atlassian.Jira.BoardPayload.CardColorStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ISSUE_TYPE": .issueType
            case "REQUEST_TYPE": .requestType
            case "ASSIGNEE": .assignee
            case "PRIORITY": .priority
            case "NONE": .none
            case "CUSTOM": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .issueType: "ISSUE_TYPE"
        case .requestType: "REQUEST_TYPE"
        case .assignee: "ASSIGNEE"
        case .priority: "PRIORITY"
        case .none: "NONE"
        case .custom: "CUSTOM"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.BoardPayload {
    public enum CardColorStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case issueType
        case requestType
        case assignee
        case priority
        case none
        case custom
        case other(String)
    }
}
