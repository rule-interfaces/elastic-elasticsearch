public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageEqlFeatures: Hashable, Sendable, JSON.Coded {
        public var join: Int64
        public var joins: Elastic.Elasticsearch.XpackUsageEqlFeaturesJoin
        public var keys: Elastic.Elasticsearch.XpackUsageEqlFeaturesKeys
        public var event: Int64
        public var pipes: Elastic.Elasticsearch.XpackUsageEqlFeaturesPipes
        public var sequence: Int64
        public var sequences: Elastic.Elasticsearch.XpackUsageEqlFeaturesSequences

        public init(
            join: Int64,
            joins: Elastic.Elasticsearch.XpackUsageEqlFeaturesJoin,
            keys: Elastic.Elasticsearch.XpackUsageEqlFeaturesKeys,
            event: Int64,
            pipes: Elastic.Elasticsearch.XpackUsageEqlFeaturesPipes,
            sequence: Int64,
            sequences: Elastic.Elasticsearch.XpackUsageEqlFeaturesSequences
        ) {
            self.join = join
            self.joins = joins
            self.keys = keys
            self.event = event
            self.pipes = pipes
            self.sequence = sequence
            self.sequences = sequences
        }
    }
}
