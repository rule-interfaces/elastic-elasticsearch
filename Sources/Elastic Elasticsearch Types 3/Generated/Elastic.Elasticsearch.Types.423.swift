public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesFieldUsageStatsFieldSummary: Hashable, Sendable, JSON.Coded {
        public var any: Int64
        public var storedFields: Int64
        public var docValues: Int64
        public var points: Int64
        public var norms: Int64
        public var termVectors: Int64
        public var knnVectors: Int64
        public var docValuesSkipper: Int64
        public var invertedIndex: Elastic.Elasticsearch.IndicesFieldUsageStatsInvertedIndex

        public init(
            any: Int64,
            storedFields: Int64,
            docValues: Int64,
            points: Int64,
            norms: Int64,
            termVectors: Int64,
            knnVectors: Int64,
            docValuesSkipper: Int64,
            invertedIndex: Elastic.Elasticsearch.IndicesFieldUsageStatsInvertedIndex
        ) {
            self.any = any
            self.storedFields = storedFields
            self.docValues = docValues
            self.points = points
            self.norms = norms
            self.termVectors = termVectors
            self.knnVectors = knnVectors
            self.docValuesSkipper = docValuesSkipper
            self.invertedIndex = invertedIndex
        }
    }
}
