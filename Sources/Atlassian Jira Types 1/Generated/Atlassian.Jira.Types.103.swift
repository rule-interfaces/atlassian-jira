public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScreenableTab: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: Int64?

        public init(name: String, id: Int64? = nil) {
            self.name = name
            self.id = id
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScreenTypes: Hashable, Sendable, JSON.Coded {
        public var `default`: Int64
        public var create: Int64?
        public var edit: Int64?
        public var view: Int64?

        public init(default: Int64, create: Int64? = nil, edit: Int64? = nil, view: Int64? = nil) {
            self.`default` = `default`
            self.create = create
            self.edit = edit
            self.view = view
        }
    }
}
