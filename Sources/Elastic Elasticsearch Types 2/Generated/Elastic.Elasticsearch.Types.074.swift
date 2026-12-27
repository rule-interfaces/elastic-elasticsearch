public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityPutPrivilegesActions: Hashable, Sendable, JSON.Coded {
        public var actions: [String]
        public var application: String?
        public var name: String?
        public var metadata: [String: JSON]?

        public init(actions: [String], application: String? = nil, name: String? = nil, metadata: [String: JSON]? = nil) {
            self.actions = actions
            self.application = application
            self.name = name
            self.metadata = metadata
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityDeletePrivilegesFoundStatus: Hashable, Sendable, JSON.Coded {
        public var found: Bool

        public init(found: Bool) {
            self.found = found
        }
    }
}
