public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowPayload: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("loopedTransitionContainerLayout")
        public var loopedTransitionContainerLayout: Atlassian.Jira.WorkflowStatusLayoutPayload?
        public var name: String?
        @Named("onConflict")
        public var onConflict: Atlassian.Jira.WorkflowPayload.OnConflict?
        public var pcri: String?
        @Named("startPointLayout")
        public var startPointLayout: Atlassian.Jira.WorkflowStatusLayoutPayload?
        public var statuses: [Atlassian.Jira.WorkflowStatusPayload]?
        public var transitions: [Atlassian.Jira.TransitionPayload]?

        public init(
            description: String? = nil,
            loopedTransitionContainerLayout: Atlassian.Jira.WorkflowStatusLayoutPayload? = nil,
            name: String? = nil,
            onConflict: Atlassian.Jira.WorkflowPayload.OnConflict? = nil,
            pcri: String? = nil,
            startPointLayout: Atlassian.Jira.WorkflowStatusLayoutPayload? = nil,
            statuses: [Atlassian.Jira.WorkflowStatusPayload]? = nil,
            transitions: [Atlassian.Jira.TransitionPayload]? = nil
        ) {
            self.description = description
            self.loopedTransitionContainerLayout = loopedTransitionContainerLayout
            self.name = name
            self.onConflict = onConflict
            self.pcri = pcri
            self.startPointLayout = startPointLayout
            self.statuses = statuses
            self.transitions = transitions
        }
    }
}

extension Atlassian.Jira.WorkflowPayload.OnConflict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FAIL": .fail
            case "USE": .use
            case "NEW": .new
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fail: "FAIL"
        case .use: "USE"
        case .new: "NEW"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.WorkflowPayload {
    public enum OnConflict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case use
        case new
        case other(String)
    }
}
