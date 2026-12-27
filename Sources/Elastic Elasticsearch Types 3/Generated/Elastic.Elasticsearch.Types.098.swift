public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlPutTrainedModelInput: Hashable, Sendable, JSON.Coded {
        public var fieldNames: Elastic.Elasticsearch.Names

        public init(fieldNames: Elastic.Elasticsearch.Names) {
            self.fieldNames = fieldNames
        }
    }
}
