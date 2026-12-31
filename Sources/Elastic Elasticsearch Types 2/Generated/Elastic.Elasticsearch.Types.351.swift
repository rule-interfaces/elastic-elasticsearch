public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingChunkRescorerChunkingSettings: Hashable, Sendable, JSON.Coded {
        public var maxChunkSize: Int64?
        public var overlap: Int64?
        public var sentenceOverlap: Int64?
        public var separatorGroup: String?
        public var separators: [String]?
        public var strategy: String?

        public init(maxChunkSize: Int64? = nil, overlap: Int64? = nil, sentenceOverlap: Int64? = nil, separatorGroup: String? = nil, separators: [String]? = nil, strategy: String? = nil) {
            self.maxChunkSize = maxChunkSize
            self.overlap = overlap
            self.sentenceOverlap = sentenceOverlap
            self.separatorGroup = separatorGroup
            self.separators = separators
            self.strategy = strategy
        }
    }
}
