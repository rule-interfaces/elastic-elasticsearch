public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchFetchProfileDebug: Hashable, Sendable, JSON.Coded {
        public var storedFields: [String]?
        public var fastPath: Int64?

        public init(storedFields: [String]? = nil, fastPath: Int64? = nil) {
            self.storedFields = storedFields
            self.fastPath = fastPath
        }
    }
}
