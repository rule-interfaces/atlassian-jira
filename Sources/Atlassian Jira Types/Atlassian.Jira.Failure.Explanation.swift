public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        @Named("errorMessages")
        public var messages: [String]?
        @Named("errors")
        public var fields: [String: String]?
        public var message: String?

        public init(messages: [String]? = nil, fields: [String: String]? = nil, message: String? = nil) {
            self.messages = messages
            self.fields = fields
            self.message = message
        }
    }
}
