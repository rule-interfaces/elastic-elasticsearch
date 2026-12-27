public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityDataSourcePrivileges: Hashable, Sendable, JSON.Coded {
        public var names: [String]
        public var privileges: [Elastic.Elasticsearch.SecurityDataSourcePrivilege]

        public init(names: [String], privileges: [Elastic.Elasticsearch.SecurityDataSourcePrivilege]) {
            self.names = names
            self.privileges = privileges
        }
    }
}
