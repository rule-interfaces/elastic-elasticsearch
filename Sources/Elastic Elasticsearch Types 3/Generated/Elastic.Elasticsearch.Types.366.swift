public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchAggregationProfileDebug: Hashable, Sendable, JSON.Coded {
        public var segmentsWithMultiValuedOrds: Int64?
        public var collectionStrategy: String?
        public var segmentsWithSingleValuedOrds: Int64?
        public var totalBuckets: Int64?
        public var builtBuckets: Int64?
        public var resultStrategy: String?
        public var hasFilter: Bool?
        public var delegate: String?
        public var delegateDebug: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.SearchAggregationProfileDebug>?
        public var charsFetched: Int64?
        public var extractCount: Int64?
        public var extractNs: Int64?
        public var valuesFetched: Int64?
        public var collectAnalyzedNs: Int64?
        public var collectAnalyzedCount: Int64?
        public var survivingBuckets: Int64?
        public var ordinalsCollectorsUsed: Int64?
        public var ordinalsCollectorsOverheadTooHigh: Int64?
        public var stringHashingCollectorsUsed: Int64?
        public var numericCollectorsUsed: Int64?
        public var emptyCollectorsUsed: Int64?
        public var deferredAggregators: [String]?
        public var segmentsWithDocCountField: Int64?
        public var segmentsWithDeletedDocs: Int64?
        public var filters: [Elastic.Elasticsearch.SearchAggregationProfileDelegateDebugFilter]?
        public var segmentsCounted: Int64?
        public var segmentsCollected: Int64?
        public var mapReducer: String?
        public var bruteForceUsed: Int64?
        public var dynamicPruningAttempted: Int64?
        public var dynamicPruningUsed: Int64?
        public var skippedDueToNoData: Int64?

        public init(
            segmentsWithMultiValuedOrds: Int64? = nil,
            collectionStrategy: String? = nil,
            segmentsWithSingleValuedOrds: Int64? = nil,
            totalBuckets: Int64? = nil,
            builtBuckets: Int64? = nil,
            resultStrategy: String? = nil,
            hasFilter: Bool? = nil,
            delegate: String? = nil,
            delegateDebug: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.SearchAggregationProfileDebug>? = nil,
            charsFetched: Int64? = nil,
            extractCount: Int64? = nil,
            extractNs: Int64? = nil,
            valuesFetched: Int64? = nil,
            collectAnalyzedNs: Int64? = nil,
            collectAnalyzedCount: Int64? = nil,
            survivingBuckets: Int64? = nil,
            ordinalsCollectorsUsed: Int64? = nil,
            ordinalsCollectorsOverheadTooHigh: Int64? = nil,
            stringHashingCollectorsUsed: Int64? = nil,
            numericCollectorsUsed: Int64? = nil,
            emptyCollectorsUsed: Int64? = nil,
            deferredAggregators: [String]? = nil,
            segmentsWithDocCountField: Int64? = nil,
            segmentsWithDeletedDocs: Int64? = nil,
            filters: [Elastic.Elasticsearch.SearchAggregationProfileDelegateDebugFilter]? = nil,
            segmentsCounted: Int64? = nil,
            segmentsCollected: Int64? = nil,
            mapReducer: String? = nil,
            bruteForceUsed: Int64? = nil,
            dynamicPruningAttempted: Int64? = nil,
            dynamicPruningUsed: Int64? = nil,
            skippedDueToNoData: Int64? = nil
        ) {
            self.segmentsWithMultiValuedOrds = segmentsWithMultiValuedOrds
            self.collectionStrategy = collectionStrategy
            self.segmentsWithSingleValuedOrds = segmentsWithSingleValuedOrds
            self.totalBuckets = totalBuckets
            self.builtBuckets = builtBuckets
            self.resultStrategy = resultStrategy
            self.hasFilter = hasFilter
            self.delegate = delegate
            self.delegateDebug = delegateDebug
            self.charsFetched = charsFetched
            self.extractCount = extractCount
            self.extractNs = extractNs
            self.valuesFetched = valuesFetched
            self.collectAnalyzedNs = collectAnalyzedNs
            self.collectAnalyzedCount = collectAnalyzedCount
            self.survivingBuckets = survivingBuckets
            self.ordinalsCollectorsUsed = ordinalsCollectorsUsed
            self.ordinalsCollectorsOverheadTooHigh = ordinalsCollectorsOverheadTooHigh
            self.stringHashingCollectorsUsed = stringHashingCollectorsUsed
            self.numericCollectorsUsed = numericCollectorsUsed
            self.emptyCollectorsUsed = emptyCollectorsUsed
            self.deferredAggregators = deferredAggregators
            self.segmentsWithDocCountField = segmentsWithDocCountField
            self.segmentsWithDeletedDocs = segmentsWithDeletedDocs
            self.filters = filters
            self.segmentsCounted = segmentsCounted
            self.segmentsCollected = segmentsCollected
            self.mapReducer = mapReducer
            self.bruteForceUsed = bruteForceUsed
            self.dynamicPruningAttempted = dynamicPruningAttempted
            self.dynamicPruningUsed = dynamicPruningUsed
            self.skippedDueToNoData = skippedDueToNoData
        }
    }
}
