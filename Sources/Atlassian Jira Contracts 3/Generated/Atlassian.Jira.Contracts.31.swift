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

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Priority: Priority.Interface, Sendable {
        public protocol Interface {
            var `default`: AtlassianJiraContracts3.Priority.Default { get }
            var move: AtlassianJiraContracts3.Priority.Move { get }
            var search: AtlassianJiraContracts3.Priority.Search { get }
            func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.Priority]
            func create(_ request: AtlassianJiraContracts3.Priority.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PriorityId
            func get(id: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Priority
            func update(id: String, _ request: AtlassianJiraContracts3.Priority.Request.Update) async throws(Atlassian.Jira.Failure)
            func delete(id: String) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TaskProgressOfAny?>
        }
    }
}

extension AtlassianJiraContracts3.Priority: HTTP.Interface {}

extension AtlassianJiraContracts3.Priority.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/priority"
    }
}

extension AtlassianJiraContracts3.Priority.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/priority"
        HTTP.Body.json(AtlassianJiraContracts3.Priority.Request.Create.self)
    }
}

extension AtlassianJiraContracts3.Priority.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/priority/search")
        "rest/api/3/priority"
        \.id
    }
}

extension AtlassianJiraContracts3.Priority.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("rest/api/3/priority/default", "rest/api/3/priority/move")
        "rest/api/3/priority"
        \.id
        HTTP.Body.json(AtlassianJiraContracts3.Priority.Request.Update.self)
    }
}

extension AtlassianJiraContracts3.Priority.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/priority"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Followed<HTTP.Reply.JSON<Atlassian.Jira.TaskProgressOfAny.Codec>>>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Followed(HTTP.Reply.JSON(Atlassian.Jira.TaskProgressOfAny.coder)), redirects: true), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts3.Priority {
    public enum Request {}
}

extension AtlassianJiraContracts3.Priority.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("statusColor")
        public var statusColor: String
        @Named("avatarId")
        public var avatarId: Int64?
        public var description: String?
        @Named("iconUrl")
        public var iconUrl: AtlassianJiraContracts3.Priority.Request.Create.IconUrl?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            name: String,
            statusColor: String,
            avatarId: Int64? = nil,
            description: String? = nil,
            iconUrl: AtlassianJiraContracts3.Priority.Request.Create.IconUrl? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.name = name
            self.statusColor = statusColor
            self.avatarId = avatarId
            self.description = description
            self.iconUrl = iconUrl
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts3.Priority.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("avatarId")
        public var avatarId: Int64?
        public var description: String?
        @Named("iconUrl")
        public var iconUrl: AtlassianJiraContracts3.Priority.Request.Update.IconUrl?
        public var name: String?
        @Named("statusColor")
        public var statusColor: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            avatarId: Int64? = nil,
            description: String? = nil,
            iconUrl: AtlassianJiraContracts3.Priority.Request.Update.IconUrl? = nil,
            name: String? = nil,
            statusColor: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.avatarId = avatarId
            self.description = description
            self.iconUrl = iconUrl
            self.name = name
            self.statusColor = statusColor
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts3.Priority.Request.Create.IconUrl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "/images/icons/priorities/blocker.png": .imagesIconsPrioritiesBlockerPng
            case "/images/icons/priorities/critical.png": .imagesIconsPrioritiesCriticalPng
            case "/images/icons/priorities/high.png": .imagesIconsPrioritiesHighPng
            case "/images/icons/priorities/highest.png": .imagesIconsPrioritiesHighestPng
            case "/images/icons/priorities/low.png": .imagesIconsPrioritiesLowPng
            case "/images/icons/priorities/lowest.png": .imagesIconsPrioritiesLowestPng
            case "/images/icons/priorities/major.png": .imagesIconsPrioritiesMajorPng
            case "/images/icons/priorities/medium.png": .imagesIconsPrioritiesMediumPng
            case "/images/icons/priorities/minor.png": .imagesIconsPrioritiesMinorPng
            case "/images/icons/priorities/trivial.png": .imagesIconsPrioritiesTrivialPng
            case "/images/icons/priorities/blocker_new.png": .imagesIconsPrioritiesBlockerNewPng
            case "/images/icons/priorities/critical_new.png": .imagesIconsPrioritiesCriticalNewPng
            case "/images/icons/priorities/high_new.png": .imagesIconsPrioritiesHighNewPng
            case "/images/icons/priorities/highest_new.png": .imagesIconsPrioritiesHighestNewPng
            case "/images/icons/priorities/low_new.png": .imagesIconsPrioritiesLowNewPng
            case "/images/icons/priorities/lowest_new.png": .imagesIconsPrioritiesLowestNewPng
            case "/images/icons/priorities/major_new.png": .imagesIconsPrioritiesMajorNewPng
            case "/images/icons/priorities/medium_new.png": .imagesIconsPrioritiesMediumNewPng
            case "/images/icons/priorities/minor_new.png": .imagesIconsPrioritiesMinorNewPng
            case "/images/icons/priorities/trivial_new.png": .imagesIconsPrioritiesTrivialNewPng
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .imagesIconsPrioritiesBlockerPng: "/images/icons/priorities/blocker.png"
        case .imagesIconsPrioritiesCriticalPng: "/images/icons/priorities/critical.png"
        case .imagesIconsPrioritiesHighPng: "/images/icons/priorities/high.png"
        case .imagesIconsPrioritiesHighestPng: "/images/icons/priorities/highest.png"
        case .imagesIconsPrioritiesLowPng: "/images/icons/priorities/low.png"
        case .imagesIconsPrioritiesLowestPng: "/images/icons/priorities/lowest.png"
        case .imagesIconsPrioritiesMajorPng: "/images/icons/priorities/major.png"
        case .imagesIconsPrioritiesMediumPng: "/images/icons/priorities/medium.png"
        case .imagesIconsPrioritiesMinorPng: "/images/icons/priorities/minor.png"
        case .imagesIconsPrioritiesTrivialPng: "/images/icons/priorities/trivial.png"
        case .imagesIconsPrioritiesBlockerNewPng: "/images/icons/priorities/blocker_new.png"
        case .imagesIconsPrioritiesCriticalNewPng: "/images/icons/priorities/critical_new.png"
        case .imagesIconsPrioritiesHighNewPng: "/images/icons/priorities/high_new.png"
        case .imagesIconsPrioritiesHighestNewPng: "/images/icons/priorities/highest_new.png"
        case .imagesIconsPrioritiesLowNewPng: "/images/icons/priorities/low_new.png"
        case .imagesIconsPrioritiesLowestNewPng: "/images/icons/priorities/lowest_new.png"
        case .imagesIconsPrioritiesMajorNewPng: "/images/icons/priorities/major_new.png"
        case .imagesIconsPrioritiesMediumNewPng: "/images/icons/priorities/medium_new.png"
        case .imagesIconsPrioritiesMinorNewPng: "/images/icons/priorities/minor_new.png"
        case .imagesIconsPrioritiesTrivialNewPng: "/images/icons/priorities/trivial_new.png"
        case .other(let value): value
        }
    }
}

extension AtlassianJiraContracts3.Priority.Request.Create {
    public enum IconUrl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imagesIconsPrioritiesBlockerPng
        case imagesIconsPrioritiesCriticalPng
        case imagesIconsPrioritiesHighPng
        case imagesIconsPrioritiesHighestPng
        case imagesIconsPrioritiesLowPng
        case imagesIconsPrioritiesLowestPng
        case imagesIconsPrioritiesMajorPng
        case imagesIconsPrioritiesMediumPng
        case imagesIconsPrioritiesMinorPng
        case imagesIconsPrioritiesTrivialPng
        case imagesIconsPrioritiesBlockerNewPng
        case imagesIconsPrioritiesCriticalNewPng
        case imagesIconsPrioritiesHighNewPng
        case imagesIconsPrioritiesHighestNewPng
        case imagesIconsPrioritiesLowNewPng
        case imagesIconsPrioritiesLowestNewPng
        case imagesIconsPrioritiesMajorNewPng
        case imagesIconsPrioritiesMediumNewPng
        case imagesIconsPrioritiesMinorNewPng
        case imagesIconsPrioritiesTrivialNewPng
        case other(String)
    }
}

extension AtlassianJiraContracts3.Priority.Request.Update.IconUrl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "/images/icons/priorities/blocker.png": .imagesIconsPrioritiesBlockerPng
            case "/images/icons/priorities/critical.png": .imagesIconsPrioritiesCriticalPng
            case "/images/icons/priorities/high.png": .imagesIconsPrioritiesHighPng
            case "/images/icons/priorities/highest.png": .imagesIconsPrioritiesHighestPng
            case "/images/icons/priorities/low.png": .imagesIconsPrioritiesLowPng
            case "/images/icons/priorities/lowest.png": .imagesIconsPrioritiesLowestPng
            case "/images/icons/priorities/major.png": .imagesIconsPrioritiesMajorPng
            case "/images/icons/priorities/medium.png": .imagesIconsPrioritiesMediumPng
            case "/images/icons/priorities/minor.png": .imagesIconsPrioritiesMinorPng
            case "/images/icons/priorities/trivial.png": .imagesIconsPrioritiesTrivialPng
            case "/images/icons/priorities/blocker_new.png": .imagesIconsPrioritiesBlockerNewPng
            case "/images/icons/priorities/critical_new.png": .imagesIconsPrioritiesCriticalNewPng
            case "/images/icons/priorities/high_new.png": .imagesIconsPrioritiesHighNewPng
            case "/images/icons/priorities/highest_new.png": .imagesIconsPrioritiesHighestNewPng
            case "/images/icons/priorities/low_new.png": .imagesIconsPrioritiesLowNewPng
            case "/images/icons/priorities/lowest_new.png": .imagesIconsPrioritiesLowestNewPng
            case "/images/icons/priorities/major_new.png": .imagesIconsPrioritiesMajorNewPng
            case "/images/icons/priorities/medium_new.png": .imagesIconsPrioritiesMediumNewPng
            case "/images/icons/priorities/minor_new.png": .imagesIconsPrioritiesMinorNewPng
            case "/images/icons/priorities/trivial_new.png": .imagesIconsPrioritiesTrivialNewPng
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .imagesIconsPrioritiesBlockerPng: "/images/icons/priorities/blocker.png"
        case .imagesIconsPrioritiesCriticalPng: "/images/icons/priorities/critical.png"
        case .imagesIconsPrioritiesHighPng: "/images/icons/priorities/high.png"
        case .imagesIconsPrioritiesHighestPng: "/images/icons/priorities/highest.png"
        case .imagesIconsPrioritiesLowPng: "/images/icons/priorities/low.png"
        case .imagesIconsPrioritiesLowestPng: "/images/icons/priorities/lowest.png"
        case .imagesIconsPrioritiesMajorPng: "/images/icons/priorities/major.png"
        case .imagesIconsPrioritiesMediumPng: "/images/icons/priorities/medium.png"
        case .imagesIconsPrioritiesMinorPng: "/images/icons/priorities/minor.png"
        case .imagesIconsPrioritiesTrivialPng: "/images/icons/priorities/trivial.png"
        case .imagesIconsPrioritiesBlockerNewPng: "/images/icons/priorities/blocker_new.png"
        case .imagesIconsPrioritiesCriticalNewPng: "/images/icons/priorities/critical_new.png"
        case .imagesIconsPrioritiesHighNewPng: "/images/icons/priorities/high_new.png"
        case .imagesIconsPrioritiesHighestNewPng: "/images/icons/priorities/highest_new.png"
        case .imagesIconsPrioritiesLowNewPng: "/images/icons/priorities/low_new.png"
        case .imagesIconsPrioritiesLowestNewPng: "/images/icons/priorities/lowest_new.png"
        case .imagesIconsPrioritiesMajorNewPng: "/images/icons/priorities/major_new.png"
        case .imagesIconsPrioritiesMediumNewPng: "/images/icons/priorities/medium_new.png"
        case .imagesIconsPrioritiesMinorNewPng: "/images/icons/priorities/minor_new.png"
        case .imagesIconsPrioritiesTrivialNewPng: "/images/icons/priorities/trivial_new.png"
        case .other(let value): value
        }
    }
}

extension AtlassianJiraContracts3.Priority.Request.Update {
    public enum IconUrl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imagesIconsPrioritiesBlockerPng
        case imagesIconsPrioritiesCriticalPng
        case imagesIconsPrioritiesHighPng
        case imagesIconsPrioritiesHighestPng
        case imagesIconsPrioritiesLowPng
        case imagesIconsPrioritiesLowestPng
        case imagesIconsPrioritiesMajorPng
        case imagesIconsPrioritiesMediumPng
        case imagesIconsPrioritiesMinorPng
        case imagesIconsPrioritiesTrivialPng
        case imagesIconsPrioritiesBlockerNewPng
        case imagesIconsPrioritiesCriticalNewPng
        case imagesIconsPrioritiesHighNewPng
        case imagesIconsPrioritiesHighestNewPng
        case imagesIconsPrioritiesLowNewPng
        case imagesIconsPrioritiesLowestNewPng
        case imagesIconsPrioritiesMajorNewPng
        case imagesIconsPrioritiesMediumNewPng
        case imagesIconsPrioritiesMinorNewPng
        case imagesIconsPrioritiesTrivialNewPng
        case other(String)
    }
}
