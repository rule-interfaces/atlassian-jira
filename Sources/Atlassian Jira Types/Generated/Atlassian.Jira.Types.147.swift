public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SaveProjectTemplateRequest: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: Int64?
        @Named("templateGenerationOptions")
        public var templateGenerationOptions: Atlassian.Jira.CustomTemplateOptions?
        @Named("templateType")
        public var templateType: Atlassian.Jira.SaveProjectTemplateRequest.TemplateType?

        public init(projectId: Int64? = nil, templateGenerationOptions: Atlassian.Jira.CustomTemplateOptions? = nil, templateType: Atlassian.Jira.SaveProjectTemplateRequest.TemplateType? = nil) {
            self.projectId = projectId
            self.templateGenerationOptions = templateGenerationOptions
            self.templateType = templateType
        }
    }
}

extension Atlassian.Jira.SaveProjectTemplateRequest.TemplateType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LIVE": .live
            case "SNAPSHOT": .snapshot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .live: "LIVE"
        case .snapshot: "SNAPSHOT"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.SaveProjectTemplateRequest {
    public enum TemplateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case snapshot
        case other(String)
    }
}
