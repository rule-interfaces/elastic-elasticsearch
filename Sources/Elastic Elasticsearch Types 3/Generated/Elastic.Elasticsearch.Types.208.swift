public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTrainedModelLocation: Hashable, Sendable, JSON.Coded {
        public var index: Elastic.Elasticsearch.MlTrainedModelLocationIndex

        public init(index: Elastic.Elasticsearch.MlTrainedModelLocationIndex) {
            self.index = index
        }
    }
}
