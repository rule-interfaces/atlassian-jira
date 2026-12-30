public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldDetails: Hashable, Sendable, JSON.Coded {
        @Named("clauseNames")
        public var clauseNames: [String]?
        public var custom: Bool?
        public var id: String?
        public var key: String?
        public var name: String?
        public var navigable: Bool?
        public var orderable: Bool?
        public var schema: Atlassian.Jira.JsonType?
        public var scope: Atlassian.Jira.Scope?
        public var searchable: Bool?

        public init(
            clauseNames: [String]? = nil,
            custom: Bool? = nil,
            id: String? = nil,
            key: String? = nil,
            name: String? = nil,
            navigable: Bool? = nil,
            orderable: Bool? = nil,
            schema: Atlassian.Jira.JsonType? = nil,
            scope: Atlassian.Jira.Scope? = nil,
            searchable: Bool? = nil
        ) {
            self.clauseNames = clauseNames
            self.custom = custom
            self.id = id
            self.key = key
            self.name = name
            self.navigable = navigable
            self.orderable = orderable
            self.schema = schema
            self.scope = scope
            self.searchable = searchable
        }
    }
}
