public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldUpdateOperation: Hashable, Sendable, JSON.Coded {
        public var add: JSON?
        public var copy: JSON?
        public var edit: JSON?
        public var remove: JSON?
        public var set: JSON?

        public init(add: JSON? = nil, copy: JSON? = nil, edit: JSON? = nil, remove: JSON? = nil, set: JSON? = nil) {
            self.add = add
            self.copy = copy
            self.edit = edit
            self.remove = remove
            self.set = set
        }
    }
}
