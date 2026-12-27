public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityClusterNode: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityApplicationPrivileges: Hashable, Sendable, JSON.Coded {
        public var application: String
        public var privileges: [String]
        public var resources: [String]

        public init(application: String, privileges: [String], resources: [String]) {
            self.application = application
            self.privileges = privileges
            self.resources = resources
        }
    }
}
