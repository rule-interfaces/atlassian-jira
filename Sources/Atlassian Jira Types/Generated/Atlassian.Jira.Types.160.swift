public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("iconUrl")
        public var iconUrl: String?
        public var id: String?
        public var name: String?
        public var scope: Atlassian.Jira.Scope?
        public var `self`: String?
        @Named("statusCategory")
        public var statusCategory: Atlassian.Jira.StatusCategory?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            description: String? = nil,
            iconUrl: String? = nil,
            id: String? = nil,
            name: String? = nil,
            scope: Atlassian.Jira.Scope? = nil,
            self _self: String? = nil,
            statusCategory: Atlassian.Jira.StatusCategory? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.description = description
            self.iconUrl = iconUrl
            self.id = id
            self.name = name
            self.scope = scope
            self.`self` = _self
            self.statusCategory = statusCategory
            self.additional = additional
        }
    }
}
