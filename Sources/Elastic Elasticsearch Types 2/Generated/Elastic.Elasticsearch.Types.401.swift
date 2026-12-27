public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityManageRolesIndexPermissions: Hashable, Sendable, JSON.Coded {
        public var names: [String]
        public var privileges: [String]

        public init(names: [String], privileges: [String]) {
            self.names = names
            self.privileges = privileges
        }
    }
}
