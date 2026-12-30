public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScreenSchemeId: Hashable, Sendable, JSON.Coded {
        public var id: Int64

        public init(id: Int64) {
            self.id = id
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateScreenTypes: Hashable, Sendable, JSON.Coded {
        public var create: String?
        public var `default`: String?
        public var edit: String?
        public var view: String?

        public init(create: String? = nil, default: String? = nil, edit: String? = nil, view: String? = nil) {
            self.create = create
            self.`default` = `default`
            self.edit = edit
            self.view = view
        }
    }
}
