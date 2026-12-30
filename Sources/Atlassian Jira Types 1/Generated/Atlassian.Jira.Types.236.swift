import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoCompleteSuggestion: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var value: String?

        public init(displayName: String? = nil, value: String? = nil) {
            self.displayName = displayName
            self.value = value
        }
    }
}
