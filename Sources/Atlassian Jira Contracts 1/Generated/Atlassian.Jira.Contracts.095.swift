public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Field: Field.Interface, Sendable {
        public protocol Interface {
            var association: AtlassianJiraContracts1.Field.Association { get }
            var search: AtlassianJiraContracts1.Field.Search { get }
            var context: AtlassianJiraContracts1.Field.Context { get }
            var contexts: AtlassianJiraContracts1.Field.Contexts { get }
            var screens: AtlassianJiraContracts1.Field.Screens { get }
            var option: AtlassianJiraContracts1.Field.Option { get }
            func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.FieldDetails]
            func create(_ request: AtlassianJiraContracts1.Field.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldDetails
            func update(fieldId: String, _ request: AtlassianJiraContracts1.Field.Request.Update) async throws(Atlassian.Jira.Failure)
            func delete(fieldId: String) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TaskProgressOfAny?>
            func restore(fieldId: String) async throws(Atlassian.Jira.Failure)
            func trash(fieldId: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Field: HTTP.Interface {}

extension AtlassianJiraContracts1.Field.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/field"
    }
}

extension AtlassianJiraContracts1.Field.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/field"
        HTTP.Body.json(AtlassianJiraContracts1.Field.Request.Create.self)
    }
}

extension AtlassianJiraContracts1.Field.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("rest/api/3/field/association")
        "rest/api/3/field"
        \.fieldId
        HTTP.Body.json(AtlassianJiraContracts1.Field.Request.Update.self)
    }
}

extension AtlassianJiraContracts1.Field.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("rest/api/3/field/association")
        "rest/api/3/field"
        \.fieldId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Followed<HTTP.Reply.JSON<Atlassian.Jira.TaskProgressOfAny.Codec>>>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Followed(HTTP.Reply.JSON(Atlassian.Jira.TaskProgressOfAny.coder)), redirects: true), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts1.Field.Restore: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/field"
        \.fieldId
        "restore"
    }
}

extension AtlassianJiraContracts1.Field.Trash: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/field"
        \.fieldId
        "trash"
    }
}

extension AtlassianJiraContracts1.Field {
    public enum Request {}
}

extension AtlassianJiraContracts1.Field.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var description: String?
        @Named("searcherKey")
        public var searcherKey: AtlassianJiraContracts1.Field.Request.Create.SearcherKey?

        public init(name: String, type: String, description: String? = nil, searcherKey: AtlassianJiraContracts1.Field.Request.Create.SearcherKey? = nil) {
            self.name = name
            self.type = type
            self.description = description
            self.searcherKey = searcherKey
        }
    }
}

extension AtlassianJiraContracts1.Field.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        @Named("searcherKey")
        public var searcherKey: AtlassianJiraContracts1.Field.Request.Update.SearcherKey?

        public init(description: String? = nil, name: String? = nil, searcherKey: AtlassianJiraContracts1.Field.Request.Update.SearcherKey? = nil) {
            self.description = description
            self.name = name
            self.searcherKey = searcherKey
        }
    }
}

extension AtlassianJiraContracts1.Field.Request.Create.SearcherKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "com.atlassian.jira.plugin.system.customfieldtypes:cascadingselectsearcher": .comAtlassianJiraPluginSystemCustomfieldtypesCascadingselectsearcher
            case "com.atlassian.jira.plugin.system.customfieldtypes:daterange": .comAtlassianJiraPluginSystemCustomfieldtypesDaterange
            case "com.atlassian.jira.plugin.system.customfieldtypes:datetimerange": .comAtlassianJiraPluginSystemCustomfieldtypesDatetimerange
            case "com.atlassian.jira.plugin.system.customfieldtypes:exactnumber": .comAtlassianJiraPluginSystemCustomfieldtypesExactnumber
            case "com.atlassian.jira.plugin.system.customfieldtypes:exacttextsearcher": .comAtlassianJiraPluginSystemCustomfieldtypesExacttextsearcher
            case "com.atlassian.jira.plugin.system.customfieldtypes:grouppickersearcher": .comAtlassianJiraPluginSystemCustomfieldtypesGrouppickersearcher
            case "com.atlassian.jira.plugin.system.customfieldtypes:labelsearcher": .comAtlassianJiraPluginSystemCustomfieldtypesLabelsearcher
            case "com.atlassian.jira.plugin.system.customfieldtypes:multiselectsearcher": .comAtlassianJiraPluginSystemCustomfieldtypesMultiselectsearcher
            case "com.atlassian.jira.plugin.system.customfieldtypes:numberrange": .comAtlassianJiraPluginSystemCustomfieldtypesNumberrange
            case "com.atlassian.jira.plugin.system.customfieldtypes:projectsearcher": .comAtlassianJiraPluginSystemCustomfieldtypesProjectsearcher
            case "com.atlassian.jira.plugin.system.customfieldtypes:textsearcher": .comAtlassianJiraPluginSystemCustomfieldtypesTextsearcher
            case "com.atlassian.jira.plugin.system.customfieldtypes:userpickergroupsearcher": .comAtlassianJiraPluginSystemCustomfieldtypesUserpickergroupsearcher
            case "com.atlassian.jira.plugin.system.customfieldtypes:versionsearcher": .comAtlassianJiraPluginSystemCustomfieldtypesVersionsearcher
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .comAtlassianJiraPluginSystemCustomfieldtypesCascadingselectsearcher: "com.atlassian.jira.plugin.system.customfieldtypes:cascadingselectsearcher"
        case .comAtlassianJiraPluginSystemCustomfieldtypesDaterange: "com.atlassian.jira.plugin.system.customfieldtypes:daterange"
        case .comAtlassianJiraPluginSystemCustomfieldtypesDatetimerange: "com.atlassian.jira.plugin.system.customfieldtypes:datetimerange"
        case .comAtlassianJiraPluginSystemCustomfieldtypesExactnumber: "com.atlassian.jira.plugin.system.customfieldtypes:exactnumber"
        case .comAtlassianJiraPluginSystemCustomfieldtypesExacttextsearcher: "com.atlassian.jira.plugin.system.customfieldtypes:exacttextsearcher"
        case .comAtlassianJiraPluginSystemCustomfieldtypesGrouppickersearcher: "com.atlassian.jira.plugin.system.customfieldtypes:grouppickersearcher"
        case .comAtlassianJiraPluginSystemCustomfieldtypesLabelsearcher: "com.atlassian.jira.plugin.system.customfieldtypes:labelsearcher"
        case .comAtlassianJiraPluginSystemCustomfieldtypesMultiselectsearcher: "com.atlassian.jira.plugin.system.customfieldtypes:multiselectsearcher"
        case .comAtlassianJiraPluginSystemCustomfieldtypesNumberrange: "com.atlassian.jira.plugin.system.customfieldtypes:numberrange"
        case .comAtlassianJiraPluginSystemCustomfieldtypesProjectsearcher: "com.atlassian.jira.plugin.system.customfieldtypes:projectsearcher"
        case .comAtlassianJiraPluginSystemCustomfieldtypesTextsearcher: "com.atlassian.jira.plugin.system.customfieldtypes:textsearcher"
        case .comAtlassianJiraPluginSystemCustomfieldtypesUserpickergroupsearcher: "com.atlassian.jira.plugin.system.customfieldtypes:userpickergroupsearcher"
        case .comAtlassianJiraPluginSystemCustomfieldtypesVersionsearcher: "com.atlassian.jira.plugin.system.customfieldtypes:versionsearcher"
        case .other(let value): value
        }
    }
}

extension AtlassianJiraContracts1.Field.Request.Create {
    public enum SearcherKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comAtlassianJiraPluginSystemCustomfieldtypesCascadingselectsearcher
        case comAtlassianJiraPluginSystemCustomfieldtypesDaterange
        case comAtlassianJiraPluginSystemCustomfieldtypesDatetimerange
        case comAtlassianJiraPluginSystemCustomfieldtypesExactnumber
        case comAtlassianJiraPluginSystemCustomfieldtypesExacttextsearcher
        case comAtlassianJiraPluginSystemCustomfieldtypesGrouppickersearcher
        case comAtlassianJiraPluginSystemCustomfieldtypesLabelsearcher
        case comAtlassianJiraPluginSystemCustomfieldtypesMultiselectsearcher
        case comAtlassianJiraPluginSystemCustomfieldtypesNumberrange
        case comAtlassianJiraPluginSystemCustomfieldtypesProjectsearcher
        case comAtlassianJiraPluginSystemCustomfieldtypesTextsearcher
        case comAtlassianJiraPluginSystemCustomfieldtypesUserpickergroupsearcher
        case comAtlassianJiraPluginSystemCustomfieldtypesVersionsearcher
        case other(String)
    }
}

extension AtlassianJiraContracts1.Field.Request.Update.SearcherKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "com.atlassian.jira.plugin.system.customfieldtypes:cascadingselectsearcher": .comAtlassianJiraPluginSystemCustomfieldtypesCascadingselectsearcher
            case "com.atlassian.jira.plugin.system.customfieldtypes:daterange": .comAtlassianJiraPluginSystemCustomfieldtypesDaterange
            case "com.atlassian.jira.plugin.system.customfieldtypes:datetimerange": .comAtlassianJiraPluginSystemCustomfieldtypesDatetimerange
            case "com.atlassian.jira.plugin.system.customfieldtypes:exactnumber": .comAtlassianJiraPluginSystemCustomfieldtypesExactnumber
            case "com.atlassian.jira.plugin.system.customfieldtypes:exacttextsearcher": .comAtlassianJiraPluginSystemCustomfieldtypesExacttextsearcher
            case "com.atlassian.jira.plugin.system.customfieldtypes:grouppickersearcher": .comAtlassianJiraPluginSystemCustomfieldtypesGrouppickersearcher
            case "com.atlassian.jira.plugin.system.customfieldtypes:labelsearcher": .comAtlassianJiraPluginSystemCustomfieldtypesLabelsearcher
            case "com.atlassian.jira.plugin.system.customfieldtypes:multiselectsearcher": .comAtlassianJiraPluginSystemCustomfieldtypesMultiselectsearcher
            case "com.atlassian.jira.plugin.system.customfieldtypes:numberrange": .comAtlassianJiraPluginSystemCustomfieldtypesNumberrange
            case "com.atlassian.jira.plugin.system.customfieldtypes:projectsearcher": .comAtlassianJiraPluginSystemCustomfieldtypesProjectsearcher
            case "com.atlassian.jira.plugin.system.customfieldtypes:textsearcher": .comAtlassianJiraPluginSystemCustomfieldtypesTextsearcher
            case "com.atlassian.jira.plugin.system.customfieldtypes:userpickergroupsearcher": .comAtlassianJiraPluginSystemCustomfieldtypesUserpickergroupsearcher
            case "com.atlassian.jira.plugin.system.customfieldtypes:versionsearcher": .comAtlassianJiraPluginSystemCustomfieldtypesVersionsearcher
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .comAtlassianJiraPluginSystemCustomfieldtypesCascadingselectsearcher: "com.atlassian.jira.plugin.system.customfieldtypes:cascadingselectsearcher"
        case .comAtlassianJiraPluginSystemCustomfieldtypesDaterange: "com.atlassian.jira.plugin.system.customfieldtypes:daterange"
        case .comAtlassianJiraPluginSystemCustomfieldtypesDatetimerange: "com.atlassian.jira.plugin.system.customfieldtypes:datetimerange"
        case .comAtlassianJiraPluginSystemCustomfieldtypesExactnumber: "com.atlassian.jira.plugin.system.customfieldtypes:exactnumber"
        case .comAtlassianJiraPluginSystemCustomfieldtypesExacttextsearcher: "com.atlassian.jira.plugin.system.customfieldtypes:exacttextsearcher"
        case .comAtlassianJiraPluginSystemCustomfieldtypesGrouppickersearcher: "com.atlassian.jira.plugin.system.customfieldtypes:grouppickersearcher"
        case .comAtlassianJiraPluginSystemCustomfieldtypesLabelsearcher: "com.atlassian.jira.plugin.system.customfieldtypes:labelsearcher"
        case .comAtlassianJiraPluginSystemCustomfieldtypesMultiselectsearcher: "com.atlassian.jira.plugin.system.customfieldtypes:multiselectsearcher"
        case .comAtlassianJiraPluginSystemCustomfieldtypesNumberrange: "com.atlassian.jira.plugin.system.customfieldtypes:numberrange"
        case .comAtlassianJiraPluginSystemCustomfieldtypesProjectsearcher: "com.atlassian.jira.plugin.system.customfieldtypes:projectsearcher"
        case .comAtlassianJiraPluginSystemCustomfieldtypesTextsearcher: "com.atlassian.jira.plugin.system.customfieldtypes:textsearcher"
        case .comAtlassianJiraPluginSystemCustomfieldtypesUserpickergroupsearcher: "com.atlassian.jira.plugin.system.customfieldtypes:userpickergroupsearcher"
        case .comAtlassianJiraPluginSystemCustomfieldtypesVersionsearcher: "com.atlassian.jira.plugin.system.customfieldtypes:versionsearcher"
        case .other(let value): value
        }
    }
}

extension AtlassianJiraContracts1.Field.Request.Update {
    public enum SearcherKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comAtlassianJiraPluginSystemCustomfieldtypesCascadingselectsearcher
        case comAtlassianJiraPluginSystemCustomfieldtypesDaterange
        case comAtlassianJiraPluginSystemCustomfieldtypesDatetimerange
        case comAtlassianJiraPluginSystemCustomfieldtypesExactnumber
        case comAtlassianJiraPluginSystemCustomfieldtypesExacttextsearcher
        case comAtlassianJiraPluginSystemCustomfieldtypesGrouppickersearcher
        case comAtlassianJiraPluginSystemCustomfieldtypesLabelsearcher
        case comAtlassianJiraPluginSystemCustomfieldtypesMultiselectsearcher
        case comAtlassianJiraPluginSystemCustomfieldtypesNumberrange
        case comAtlassianJiraPluginSystemCustomfieldtypesProjectsearcher
        case comAtlassianJiraPluginSystemCustomfieldtypesTextsearcher
        case comAtlassianJiraPluginSystemCustomfieldtypesUserpickergroupsearcher
        case comAtlassianJiraPluginSystemCustomfieldtypesVersionsearcher
        case other(String)
    }
}
