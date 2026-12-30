public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JqlQueryField: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("encodedName")
        public var encodedName: String?
        public var property: [Atlassian.Jira.JqlQueryFieldEntityProperty]?

        public init(name: String, encodedName: String? = nil, property: [Atlassian.Jira.JqlQueryFieldEntityProperty]? = nil) {
            self.name = name
            self.encodedName = encodedName
            self.property = property
        }
    }
}
