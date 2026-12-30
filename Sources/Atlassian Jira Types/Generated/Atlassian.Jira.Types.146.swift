public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectTemplateModel: Hashable, Sendable, JSON.Coded {
        public var archetype: Atlassian.Jira.ProjectArchetype?
        @Named("defaultBoardView")
        public var defaultBoardView: String?
        public var description: String?
        @Named("liveTemplateProjectIdReference")
        public var liveTemplateProjectIdReference: Int64?
        public var name: String?
        @Named("projectTemplateKey")
        public var projectTemplateKey: Atlassian.Jira.ProjectTemplateKey?
        @Named("snapshotTemplate")
        public var snapshotTemplate: JSON?
        @Named("templateGenerationOptions")
        public var templateGenerationOptions: Atlassian.Jira.CustomTemplateOptions?
        public var type: Atlassian.Jira.ProjectTemplateModel.TypeValue?

        public init(
            archetype: Atlassian.Jira.ProjectArchetype? = nil,
            defaultBoardView: String? = nil,
            description: String? = nil,
            liveTemplateProjectIdReference: Int64? = nil,
            name: String? = nil,
            projectTemplateKey: Atlassian.Jira.ProjectTemplateKey? = nil,
            snapshotTemplate: JSON? = nil,
            templateGenerationOptions: Atlassian.Jira.CustomTemplateOptions? = nil,
            type: Atlassian.Jira.ProjectTemplateModel.TypeValue? = nil
        ) {
            self.archetype = archetype
            self.defaultBoardView = defaultBoardView
            self.description = description
            self.liveTemplateProjectIdReference = liveTemplateProjectIdReference
            self.name = name
            self.projectTemplateKey = projectTemplateKey
            self.snapshotTemplate = snapshotTemplate
            self.templateGenerationOptions = templateGenerationOptions
            self.type = type
        }
    }
}

extension Atlassian.Jira.ProjectTemplateModel.TypeValue {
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

extension Atlassian.Jira.ProjectTemplateModel {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case snapshot
        case other(String)
    }
}
