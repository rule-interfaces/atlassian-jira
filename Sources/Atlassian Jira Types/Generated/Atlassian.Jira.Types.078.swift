public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTransition: Hashable, Sendable, JSON.Coded {
        public var expand: String?
        public var fields: [String: Atlassian.Jira.FieldMetadata]?
        @Named("hasScreen")
        public var hasScreen: Bool?
        public var id: String?
        @Named("isAvailable")
        public var isAvailable: Bool?
        @Named("isConditional")
        public var isConditional: Bool?
        @Named("isGlobal")
        public var isGlobal: Bool?
        @Named("isInitial")
        public var isInitial: Bool?
        public var looped: Bool?
        public var name: String?
        public var to: Atlassian.Jira.StatusDetails?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            expand: String? = nil,
            fields: [String: Atlassian.Jira.FieldMetadata]? = nil,
            hasScreen: Bool? = nil,
            id: String? = nil,
            isAvailable: Bool? = nil,
            isConditional: Bool? = nil,
            isGlobal: Bool? = nil,
            isInitial: Bool? = nil,
            looped: Bool? = nil,
            name: String? = nil,
            to: Atlassian.Jira.StatusDetails? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.expand = expand
            self.fields = fields
            self.hasScreen = hasScreen
            self.id = id
            self.isAvailable = isAvailable
            self.isConditional = isConditional
            self.isGlobal = isGlobal
            self.isInitial = isInitial
            self.looped = looped
            self.name = name
            self.to = to
            self.additional = additional
        }
    }
}
