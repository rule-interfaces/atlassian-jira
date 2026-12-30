public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueFloatPayload: Hashable, Sendable, JSON.Coded {
        public var number: Double
        public let type: Atlassian.Jira.IssueTypeDefaultValueFloatPayload.TypeValue

        public init(number: Double) {
            self.number = number
            self.type = .float
        }

        private init(number: Double, type: Atlassian.Jira.IssueTypeDefaultValueFloatPayload.TypeValue) {
            self.number = number
            self.type = type
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueFloatPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueFloatPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case float
    }
}
