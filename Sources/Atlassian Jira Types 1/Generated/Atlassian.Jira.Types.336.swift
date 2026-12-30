import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentSessionPendingQuestion: Hashable, Sendable, JSON.Coded {
        @Named("allowFreeText")
        public var allowFreeText: Bool?
        @Named("allowMultiple")
        public var allowMultiple: Bool?
        public var id: String?
        public var options: [Atlassian.Jira.AgentSessionQuestionOption]?
        public var prompt: String?

        public init(allowFreeText: Bool? = nil, allowMultiple: Bool? = nil, id: String? = nil, options: [Atlassian.Jira.AgentSessionQuestionOption]? = nil, prompt: String? = nil) {
            self.allowFreeText = allowFreeText
            self.allowMultiple = allowMultiple
            self.id = id
            self.options = options
            self.prompt = prompt
        }
    }
}
