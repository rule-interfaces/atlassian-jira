import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraTimeTrackingField: Hashable, Sendable, JSON.Coded {
        @Named("timeRemaining")
        public var timeRemaining: String

        public init(timeRemaining: String) {
            self.timeRemaining = timeRemaining
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraUrlField: Hashable, Sendable, JSON.Coded {
        @Named("fieldId")
        public var fieldId: String
        public var url: String

        public init(fieldId: String, url: String) {
            self.fieldId = fieldId
            self.url = url
        }
    }
}
