import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApprovalConfiguration: Hashable, Sendable, JSON.Coded {
        public var active: Atlassian.Jira.ApprovalConfiguration.Active
        @Named("conditionType")
        public var conditionType: Atlassian.Jira.ApprovalConfiguration.ConditionType
        @Named("conditionValue")
        public var conditionValue: String
        @Named("fieldId")
        public var fieldId: String
        @Named("transitionApproved")
        public var transitionApproved: String
        @Named("transitionRejected")
        public var transitionRejected: String
        public var exclude: [Atlassian.Jira.ApprovalConfiguration.Exclude?]?
        @Named("prePopulatedFieldId")
        public var prePopulatedFieldId: String?

        public init(
            active: Atlassian.Jira.ApprovalConfiguration.Active,
            conditionType: Atlassian.Jira.ApprovalConfiguration.ConditionType,
            conditionValue: String,
            fieldId: String,
            transitionApproved: String,
            transitionRejected: String,
            exclude: [Atlassian.Jira.ApprovalConfiguration.Exclude?]? = nil,
            prePopulatedFieldId: String? = nil
        ) {
            self.active = active
            self.conditionType = conditionType
            self.conditionValue = conditionValue
            self.fieldId = fieldId
            self.transitionApproved = transitionApproved
            self.transitionRejected = transitionRejected
            self.exclude = exclude
            self.prePopulatedFieldId = prePopulatedFieldId
        }
    }
}

extension Atlassian.Jira.ApprovalConfiguration.Active {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.ApprovalConfiguration.ConditionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "number": .number
            case "percent": .percent
            case "numberPerPrincipal": .numberPerPrincipal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .number: "number"
        case .percent: "percent"
        case .numberPerPrincipal: "numberPerPrincipal"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.ApprovalConfiguration.Exclude {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "assignee": .assignee
            case "reporter": .reporter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .assignee: "assignee"
        case .reporter: "reporter"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.ApprovalConfiguration {
    public enum Active: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}

extension Atlassian.Jira.ApprovalConfiguration {
    public enum ConditionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case number
        case percent
        case numberPerPrincipal
        case other(String)
    }
}

extension Atlassian.Jira.ApprovalConfiguration {
    public enum Exclude: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assignee
        case reporter
        case other(String)
    }
}
