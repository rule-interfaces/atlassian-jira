import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldsSchemeItemWorkTypeParameter: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("isRequired")
        public var isRequired: Bool?
        @Named("rendererType")
        public var rendererType: Atlassian.Jira.FieldsSchemeItemWorkTypeParameter.RendererType?
        @Named("workTypeId")
        public var workTypeId: Int64?

        public init(description: String? = nil, isRequired: Bool? = nil, rendererType: Atlassian.Jira.FieldsSchemeItemWorkTypeParameter.RendererType? = nil, workTypeId: Int64? = nil) {
            self.description = description
            self.isRequired = isRequired
            self.rendererType = rendererType
            self.workTypeId = workTypeId
        }
    }
}

extension Atlassian.Jira.FieldsSchemeItemWorkTypeParameter.RendererType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "jira-text-renderer": .jiraTextRenderer
            case "atlassian-wiki-renderer": .atlassianWikiRenderer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .jiraTextRenderer: "jira-text-renderer"
        case .atlassianWikiRenderer: "atlassian-wiki-renderer"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.FieldsSchemeItemWorkTypeParameter {
    public enum RendererType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jiraTextRenderer
        case atlassianWikiRenderer
        case other(String)
    }
}
