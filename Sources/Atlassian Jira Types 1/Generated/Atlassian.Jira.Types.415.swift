import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueForgeDateFieldPayload: Hashable, Sendable, JSON.Coded {
        public let type: Atlassian.Jira.IssueTypeDefaultValueForgeDateFieldPayload.TypeValue
        public var date: String?
        @Named("useCurrent")
        public var useCurrent: Bool?

        public init(date: String? = nil, useCurrent: Bool? = nil) {
            self.date = date
            self.useCurrent = useCurrent
            self.type = .forgeDate
        }

        private init(type: Atlassian.Jira.IssueTypeDefaultValueForgeDateFieldPayload.TypeValue, date: String?, useCurrent: Bool?) {
            self.type = type
            self.date = date
            self.useCurrent = useCurrent
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueForgeDateFieldPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueForgeDateFieldPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forgeDate = "forge.date"
    }
}
