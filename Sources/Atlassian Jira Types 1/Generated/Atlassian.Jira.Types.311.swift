import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraRichTextInput: Hashable, Sendable, JSON.Coded {
        @Named("adfValue")
        public var adfValue: JSON?

        public init(adfValue: JSON? = nil) {
            self.adfValue = adfValue
        }
    }
}
