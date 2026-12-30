import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueCascadingOptionPayload: Hashable, Sendable, JSON.Coded {
        @Named("optionId")
        public var optionId: String
        public let type: Atlassian.Jira.IssueTypeDefaultValueCascadingOptionPayload.TypeValue
        @Named("cascadingOptionId")
        public var cascadingOptionId: String?

        public init(optionId: String, cascadingOptionId: String? = nil) {
            self.optionId = optionId
            self.cascadingOptionId = cascadingOptionId
            self.type = .optionCascading
        }

        private init(optionId: String, type: Atlassian.Jira.IssueTypeDefaultValueCascadingOptionPayload.TypeValue, cascadingOptionId: String?) {
            self.optionId = optionId
            self.type = type
            self.cascadingOptionId = cascadingOptionId
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueCascadingOptionPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueCascadingOptionPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case optionCascading = "option.cascading"
    }
}
