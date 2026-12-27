public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON

extension Elastic.Elasticsearch {
    public enum AggregationsAggregate: Hashable, Sendable, JSON.Coded {
        indirect case aggregationsCardinalityAggregate(Elastic.Elasticsearch.AggregationsCardinalityAggregate)
        indirect case aggregationsHdrPercentilesAggregate(Elastic.Elasticsearch.AggregationsHdrPercentilesAggregate)
        indirect case aggregationsHdrPercentileRanksAggregate(Elastic.Elasticsearch.AggregationsHdrPercentileRanksAggregate)
        indirect case aggregationsTDigestPercentilesAggregate(Elastic.Elasticsearch.AggregationsTDigestPercentilesAggregate)
        indirect case aggregationsTDigestPercentileRanksAggregate(Elastic.Elasticsearch.AggregationsTDigestPercentileRanksAggregate)
        indirect case aggregationsPercentilesBucketAggregate(Elastic.Elasticsearch.AggregationsPercentilesBucketAggregate)
        indirect case aggregationsMedianAbsoluteDeviationAggregate(Elastic.Elasticsearch.AggregationsMedianAbsoluteDeviationAggregate)
        indirect case aggregationsMinAggregate(Elastic.Elasticsearch.AggregationsMinAggregate)
        indirect case aggregationsMaxAggregate(Elastic.Elasticsearch.AggregationsMaxAggregate)
        indirect case aggregationsSumAggregate(Elastic.Elasticsearch.AggregationsSumAggregate)
        indirect case aggregationsAvgAggregate(Elastic.Elasticsearch.AggregationsAvgAggregate)
        indirect case aggregationsWeightedAvgAggregate(Elastic.Elasticsearch.AggregationsWeightedAvgAggregate)
        indirect case aggregationsValueCountAggregate(Elastic.Elasticsearch.AggregationsValueCountAggregate)
        indirect case aggregationsSimpleValueAggregate(Elastic.Elasticsearch.AggregationsSimpleValueAggregate)
        indirect case aggregationsDerivativeAggregate(Elastic.Elasticsearch.AggregationsDerivativeAggregate)
        indirect case aggregationsBucketMetricValueAggregate(Elastic.Elasticsearch.AggregationsBucketMetricValueAggregate)
        indirect case aggregationsChangePointAggregate(Elastic.Elasticsearch.AggregationsChangePointAggregate)
        indirect case aggregationsStatsAggregate(Elastic.Elasticsearch.AggregationsStatsAggregate)
        indirect case aggregationsStatsBucketAggregate(Elastic.Elasticsearch.AggregationsStatsBucketAggregate)
        indirect case aggregationsExtendedStatsAggregate(Elastic.Elasticsearch.AggregationsExtendedStatsAggregate)
        indirect case aggregationsExtendedStatsBucketAggregate(Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate)
        indirect case aggregationsCartesianBoundsAggregate(Elastic.Elasticsearch.AggregationsCartesianBoundsAggregate)
        indirect case aggregationsCartesianCentroidAggregate(Elastic.Elasticsearch.AggregationsCartesianCentroidAggregate)
        indirect case aggregationsGeoBoundsAggregate(Elastic.Elasticsearch.AggregationsGeoBoundsAggregate)
        indirect case aggregationsGeoCentroidAggregate(Elastic.Elasticsearch.AggregationsGeoCentroidAggregate)
        indirect case aggregationsHistogramAggregate(Elastic.Elasticsearch.AggregationsHistogramAggregate)
        indirect case aggregationsDateHistogramAggregate(Elastic.Elasticsearch.AggregationsDateHistogramAggregate)
        indirect case aggregationsAutoDateHistogramAggregate(Elastic.Elasticsearch.AggregationsAutoDateHistogramAggregate)
        indirect case aggregationsVariableWidthHistogramAggregate(Elastic.Elasticsearch.AggregationsVariableWidthHistogramAggregate)
        indirect case aggregationsStringTermsAggregate(Elastic.Elasticsearch.AggregationsStringTermsAggregate)
        indirect case aggregationsLongTermsAggregate(Elastic.Elasticsearch.AggregationsLongTermsAggregate)
        indirect case aggregationsDoubleTermsAggregate(Elastic.Elasticsearch.AggregationsDoubleTermsAggregate)
        indirect case aggregationsUnmappedTermsAggregate(Elastic.Elasticsearch.AggregationsUnmappedTermsAggregate)
        indirect case aggregationsLongRareTermsAggregate(Elastic.Elasticsearch.AggregationsLongRareTermsAggregate)
        indirect case aggregationsStringRareTermsAggregate(Elastic.Elasticsearch.AggregationsStringRareTermsAggregate)
        indirect case aggregationsUnmappedRareTermsAggregate(Elastic.Elasticsearch.AggregationsUnmappedRareTermsAggregate)
        indirect case aggregationsMultiTermsAggregate(Elastic.Elasticsearch.AggregationsMultiTermsAggregate)
        indirect case aggregationsMissingAggregate(Elastic.Elasticsearch.AggregationsMissingAggregate)
        indirect case aggregationsNestedAggregate(Elastic.Elasticsearch.AggregationsNestedAggregate)
        indirect case aggregationsReverseNestedAggregate(Elastic.Elasticsearch.AggregationsReverseNestedAggregate)
        indirect case aggregationsGlobalAggregate(Elastic.Elasticsearch.AggregationsGlobalAggregate)
        indirect case aggregationsFilterAggregate(Elastic.Elasticsearch.AggregationsFilterAggregate)
        indirect case aggregationsChildrenAggregate(Elastic.Elasticsearch.AggregationsChildrenAggregate)
        indirect case aggregationsParentAggregate(Elastic.Elasticsearch.AggregationsParentAggregate)
        indirect case aggregationsSamplerAggregate(Elastic.Elasticsearch.AggregationsSamplerAggregate)
        indirect case aggregationsUnmappedSamplerAggregate(Elastic.Elasticsearch.AggregationsUnmappedSamplerAggregate)
        indirect case aggregationsGeoHashGridAggregate(Elastic.Elasticsearch.AggregationsGeoHashGridAggregate)
        indirect case aggregationsGeoTileGridAggregate(Elastic.Elasticsearch.AggregationsGeoTileGridAggregate)
        indirect case aggregationsGeoHexGridAggregate(Elastic.Elasticsearch.AggregationsGeoHexGridAggregate)
        indirect case aggregationsRangeAggregate(Elastic.Elasticsearch.AggregationsRangeAggregate)
        indirect case aggregationsDateRangeAggregate(Elastic.Elasticsearch.AggregationsDateRangeAggregate)
        indirect case aggregationsGeoDistanceAggregate(Elastic.Elasticsearch.AggregationsGeoDistanceAggregate)
        indirect case aggregationsIpRangeAggregate(Elastic.Elasticsearch.AggregationsIpRangeAggregate)
        indirect case aggregationsIpPrefixAggregate(Elastic.Elasticsearch.AggregationsIpPrefixAggregate)
        indirect case aggregationsFiltersAggregate(Elastic.Elasticsearch.AggregationsFiltersAggregate)
        indirect case aggregationsAdjacencyMatrixAggregate(Elastic.Elasticsearch.AggregationsAdjacencyMatrixAggregate)
        indirect case aggregationsSignificantLongTermsAggregate(Elastic.Elasticsearch.AggregationsSignificantLongTermsAggregate)
        indirect case aggregationsSignificantStringTermsAggregate(Elastic.Elasticsearch.AggregationsSignificantStringTermsAggregate)
        indirect case aggregationsUnmappedSignificantTermsAggregate(Elastic.Elasticsearch.AggregationsUnmappedSignificantTermsAggregate)
        indirect case aggregationsCompositeAggregate(Elastic.Elasticsearch.AggregationsCompositeAggregate)
        indirect case aggregationsFrequentItemSetsAggregate(Elastic.Elasticsearch.AggregationsFrequentItemSetsAggregate)
        indirect case aggregationsTimeSeriesAggregate(Elastic.Elasticsearch.AggregationsTimeSeriesAggregate)
        indirect case aggregationsScriptedMetricAggregate(Elastic.Elasticsearch.AggregationsScriptedMetricAggregate)
        indirect case aggregationsTopHitsAggregate(Elastic.Elasticsearch.AggregationsTopHitsAggregate)
        indirect case aggregationsInferenceAggregate(Elastic.Elasticsearch.AggregationsInferenceAggregate)
        indirect case aggregationsStringStatsAggregate(Elastic.Elasticsearch.AggregationsStringStatsAggregate)
        indirect case aggregationsBoxPlotAggregate(Elastic.Elasticsearch.AggregationsBoxPlotAggregate)
        indirect case aggregationsTopMetricsAggregate(Elastic.Elasticsearch.AggregationsTopMetricsAggregate)
        indirect case aggregationsTTestAggregate(Elastic.Elasticsearch.AggregationsTTestAggregate)
        indirect case aggregationsRateAggregate(Elastic.Elasticsearch.AggregationsRateAggregate)
        indirect case aggregationsRoaringBitmapAggregate(Elastic.Elasticsearch.AggregationsRoaringBitmapAggregate)
        indirect case aggregationsCumulativeCardinalityAggregate(Elastic.Elasticsearch.AggregationsCumulativeCardinalityAggregate)
        indirect case aggregationsMatrixStatsAggregate(Elastic.Elasticsearch.AggregationsMatrixStatsAggregate)
        indirect case aggregationsGeoLineAggregate(Elastic.Elasticsearch.AggregationsGeoLineAggregate)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsAggregate {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject
                    && Elastic.Elasticsearch.has(
                        json,
                        [
                            "count",
                            "min",
                            "max",
                            "avg",
                            "sum",
                            "sum_of_squares",
                            "variance",
                            "variance_population",
                            "variance_sampling",
                            "std_deviation",
                            "std_deviation_population",
                            "std_deviation_sampling",
                        ]
                    )
                {
                    do throws(JSON.Error) {
                        return .aggregationsExtendedStatsAggregate(try Elastic.Elasticsearch.AggregationsExtendedStatsAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject
                    && Elastic.Elasticsearch.has(
                        json,
                        [
                            "count",
                            "min",
                            "max",
                            "avg",
                            "sum",
                            "sum_of_squares",
                            "variance",
                            "variance_population",
                            "variance_sampling",
                            "std_deviation",
                            "std_deviation_population",
                            "std_deviation_sampling",
                        ]
                    )
                {
                    return .aggregationsExtendedStatsBucketAggregate(try Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.coder.parse(json: json))
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["min", "max", "q1", "q2", "q3", "lower", "upper"]) {
                    return .aggregationsBoxPlotAggregate(try Elastic.Elasticsearch.AggregationsBoxPlotAggregate.coder.parse(json: json))
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["count", "min", "max", "avg", "sum"]) {
                    do throws(JSON.Error) {
                        return .aggregationsStatsAggregate(try Elastic.Elasticsearch.AggregationsStatsAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["count", "min", "max", "avg", "sum"]) {
                    return .aggregationsStatsBucketAggregate(try Elastic.Elasticsearch.AggregationsStatsBucketAggregate.coder.parse(json: json))
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["count", "min_length", "max_length", "avg_length", "entropy"]) {
                    return .aggregationsStringStatsAggregate(try Elastic.Elasticsearch.AggregationsStringStatsAggregate.coder.parse(json: json))
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["type", "geometry", "properties"]) {
                    return .aggregationsGeoLineAggregate(try Elastic.Elasticsearch.AggregationsGeoLineAggregate.coder.parse(json: json))
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["value", "keys"]) {
                    return .aggregationsBucketMetricValueAggregate(try Elastic.Elasticsearch.AggregationsBucketMetricValueAggregate.coder.parse(json: json))
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets", "interval"]) {
                    return .aggregationsAutoDateHistogramAggregate(try Elastic.Elasticsearch.AggregationsAutoDateHistogramAggregate.coder.parse(json: json))
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .aggregationsCardinalityAggregate(try Elastic.Elasticsearch.AggregationsCardinalityAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["values"]) {
                    do throws(JSON.Error) {
                        return .aggregationsHdrPercentilesAggregate(try Elastic.Elasticsearch.AggregationsHdrPercentilesAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["values"]) {
                    do throws(JSON.Error) {
                        return .aggregationsHdrPercentileRanksAggregate(try Elastic.Elasticsearch.AggregationsHdrPercentileRanksAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["values"]) {
                    do throws(JSON.Error) {
                        return .aggregationsTDigestPercentilesAggregate(try Elastic.Elasticsearch.AggregationsTDigestPercentilesAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["values"]) {
                    do throws(JSON.Error) {
                        return .aggregationsTDigestPercentileRanksAggregate(try Elastic.Elasticsearch.AggregationsTDigestPercentileRanksAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["values"]) {
                    return .aggregationsPercentilesBucketAggregate(try Elastic.Elasticsearch.AggregationsPercentilesBucketAggregate.coder.parse(json: json))
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .aggregationsMedianAbsoluteDeviationAggregate(try Elastic.Elasticsearch.AggregationsMedianAbsoluteDeviationAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .aggregationsMinAggregate(try Elastic.Elasticsearch.AggregationsMinAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .aggregationsMaxAggregate(try Elastic.Elasticsearch.AggregationsMaxAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .aggregationsSumAggregate(try Elastic.Elasticsearch.AggregationsSumAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .aggregationsAvgAggregate(try Elastic.Elasticsearch.AggregationsAvgAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .aggregationsWeightedAvgAggregate(try Elastic.Elasticsearch.AggregationsWeightedAvgAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .aggregationsValueCountAggregate(try Elastic.Elasticsearch.AggregationsValueCountAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .aggregationsSimpleValueAggregate(try Elastic.Elasticsearch.AggregationsSimpleValueAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .aggregationsDerivativeAggregate(try Elastic.Elasticsearch.AggregationsDerivativeAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["type"]) {
                    return .aggregationsChangePointAggregate(try Elastic.Elasticsearch.AggregationsChangePointAggregate.coder.parse(json: json))
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["count"]) {
                    do throws(JSON.Error) {
                        return .aggregationsCartesianCentroidAggregate(try Elastic.Elasticsearch.AggregationsCartesianCentroidAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["count"]) {
                    return .aggregationsGeoCentroidAggregate(try Elastic.Elasticsearch.AggregationsGeoCentroidAggregate.coder.parse(json: json))
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsHistogramAggregate(try Elastic.Elasticsearch.AggregationsHistogramAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsDateHistogramAggregate(try Elastic.Elasticsearch.AggregationsDateHistogramAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsVariableWidthHistogramAggregate(try Elastic.Elasticsearch.AggregationsVariableWidthHistogramAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsStringTermsAggregate(try Elastic.Elasticsearch.AggregationsStringTermsAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsLongTermsAggregate(try Elastic.Elasticsearch.AggregationsLongTermsAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsDoubleTermsAggregate(try Elastic.Elasticsearch.AggregationsDoubleTermsAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsUnmappedTermsAggregate(try Elastic.Elasticsearch.AggregationsUnmappedTermsAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsLongRareTermsAggregate(try Elastic.Elasticsearch.AggregationsLongRareTermsAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsStringRareTermsAggregate(try Elastic.Elasticsearch.AggregationsStringRareTermsAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsUnmappedRareTermsAggregate(try Elastic.Elasticsearch.AggregationsUnmappedRareTermsAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsMultiTermsAggregate(try Elastic.Elasticsearch.AggregationsMultiTermsAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["doc_count"]) {
                    do throws(JSON.Error) {
                        return .aggregationsMissingAggregate(try Elastic.Elasticsearch.AggregationsMissingAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["doc_count"]) {
                    do throws(JSON.Error) {
                        return .aggregationsNestedAggregate(try Elastic.Elasticsearch.AggregationsNestedAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["doc_count"]) {
                    do throws(JSON.Error) {
                        return .aggregationsReverseNestedAggregate(try Elastic.Elasticsearch.AggregationsReverseNestedAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["doc_count"]) {
                    do throws(JSON.Error) {
                        return .aggregationsGlobalAggregate(try Elastic.Elasticsearch.AggregationsGlobalAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["doc_count"]) {
                    do throws(JSON.Error) {
                        return .aggregationsFilterAggregate(try Elastic.Elasticsearch.AggregationsFilterAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["doc_count"]) {
                    do throws(JSON.Error) {
                        return .aggregationsChildrenAggregate(try Elastic.Elasticsearch.AggregationsChildrenAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["doc_count"]) {
                    do throws(JSON.Error) {
                        return .aggregationsParentAggregate(try Elastic.Elasticsearch.AggregationsParentAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["doc_count"]) {
                    do throws(JSON.Error) {
                        return .aggregationsSamplerAggregate(try Elastic.Elasticsearch.AggregationsSamplerAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["doc_count"]) {
                    do throws(JSON.Error) {
                        return .aggregationsUnmappedSamplerAggregate(try Elastic.Elasticsearch.AggregationsUnmappedSamplerAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsGeoHashGridAggregate(try Elastic.Elasticsearch.AggregationsGeoHashGridAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsGeoTileGridAggregate(try Elastic.Elasticsearch.AggregationsGeoTileGridAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsGeoHexGridAggregate(try Elastic.Elasticsearch.AggregationsGeoHexGridAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsRangeAggregate(try Elastic.Elasticsearch.AggregationsRangeAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsDateRangeAggregate(try Elastic.Elasticsearch.AggregationsDateRangeAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsGeoDistanceAggregate(try Elastic.Elasticsearch.AggregationsGeoDistanceAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsIpRangeAggregate(try Elastic.Elasticsearch.AggregationsIpRangeAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsIpPrefixAggregate(try Elastic.Elasticsearch.AggregationsIpPrefixAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsFiltersAggregate(try Elastic.Elasticsearch.AggregationsFiltersAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsAdjacencyMatrixAggregate(try Elastic.Elasticsearch.AggregationsAdjacencyMatrixAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsSignificantLongTermsAggregate(try Elastic.Elasticsearch.AggregationsSignificantLongTermsAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsSignificantStringTermsAggregate(try Elastic.Elasticsearch.AggregationsSignificantStringTermsAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsUnmappedSignificantTermsAggregate(try Elastic.Elasticsearch.AggregationsUnmappedSignificantTermsAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsCompositeAggregate(try Elastic.Elasticsearch.AggregationsCompositeAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsFrequentItemSetsAggregate(try Elastic.Elasticsearch.AggregationsFrequentItemSetsAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    return .aggregationsTimeSeriesAggregate(try Elastic.Elasticsearch.AggregationsTimeSeriesAggregate.coder.parse(json: json))
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .aggregationsScriptedMetricAggregate(try Elastic.Elasticsearch.AggregationsScriptedMetricAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["hits"]) { return .aggregationsTopHitsAggregate(try Elastic.Elasticsearch.AggregationsTopHitsAggregate.coder.parse(json: json)) }
                if json.isObject && Elastic.Elasticsearch.has(json, ["top"]) {
                    return .aggregationsTopMetricsAggregate(try Elastic.Elasticsearch.AggregationsTopMetricsAggregate.coder.parse(json: json))
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .aggregationsTTestAggregate(try Elastic.Elasticsearch.AggregationsTTestAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .aggregationsRateAggregate(try Elastic.Elasticsearch.AggregationsRateAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .aggregationsRoaringBitmapAggregate(try Elastic.Elasticsearch.AggregationsRoaringBitmapAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["value"]) {
                    return .aggregationsCumulativeCardinalityAggregate(try Elastic.Elasticsearch.AggregationsCumulativeCardinalityAggregate.coder.parse(json: json))
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["doc_count"]) {
                    return .aggregationsMatrixStatsAggregate(try Elastic.Elasticsearch.AggregationsMatrixStatsAggregate.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .aggregationsCartesianBoundsAggregate(try Elastic.Elasticsearch.AggregationsCartesianBoundsAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .aggregationsGeoBoundsAggregate(try Elastic.Elasticsearch.AggregationsGeoBoundsAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .aggregationsInferenceAggregate(try Elastic.Elasticsearch.AggregationsInferenceAggregate.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aggregationsCardinalityAggregate(let value): try Elastic.Elasticsearch.AggregationsCardinalityAggregate.coder.json(value)
                case .aggregationsHdrPercentilesAggregate(let value): try Elastic.Elasticsearch.AggregationsHdrPercentilesAggregate.coder.json(value)
                case .aggregationsHdrPercentileRanksAggregate(let value): try Elastic.Elasticsearch.AggregationsHdrPercentileRanksAggregate.coder.json(value)
                case .aggregationsTDigestPercentilesAggregate(let value): try Elastic.Elasticsearch.AggregationsTDigestPercentilesAggregate.coder.json(value)
                case .aggregationsTDigestPercentileRanksAggregate(let value): try Elastic.Elasticsearch.AggregationsTDigestPercentileRanksAggregate.coder.json(value)
                case .aggregationsPercentilesBucketAggregate(let value): try Elastic.Elasticsearch.AggregationsPercentilesBucketAggregate.coder.json(value)
                case .aggregationsMedianAbsoluteDeviationAggregate(let value): try Elastic.Elasticsearch.AggregationsMedianAbsoluteDeviationAggregate.coder.json(value)
                case .aggregationsMinAggregate(let value): try Elastic.Elasticsearch.AggregationsMinAggregate.coder.json(value)
                case .aggregationsMaxAggregate(let value): try Elastic.Elasticsearch.AggregationsMaxAggregate.coder.json(value)
                case .aggregationsSumAggregate(let value): try Elastic.Elasticsearch.AggregationsSumAggregate.coder.json(value)
                case .aggregationsAvgAggregate(let value): try Elastic.Elasticsearch.AggregationsAvgAggregate.coder.json(value)
                case .aggregationsWeightedAvgAggregate(let value): try Elastic.Elasticsearch.AggregationsWeightedAvgAggregate.coder.json(value)
                case .aggregationsValueCountAggregate(let value): try Elastic.Elasticsearch.AggregationsValueCountAggregate.coder.json(value)
                case .aggregationsSimpleValueAggregate(let value): try Elastic.Elasticsearch.AggregationsSimpleValueAggregate.coder.json(value)
                case .aggregationsDerivativeAggregate(let value): try Elastic.Elasticsearch.AggregationsDerivativeAggregate.coder.json(value)
                case .aggregationsBucketMetricValueAggregate(let value): try Elastic.Elasticsearch.AggregationsBucketMetricValueAggregate.coder.json(value)
                case .aggregationsChangePointAggregate(let value): try Elastic.Elasticsearch.AggregationsChangePointAggregate.coder.json(value)
                case .aggregationsStatsAggregate(let value): try Elastic.Elasticsearch.AggregationsStatsAggregate.coder.json(value)
                case .aggregationsStatsBucketAggregate(let value): try Elastic.Elasticsearch.AggregationsStatsBucketAggregate.coder.json(value)
                case .aggregationsExtendedStatsAggregate(let value): try Elastic.Elasticsearch.AggregationsExtendedStatsAggregate.coder.json(value)
                case .aggregationsExtendedStatsBucketAggregate(let value): try Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.coder.json(value)
                case .aggregationsCartesianBoundsAggregate(let value): try Elastic.Elasticsearch.AggregationsCartesianBoundsAggregate.coder.json(value)
                case .aggregationsCartesianCentroidAggregate(let value): try Elastic.Elasticsearch.AggregationsCartesianCentroidAggregate.coder.json(value)
                case .aggregationsGeoBoundsAggregate(let value): try Elastic.Elasticsearch.AggregationsGeoBoundsAggregate.coder.json(value)
                case .aggregationsGeoCentroidAggregate(let value): try Elastic.Elasticsearch.AggregationsGeoCentroidAggregate.coder.json(value)
                case .aggregationsHistogramAggregate(let value): try Elastic.Elasticsearch.AggregationsHistogramAggregate.coder.json(value)
                case .aggregationsDateHistogramAggregate(let value): try Elastic.Elasticsearch.AggregationsDateHistogramAggregate.coder.json(value)
                case .aggregationsAutoDateHistogramAggregate(let value): try Elastic.Elasticsearch.AggregationsAutoDateHistogramAggregate.coder.json(value)
                case .aggregationsVariableWidthHistogramAggregate(let value): try Elastic.Elasticsearch.AggregationsVariableWidthHistogramAggregate.coder.json(value)
                case .aggregationsStringTermsAggregate(let value): try Elastic.Elasticsearch.AggregationsStringTermsAggregate.coder.json(value)
                case .aggregationsLongTermsAggregate(let value): try Elastic.Elasticsearch.AggregationsLongTermsAggregate.coder.json(value)
                case .aggregationsDoubleTermsAggregate(let value): try Elastic.Elasticsearch.AggregationsDoubleTermsAggregate.coder.json(value)
                case .aggregationsUnmappedTermsAggregate(let value): try Elastic.Elasticsearch.AggregationsUnmappedTermsAggregate.coder.json(value)
                case .aggregationsLongRareTermsAggregate(let value): try Elastic.Elasticsearch.AggregationsLongRareTermsAggregate.coder.json(value)
                case .aggregationsStringRareTermsAggregate(let value): try Elastic.Elasticsearch.AggregationsStringRareTermsAggregate.coder.json(value)
                case .aggregationsUnmappedRareTermsAggregate(let value): try Elastic.Elasticsearch.AggregationsUnmappedRareTermsAggregate.coder.json(value)
                case .aggregationsMultiTermsAggregate(let value): try Elastic.Elasticsearch.AggregationsMultiTermsAggregate.coder.json(value)
                case .aggregationsMissingAggregate(let value): try Elastic.Elasticsearch.AggregationsMissingAggregate.coder.json(value)
                case .aggregationsNestedAggregate(let value): try Elastic.Elasticsearch.AggregationsNestedAggregate.coder.json(value)
                case .aggregationsReverseNestedAggregate(let value): try Elastic.Elasticsearch.AggregationsReverseNestedAggregate.coder.json(value)
                case .aggregationsGlobalAggregate(let value): try Elastic.Elasticsearch.AggregationsGlobalAggregate.coder.json(value)
                case .aggregationsFilterAggregate(let value): try Elastic.Elasticsearch.AggregationsFilterAggregate.coder.json(value)
                case .aggregationsChildrenAggregate(let value): try Elastic.Elasticsearch.AggregationsChildrenAggregate.coder.json(value)
                case .aggregationsParentAggregate(let value): try Elastic.Elasticsearch.AggregationsParentAggregate.coder.json(value)
                case .aggregationsSamplerAggregate(let value): try Elastic.Elasticsearch.AggregationsSamplerAggregate.coder.json(value)
                case .aggregationsUnmappedSamplerAggregate(let value): try Elastic.Elasticsearch.AggregationsUnmappedSamplerAggregate.coder.json(value)
                case .aggregationsGeoHashGridAggregate(let value): try Elastic.Elasticsearch.AggregationsGeoHashGridAggregate.coder.json(value)
                case .aggregationsGeoTileGridAggregate(let value): try Elastic.Elasticsearch.AggregationsGeoTileGridAggregate.coder.json(value)
                case .aggregationsGeoHexGridAggregate(let value): try Elastic.Elasticsearch.AggregationsGeoHexGridAggregate.coder.json(value)
                case .aggregationsRangeAggregate(let value): try Elastic.Elasticsearch.AggregationsRangeAggregate.coder.json(value)
                case .aggregationsDateRangeAggregate(let value): try Elastic.Elasticsearch.AggregationsDateRangeAggregate.coder.json(value)
                case .aggregationsGeoDistanceAggregate(let value): try Elastic.Elasticsearch.AggregationsGeoDistanceAggregate.coder.json(value)
                case .aggregationsIpRangeAggregate(let value): try Elastic.Elasticsearch.AggregationsIpRangeAggregate.coder.json(value)
                case .aggregationsIpPrefixAggregate(let value): try Elastic.Elasticsearch.AggregationsIpPrefixAggregate.coder.json(value)
                case .aggregationsFiltersAggregate(let value): try Elastic.Elasticsearch.AggregationsFiltersAggregate.coder.json(value)
                case .aggregationsAdjacencyMatrixAggregate(let value): try Elastic.Elasticsearch.AggregationsAdjacencyMatrixAggregate.coder.json(value)
                case .aggregationsSignificantLongTermsAggregate(let value): try Elastic.Elasticsearch.AggregationsSignificantLongTermsAggregate.coder.json(value)
                case .aggregationsSignificantStringTermsAggregate(let value): try Elastic.Elasticsearch.AggregationsSignificantStringTermsAggregate.coder.json(value)
                case .aggregationsUnmappedSignificantTermsAggregate(let value): try Elastic.Elasticsearch.AggregationsUnmappedSignificantTermsAggregate.coder.json(value)
                case .aggregationsCompositeAggregate(let value): try Elastic.Elasticsearch.AggregationsCompositeAggregate.coder.json(value)
                case .aggregationsFrequentItemSetsAggregate(let value): try Elastic.Elasticsearch.AggregationsFrequentItemSetsAggregate.coder.json(value)
                case .aggregationsTimeSeriesAggregate(let value): try Elastic.Elasticsearch.AggregationsTimeSeriesAggregate.coder.json(value)
                case .aggregationsScriptedMetricAggregate(let value): try Elastic.Elasticsearch.AggregationsScriptedMetricAggregate.coder.json(value)
                case .aggregationsTopHitsAggregate(let value): try Elastic.Elasticsearch.AggregationsTopHitsAggregate.coder.json(value)
                case .aggregationsInferenceAggregate(let value): try Elastic.Elasticsearch.AggregationsInferenceAggregate.coder.json(value)
                case .aggregationsStringStatsAggregate(let value): try Elastic.Elasticsearch.AggregationsStringStatsAggregate.coder.json(value)
                case .aggregationsBoxPlotAggregate(let value): try Elastic.Elasticsearch.AggregationsBoxPlotAggregate.coder.json(value)
                case .aggregationsTopMetricsAggregate(let value): try Elastic.Elasticsearch.AggregationsTopMetricsAggregate.coder.json(value)
                case .aggregationsTTestAggregate(let value): try Elastic.Elasticsearch.AggregationsTTestAggregate.coder.json(value)
                case .aggregationsRateAggregate(let value): try Elastic.Elasticsearch.AggregationsRateAggregate.coder.json(value)
                case .aggregationsRoaringBitmapAggregate(let value): try Elastic.Elasticsearch.AggregationsRoaringBitmapAggregate.coder.json(value)
                case .aggregationsCumulativeCardinalityAggregate(let value): try Elastic.Elasticsearch.AggregationsCumulativeCardinalityAggregate.coder.json(value)
                case .aggregationsMatrixStatsAggregate(let value): try Elastic.Elasticsearch.AggregationsMatrixStatsAggregate.coder.json(value)
                case .aggregationsGeoLineAggregate(let value): try Elastic.Elasticsearch.AggregationsGeoLineAggregate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
