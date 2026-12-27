public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingAllField: Hashable, Sendable, JSON.Coded {
        public var analyzer: String
        public var enabled: Bool
        public var omitNorms: Bool
        public var searchAnalyzer: String
        public var similarity: String
        public var store: Bool
        public var storeTermVectorOffsets: Bool
        public var storeTermVectorPayloads: Bool
        public var storeTermVectorPositions: Bool
        public var storeTermVectors: Bool

        public init(
            analyzer: String,
            enabled: Bool,
            omitNorms: Bool,
            searchAnalyzer: String,
            similarity: String,
            store: Bool,
            storeTermVectorOffsets: Bool,
            storeTermVectorPayloads: Bool,
            storeTermVectorPositions: Bool,
            storeTermVectors: Bool
        ) {
            self.analyzer = analyzer
            self.enabled = enabled
            self.omitNorms = omitNorms
            self.searchAnalyzer = searchAnalyzer
            self.similarity = similarity
            self.store = store
            self.storeTermVectorOffsets = storeTermVectorOffsets
            self.storeTermVectorPayloads = storeTermVectorPayloads
            self.storeTermVectorPositions = storeTermVectorPositions
            self.storeTermVectors = storeTermVectors
        }
    }
}
