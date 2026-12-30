import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueSingleOptionPayload: Hashable, Sendable, JSON.Coded {
        @Named("optionId")
        public var optionId: String
        public let type: Atlassian.Jira.IssueTypeDefaultValueSingleOptionPayload.TypeValue

        public init(optionId: String) {
            self.optionId = optionId
            self.type = .optionSingle
        }

        private init(optionId: String, type: Atlassian.Jira.IssueTypeDefaultValueSingleOptionPayload.TypeValue) {
            self.optionId = optionId
            self.type = type
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueSingleOptionPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueSingleOptionPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case optionSingle = "option.single"
    }
}
