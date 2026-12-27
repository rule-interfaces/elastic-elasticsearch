public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChunkRescorer: Hashable, Sendable, JSON.Coded {
        public var size: Int64?
        public var chunkingSettings: Elastic.Elasticsearch.MappingChunkRescorerChunkingSettings?

        public init(size: Int64? = nil, chunkingSettings: Elastic.Elasticsearch.MappingChunkRescorerChunkingSettings? = nil) {
            self.size = size
            self.chunkingSettings = chunkingSettings
        }
    }
}
