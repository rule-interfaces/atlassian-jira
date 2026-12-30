public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueForgeNumberFieldPayload: Hashable, Sendable, JSON.Coded {
        public var number: Double
        public let type: Atlassian.Jira.IssueTypeDefaultValueForgeNumberFieldPayload.TypeValue

        public init(number: Double) {
            self.number = number
            self.type = .forgeNumber
        }

        private init(number: Double, type: Atlassian.Jira.IssueTypeDefaultValueForgeNumberFieldPayload.TypeValue) {
            self.number = number
            self.type = type
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueForgeNumberFieldPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueForgeNumberFieldPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forgeNumber = "forge.number"
    }
}
