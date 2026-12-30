public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueUpdate: Hashable, Sendable, JSON.Coded {
        @Named("isAnyIssueType")
        public var isAnyIssueType: Bool?
        @Named("issueTypeId")
        public var issueTypeId: String?
        public var operation: Atlassian.Jira.IssueTypeDefaultValueUpdate.Operation?
        public var value: Atlassian.Jira.IssueTypeDefaultValuePayload?

        public init(
            isAnyIssueType: Bool? = nil,
            issueTypeId: String? = nil,
            operation: Atlassian.Jira.IssueTypeDefaultValueUpdate.Operation? = nil,
            value: Atlassian.Jira.IssueTypeDefaultValuePayload? = nil
        ) {
            self.isAnyIssueType = isAnyIssueType
            self.issueTypeId = issueTypeId
            self.operation = operation
            self.value = value
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueUpdate.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "set": .set
            case "removeOverride": .removeOverride
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .set: "set"
        case .removeOverride: "removeOverride"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueUpdate {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case set
        case removeOverride
        case other(String)
    }
}
