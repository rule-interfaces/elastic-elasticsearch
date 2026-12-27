public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityHasPrivilegesIndexPrivilegesCheck: Hashable, Sendable, JSON.Coded {
        public var names: Elastic.Elasticsearch.Indices
        public var privileges: [Elastic.Elasticsearch.SecurityIndexPrivilege]
        public var allowRestrictedIndices: Bool?

        public init(names: Elastic.Elasticsearch.Indices, privileges: [Elastic.Elasticsearch.SecurityIndexPrivilege], allowRestrictedIndices: Bool? = nil) {
            self.names = names
            self.privileges = privileges
            self.allowRestrictedIndices = allowRestrictedIndices
        }
    }
}
