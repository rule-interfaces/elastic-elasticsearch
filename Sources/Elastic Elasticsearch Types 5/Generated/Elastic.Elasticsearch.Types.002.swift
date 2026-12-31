public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsAggregationContainer: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var meta: [String: JSON]?
        public var adjacencyMatrix: Elastic.Elasticsearch.AggregationsAdjacencyMatrixAggregation?
        public var autoDateHistogram: Elastic.Elasticsearch.AggregationsAutoDateHistogramAggregation?
        public var avg: Elastic.Elasticsearch.AggregationsAverageAggregation?
        public var avgBucket: Elastic.Elasticsearch.AggregationsAverageBucketAggregation?
        public var boxplot: Elastic.Elasticsearch.AggregationsBoxplotAggregation?
        public var bucketScript: Elastic.Elasticsearch.AggregationsBucketScriptAggregation?
        public var bucketSelector: Elastic.Elasticsearch.AggregationsBucketSelectorAggregation?
        public var bucketSort: Elastic.Elasticsearch.AggregationsBucketSortAggregation?
        public var bucketCountKsTest: Elastic.Elasticsearch.AggregationsBucketKsAggregation?
        public var bucketCorrelation: Elastic.Elasticsearch.AggregationsBucketCorrelationAggregation?
        public var cardinality: Elastic.Elasticsearch.AggregationsCardinalityAggregation?
        public var cartesianBounds: Elastic.Elasticsearch.AggregationsCartesianBoundsAggregation?
        public var cartesianCentroid: Elastic.Elasticsearch.AggregationsCartesianCentroidAggregation?
        public var categorizeText: Elastic.Elasticsearch.AggregationsCategorizeTextAggregation?
        public var changePoint: Elastic.Elasticsearch.AggregationsChangePointAggregation?
        public var children: Elastic.Elasticsearch.AggregationsChildrenAggregation?
        public var composite: Elastic.Elasticsearch.AggregationsCompositeAggregation?
        public var cumulativeCardinality: Elastic.Elasticsearch.AggregationsCumulativeCardinalityAggregation?
        public var cumulativeSum: Elastic.Elasticsearch.AggregationsCumulativeSumAggregation?
        public var dateHistogram: Elastic.Elasticsearch.AggregationsDateHistogramAggregation?
        public var dateRange: Elastic.Elasticsearch.AggregationsDateRangeAggregation?
        public var derivative: Elastic.Elasticsearch.AggregationsDerivativeAggregation?
        public var diversifiedSampler: Elastic.Elasticsearch.AggregationsDiversifiedSamplerAggregation?
        public var extendedStats: Elastic.Elasticsearch.AggregationsExtendedStatsAggregation?
        public var extendedStatsBucket: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregation?
        public var frequentItemSets: Elastic.Elasticsearch.AggregationsFrequentItemSetsAggregation?
        public var filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var filters: Elastic.Elasticsearch.AggregationsFiltersAggregation?
        public var geoBounds: Elastic.Elasticsearch.AggregationsGeoBoundsAggregation?
        public var geoCentroid: Elastic.Elasticsearch.AggregationsGeoCentroidAggregation?
        public var geoDistance: Elastic.Elasticsearch.AggregationsGeoDistanceAggregation?
        public var geohashGrid: Elastic.Elasticsearch.AggregationsGeoHashGridAggregation?
        public var geoLine: Elastic.Elasticsearch.AggregationsGeoLineAggregation?
        public var geotileGrid: Elastic.Elasticsearch.AggregationsGeoTileGridAggregation?
        public var geohexGrid: Elastic.Elasticsearch.AggregationsGeohexGridAggregation?
        public var global: JSON?
        public var histogram: Elastic.Elasticsearch.AggregationsHistogramAggregation?
        public var ipRange: Elastic.Elasticsearch.AggregationsIpRangeAggregation?
        public var ipPrefix: Elastic.Elasticsearch.AggregationsIpPrefixAggregation?
        public var inference: Elastic.Elasticsearch.AggregationsInferenceAggregation?
        public var line: Elastic.Elasticsearch.AggregationsGeoLineAggregation?
        public var matrixStats: Elastic.Elasticsearch.AggregationsMatrixStatsAggregation?
        public var max: Elastic.Elasticsearch.AggregationsMaxAggregation?
        public var maxBucket: Elastic.Elasticsearch.AggregationsMaxBucketAggregation?
        public var medianAbsoluteDeviation: Elastic.Elasticsearch.AggregationsMedianAbsoluteDeviationAggregation?
        public var min: Elastic.Elasticsearch.AggregationsMinAggregation?
        public var minBucket: Elastic.Elasticsearch.AggregationsMinBucketAggregation?
        public var missing: Elastic.Elasticsearch.AggregationsMissingAggregation?
        public var movingAvg: Elastic.Elasticsearch.AggregationsMovingAverageAggregation?
        public var movingPercentiles: Elastic.Elasticsearch.AggregationsMovingPercentilesAggregation?
        public var movingFn: Elastic.Elasticsearch.AggregationsMovingFunctionAggregation?
        public var multiTerms: Elastic.Elasticsearch.AggregationsMultiTermsAggregation?
        public var nested: Elastic.Elasticsearch.AggregationsNestedAggregation?
        public var normalize: Elastic.Elasticsearch.AggregationsNormalizeAggregation?
        public var parent: Elastic.Elasticsearch.AggregationsParentAggregation?
        public var percentileRanks: Elastic.Elasticsearch.AggregationsPercentileRanksAggregation?
        public var percentiles: Elastic.Elasticsearch.AggregationsPercentilesAggregation?
        public var percentilesBucket: Elastic.Elasticsearch.AggregationsPercentilesBucketAggregation?
        public var range: Elastic.Elasticsearch.AggregationsRangeAggregation?
        public var rareTerms: Elastic.Elasticsearch.AggregationsRareTermsAggregation?
        public var rate: Elastic.Elasticsearch.AggregationsRateAggregation?
        public var roaringBitmap: Elastic.Elasticsearch.AggregationsRoaringBitmapAggregation?
        public var reverseNested: Elastic.Elasticsearch.AggregationsReverseNestedAggregation?
        public var randomSampler: Elastic.Elasticsearch.AggregationsRandomSamplerAggregation?
        public var sampler: Elastic.Elasticsearch.AggregationsSamplerAggregation?
        public var scriptedMetric: Elastic.Elasticsearch.AggregationsScriptedMetricAggregation?
        public var serialDiff: Elastic.Elasticsearch.AggregationsSerialDifferencingAggregation?
        public var significantTerms: Elastic.Elasticsearch.AggregationsSignificantTermsAggregation?
        public var significantText: Elastic.Elasticsearch.AggregationsSignificantTextAggregation?
        public var stats: Elastic.Elasticsearch.AggregationsStatsAggregation?
        public var statsBucket: Elastic.Elasticsearch.AggregationsStatsBucketAggregation?
        public var stringStats: Elastic.Elasticsearch.AggregationsStringStatsAggregation?
        public var sum: Elastic.Elasticsearch.AggregationsSumAggregation?
        public var sumBucket: Elastic.Elasticsearch.AggregationsSumBucketAggregation?
        public var terms: Elastic.Elasticsearch.AggregationsTermsAggregation?
        public var timeSeries: Elastic.Elasticsearch.AggregationsTimeSeriesAggregation?
        public var topHits: Elastic.Elasticsearch.AggregationsTopHitsAggregation?
        public var tTest: Elastic.Elasticsearch.AggregationsTTestAggregation?
        public var topMetrics: Elastic.Elasticsearch.AggregationsTopMetricsAggregation?
        public var valueCount: Elastic.Elasticsearch.AggregationsValueCountAggregation?
        public var weightedAvg: Elastic.Elasticsearch.AggregationsWeightedAverageAggregation?
        public var variableWidthHistogram: Elastic.Elasticsearch.AggregationsVariableWidthHistogramAggregation?

        @inline(never)
        public init(
            aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]? = nil,
            meta: [String: JSON]? = nil,
            adjacencyMatrix: Elastic.Elasticsearch.AggregationsAdjacencyMatrixAggregation? = nil,
            autoDateHistogram: Elastic.Elasticsearch.AggregationsAutoDateHistogramAggregation? = nil,
            avg: Elastic.Elasticsearch.AggregationsAverageAggregation? = nil,
            avgBucket: Elastic.Elasticsearch.AggregationsAverageBucketAggregation? = nil,
            boxplot: Elastic.Elasticsearch.AggregationsBoxplotAggregation? = nil,
            bucketScript: Elastic.Elasticsearch.AggregationsBucketScriptAggregation? = nil,
            bucketSelector: Elastic.Elasticsearch.AggregationsBucketSelectorAggregation? = nil,
            bucketSort: Elastic.Elasticsearch.AggregationsBucketSortAggregation? = nil,
            bucketCountKsTest: Elastic.Elasticsearch.AggregationsBucketKsAggregation? = nil,
            bucketCorrelation: Elastic.Elasticsearch.AggregationsBucketCorrelationAggregation? = nil,
            cardinality: Elastic.Elasticsearch.AggregationsCardinalityAggregation? = nil,
            cartesianBounds: Elastic.Elasticsearch.AggregationsCartesianBoundsAggregation? = nil,
            cartesianCentroid: Elastic.Elasticsearch.AggregationsCartesianCentroidAggregation? = nil,
            categorizeText: Elastic.Elasticsearch.AggregationsCategorizeTextAggregation? = nil,
            changePoint: Elastic.Elasticsearch.AggregationsChangePointAggregation? = nil,
            children: Elastic.Elasticsearch.AggregationsChildrenAggregation? = nil,
            composite: Elastic.Elasticsearch.AggregationsCompositeAggregation? = nil,
            cumulativeCardinality: Elastic.Elasticsearch.AggregationsCumulativeCardinalityAggregation? = nil,
            cumulativeSum: Elastic.Elasticsearch.AggregationsCumulativeSumAggregation? = nil,
            dateHistogram: Elastic.Elasticsearch.AggregationsDateHistogramAggregation? = nil,
            dateRange: Elastic.Elasticsearch.AggregationsDateRangeAggregation? = nil,
            derivative: Elastic.Elasticsearch.AggregationsDerivativeAggregation? = nil,
            diversifiedSampler: Elastic.Elasticsearch.AggregationsDiversifiedSamplerAggregation? = nil,
            extendedStats: Elastic.Elasticsearch.AggregationsExtendedStatsAggregation? = nil,
            extendedStatsBucket: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregation? = nil,
            frequentItemSets: Elastic.Elasticsearch.AggregationsFrequentItemSetsAggregation? = nil,
            filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            filters: Elastic.Elasticsearch.AggregationsFiltersAggregation? = nil,
            geoBounds: Elastic.Elasticsearch.AggregationsGeoBoundsAggregation? = nil,
            geoCentroid: Elastic.Elasticsearch.AggregationsGeoCentroidAggregation? = nil,
            geoDistance: Elastic.Elasticsearch.AggregationsGeoDistanceAggregation? = nil,
            geohashGrid: Elastic.Elasticsearch.AggregationsGeoHashGridAggregation? = nil,
            geoLine: Elastic.Elasticsearch.AggregationsGeoLineAggregation? = nil,
            geotileGrid: Elastic.Elasticsearch.AggregationsGeoTileGridAggregation? = nil,
            geohexGrid: Elastic.Elasticsearch.AggregationsGeohexGridAggregation? = nil,
            global: JSON? = nil,
            histogram: Elastic.Elasticsearch.AggregationsHistogramAggregation? = nil,
            ipRange: Elastic.Elasticsearch.AggregationsIpRangeAggregation? = nil,
            ipPrefix: Elastic.Elasticsearch.AggregationsIpPrefixAggregation? = nil,
            inference: Elastic.Elasticsearch.AggregationsInferenceAggregation? = nil,
            line: Elastic.Elasticsearch.AggregationsGeoLineAggregation? = nil,
            matrixStats: Elastic.Elasticsearch.AggregationsMatrixStatsAggregation? = nil,
            max: Elastic.Elasticsearch.AggregationsMaxAggregation? = nil,
            maxBucket: Elastic.Elasticsearch.AggregationsMaxBucketAggregation? = nil,
            medianAbsoluteDeviation: Elastic.Elasticsearch.AggregationsMedianAbsoluteDeviationAggregation? = nil,
            min: Elastic.Elasticsearch.AggregationsMinAggregation? = nil,
            minBucket: Elastic.Elasticsearch.AggregationsMinBucketAggregation? = nil,
            missing: Elastic.Elasticsearch.AggregationsMissingAggregation? = nil,
            movingAvg: Elastic.Elasticsearch.AggregationsMovingAverageAggregation? = nil,
            movingPercentiles: Elastic.Elasticsearch.AggregationsMovingPercentilesAggregation? = nil,
            movingFn: Elastic.Elasticsearch.AggregationsMovingFunctionAggregation? = nil,
            multiTerms: Elastic.Elasticsearch.AggregationsMultiTermsAggregation? = nil,
            nested: Elastic.Elasticsearch.AggregationsNestedAggregation? = nil,
            normalize: Elastic.Elasticsearch.AggregationsNormalizeAggregation? = nil,
            parent: Elastic.Elasticsearch.AggregationsParentAggregation? = nil,
            percentileRanks: Elastic.Elasticsearch.AggregationsPercentileRanksAggregation? = nil,
            percentiles: Elastic.Elasticsearch.AggregationsPercentilesAggregation? = nil,
            percentilesBucket: Elastic.Elasticsearch.AggregationsPercentilesBucketAggregation? = nil,
            range: Elastic.Elasticsearch.AggregationsRangeAggregation? = nil,
            rareTerms: Elastic.Elasticsearch.AggregationsRareTermsAggregation? = nil,
            rate: Elastic.Elasticsearch.AggregationsRateAggregation? = nil,
            roaringBitmap: Elastic.Elasticsearch.AggregationsRoaringBitmapAggregation? = nil,
            reverseNested: Elastic.Elasticsearch.AggregationsReverseNestedAggregation? = nil,
            randomSampler: Elastic.Elasticsearch.AggregationsRandomSamplerAggregation? = nil,
            sampler: Elastic.Elasticsearch.AggregationsSamplerAggregation? = nil,
            scriptedMetric: Elastic.Elasticsearch.AggregationsScriptedMetricAggregation? = nil,
            serialDiff: Elastic.Elasticsearch.AggregationsSerialDifferencingAggregation? = nil,
            significantTerms: Elastic.Elasticsearch.AggregationsSignificantTermsAggregation? = nil,
            significantText: Elastic.Elasticsearch.AggregationsSignificantTextAggregation? = nil,
            stats: Elastic.Elasticsearch.AggregationsStatsAggregation? = nil,
            statsBucket: Elastic.Elasticsearch.AggregationsStatsBucketAggregation? = nil,
            stringStats: Elastic.Elasticsearch.AggregationsStringStatsAggregation? = nil,
            sum: Elastic.Elasticsearch.AggregationsSumAggregation? = nil,
            sumBucket: Elastic.Elasticsearch.AggregationsSumBucketAggregation? = nil,
            terms: Elastic.Elasticsearch.AggregationsTermsAggregation? = nil,
            timeSeries: Elastic.Elasticsearch.AggregationsTimeSeriesAggregation? = nil,
            topHits: Elastic.Elasticsearch.AggregationsTopHitsAggregation? = nil,
            tTest: Elastic.Elasticsearch.AggregationsTTestAggregation? = nil,
            topMetrics: Elastic.Elasticsearch.AggregationsTopMetricsAggregation? = nil,
            valueCount: Elastic.Elasticsearch.AggregationsValueCountAggregation? = nil,
            weightedAvg: Elastic.Elasticsearch.AggregationsWeightedAverageAggregation? = nil,
            variableWidthHistogram: Elastic.Elasticsearch.AggregationsVariableWidthHistogramAggregation? = nil
        ) {
            self.aggregations = aggregations
            self.meta = meta
            self.adjacencyMatrix = adjacencyMatrix
            self.autoDateHistogram = autoDateHistogram
            self.avg = avg
            self.avgBucket = avgBucket
            self.boxplot = boxplot
            self.bucketScript = bucketScript
            self.bucketSelector = bucketSelector
            self.bucketSort = bucketSort
            self.bucketCountKsTest = bucketCountKsTest
            self.bucketCorrelation = bucketCorrelation
            self.cardinality = cardinality
            self.cartesianBounds = cartesianBounds
            self.cartesianCentroid = cartesianCentroid
            self.categorizeText = categorizeText
            self.changePoint = changePoint
            self.children = children
            self.composite = composite
            self.cumulativeCardinality = cumulativeCardinality
            self.cumulativeSum = cumulativeSum
            self.dateHistogram = dateHistogram
            self.dateRange = dateRange
            self.derivative = derivative
            self.diversifiedSampler = diversifiedSampler
            self.extendedStats = extendedStats
            self.extendedStatsBucket = extendedStatsBucket
            self.frequentItemSets = frequentItemSets
            self.filter = filter
            self.filters = filters
            self.geoBounds = geoBounds
            self.geoCentroid = geoCentroid
            self.geoDistance = geoDistance
            self.geohashGrid = geohashGrid
            self.geoLine = geoLine
            self.geotileGrid = geotileGrid
            self.geohexGrid = geohexGrid
            self.global = global
            self.histogram = histogram
            self.ipRange = ipRange
            self.ipPrefix = ipPrefix
            self.inference = inference
            self.line = line
            self.matrixStats = matrixStats
            self.max = max
            self.maxBucket = maxBucket
            self.medianAbsoluteDeviation = medianAbsoluteDeviation
            self.min = min
            self.minBucket = minBucket
            self.missing = missing
            self.movingAvg = movingAvg
            self.movingPercentiles = movingPercentiles
            self.movingFn = movingFn
            self.multiTerms = multiTerms
            self.nested = nested
            self.normalize = normalize
            self.parent = parent
            self.percentileRanks = percentileRanks
            self.percentiles = percentiles
            self.percentilesBucket = percentilesBucket
            self.range = range
            self.rareTerms = rareTerms
            self.rate = rate
            self.roaringBitmap = roaringBitmap
            self.reverseNested = reverseNested
            self.randomSampler = randomSampler
            self.sampler = sampler
            self.scriptedMetric = scriptedMetric
            self.serialDiff = serialDiff
            self.significantTerms = significantTerms
            self.significantText = significantText
            self.stats = stats
            self.statsBucket = statsBucket
            self.stringStats = stringStats
            self.sum = sum
            self.sumBucket = sumBucket
            self.terms = terms
            self.timeSeries = timeSeries
            self.topHits = topHits
            self.tTest = tTest
            self.topMetrics = topMetrics
            self.valueCount = valueCount
            self.weightedAvg = weightedAvg
            self.variableWidthHistogram = variableWidthHistogram
        }
    }
}
