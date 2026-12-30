import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldContextDefaultValueLabels: Hashable, Sendable, JSON.Coded {
        @Named("contextId")
        public var contextId: String
        public var labels: [String]
        public var type: String

        public init(contextId: String, labels: [String], type: String) {
            self.contextId = contextId
            self.labels = labels
            self.type = type
        }
    }
}
