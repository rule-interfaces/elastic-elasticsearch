public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum MappingProperty: Hashable, Sendable, JSON.Coded {
        indirect case mappingBinaryProperty(Elastic.Elasticsearch.MappingBinaryProperty)
        indirect case mappingBooleanProperty(Elastic.Elasticsearch.MappingBooleanProperty)
        indirect case mappingDynamicProperty(Elastic.Elasticsearch.MappingDynamicProperty)
        indirect case mappingJoinProperty(Elastic.Elasticsearch.MappingJoinProperty)
        indirect case mappingKeywordProperty(Elastic.Elasticsearch.MappingKeywordProperty)
        indirect case mappingMatchOnlyTextProperty(Elastic.Elasticsearch.MappingMatchOnlyTextProperty)
        indirect case mappingPercolatorProperty(Elastic.Elasticsearch.MappingPercolatorProperty)
        indirect case mappingRankFeatureProperty(Elastic.Elasticsearch.MappingRankFeatureProperty)
        indirect case mappingRankFeaturesProperty(Elastic.Elasticsearch.MappingRankFeaturesProperty)
        indirect case mappingSearchAsYouTypeProperty(Elastic.Elasticsearch.MappingSearchAsYouTypeProperty)
        indirect case mappingTextProperty(Elastic.Elasticsearch.MappingTextProperty)
        indirect case mappingVersionProperty(Elastic.Elasticsearch.MappingVersionProperty)
        indirect case mappingWildcardProperty(Elastic.Elasticsearch.MappingWildcardProperty)
        indirect case mappingDateNanosProperty(Elastic.Elasticsearch.MappingDateNanosProperty)
        indirect case mappingDateProperty(Elastic.Elasticsearch.MappingDateProperty)
        indirect case mappingAggregateMetricDoubleProperty(Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty)
        indirect case mappingDenseVectorProperty(Elastic.Elasticsearch.MappingDenseVectorProperty)
        indirect case mappingFlattenedProperty(Elastic.Elasticsearch.MappingFlattenedProperty)
        indirect case mappingNestedProperty(Elastic.Elasticsearch.MappingNestedProperty)
        indirect case mappingObjectProperty(Elastic.Elasticsearch.MappingObjectProperty)
        indirect case mappingPassthroughObjectProperty(Elastic.Elasticsearch.MappingPassthroughObjectProperty)
        indirect case mappingRankVectorProperty(Elastic.Elasticsearch.MappingRankVectorProperty)
        indirect case mappingSemanticTextProperty(Elastic.Elasticsearch.MappingSemanticTextProperty)
        indirect case mappingSparseVectorProperty(Elastic.Elasticsearch.MappingSparseVectorProperty)
        indirect case mappingCompletionProperty(Elastic.Elasticsearch.MappingCompletionProperty)
        indirect case mappingConstantKeywordProperty(Elastic.Elasticsearch.MappingConstantKeywordProperty)
        indirect case mappingCountedKeywordProperty(Elastic.Elasticsearch.MappingCountedKeywordProperty)
        indirect case mappingFieldAliasProperty(Elastic.Elasticsearch.MappingFieldAliasProperty)
        indirect case mappingHistogramProperty(Elastic.Elasticsearch.MappingHistogramProperty)
        indirect case mappingExponentialHistogramProperty(Elastic.Elasticsearch.MappingExponentialHistogramProperty)
        indirect case mappingIpProperty(Elastic.Elasticsearch.MappingIpProperty)
        indirect case mappingMurmur3HashProperty(Elastic.Elasticsearch.MappingMurmur3HashProperty)
        indirect case mappingTokenCountProperty(Elastic.Elasticsearch.MappingTokenCountProperty)
        indirect case mappingGeoPointProperty(Elastic.Elasticsearch.MappingGeoPointProperty)
        indirect case mappingGeoShapeProperty(Elastic.Elasticsearch.MappingGeoShapeProperty)
        indirect case mappingPointProperty(Elastic.Elasticsearch.MappingPointProperty)
        indirect case mappingShapeProperty(Elastic.Elasticsearch.MappingShapeProperty)
        indirect case mappingByteNumberProperty(Elastic.Elasticsearch.MappingByteNumberProperty)
        indirect case mappingDoubleNumberProperty(Elastic.Elasticsearch.MappingDoubleNumberProperty)
        indirect case mappingFloatNumberProperty(Elastic.Elasticsearch.MappingFloatNumberProperty)
        indirect case mappingHalfFloatNumberProperty(Elastic.Elasticsearch.MappingHalfFloatNumberProperty)
        indirect case mappingIntegerNumberProperty(Elastic.Elasticsearch.MappingIntegerNumberProperty)
        indirect case mappingLongNumberProperty(Elastic.Elasticsearch.MappingLongNumberProperty)
        indirect case mappingScaledFloatNumberProperty(Elastic.Elasticsearch.MappingScaledFloatNumberProperty)
        indirect case mappingShortNumberProperty(Elastic.Elasticsearch.MappingShortNumberProperty)
        indirect case mappingUnsignedLongNumberProperty(Elastic.Elasticsearch.MappingUnsignedLongNumberProperty)
        indirect case mappingDateRangeProperty(Elastic.Elasticsearch.MappingDateRangeProperty)
        indirect case mappingDoubleRangeProperty(Elastic.Elasticsearch.MappingDoubleRangeProperty)
        indirect case mappingFloatRangeProperty(Elastic.Elasticsearch.MappingFloatRangeProperty)
        indirect case mappingIntegerRangeProperty(Elastic.Elasticsearch.MappingIntegerRangeProperty)
        indirect case mappingIpRangeProperty(Elastic.Elasticsearch.MappingIpRangeProperty)
        indirect case mappingLongRangeProperty(Elastic.Elasticsearch.MappingLongRangeProperty)
        indirect case mappingIcuCollationProperty(Elastic.Elasticsearch.MappingIcuCollationProperty)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.MappingProperty {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("aggregate_metric_double") {
                    return .mappingAggregateMetricDoubleProperty(try Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("binary") { return .mappingBinaryProperty(try Elastic.Elasticsearch.MappingBinaryProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("boolean") { return .mappingBooleanProperty(try Elastic.Elasticsearch.MappingBooleanProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("{dynamic_type}") { return .mappingDynamicProperty(try Elastic.Elasticsearch.MappingDynamicProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("join") { return .mappingJoinProperty(try Elastic.Elasticsearch.MappingJoinProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("keyword") { return .mappingKeywordProperty(try Elastic.Elasticsearch.MappingKeywordProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("match_only_text") { return .mappingMatchOnlyTextProperty(try Elastic.Elasticsearch.MappingMatchOnlyTextProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("percolator") { return .mappingPercolatorProperty(try Elastic.Elasticsearch.MappingPercolatorProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("rank_feature") { return .mappingRankFeatureProperty(try Elastic.Elasticsearch.MappingRankFeatureProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("rank_features") { return .mappingRankFeaturesProperty(try Elastic.Elasticsearch.MappingRankFeaturesProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("search_as_you_type") {
                    return .mappingSearchAsYouTypeProperty(try Elastic.Elasticsearch.MappingSearchAsYouTypeProperty.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("text") { return .mappingTextProperty(try Elastic.Elasticsearch.MappingTextProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("version") { return .mappingVersionProperty(try Elastic.Elasticsearch.MappingVersionProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("wildcard") { return .mappingWildcardProperty(try Elastic.Elasticsearch.MappingWildcardProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("date_nanos") { return .mappingDateNanosProperty(try Elastic.Elasticsearch.MappingDateNanosProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("date") { return .mappingDateProperty(try Elastic.Elasticsearch.MappingDateProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("dense_vector") { return .mappingDenseVectorProperty(try Elastic.Elasticsearch.MappingDenseVectorProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("flattened") { return .mappingFlattenedProperty(try Elastic.Elasticsearch.MappingFlattenedProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("nested") { return .mappingNestedProperty(try Elastic.Elasticsearch.MappingNestedProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("passthrough") {
                    return .mappingPassthroughObjectProperty(try Elastic.Elasticsearch.MappingPassthroughObjectProperty.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("rank_vectors") { return .mappingRankVectorProperty(try Elastic.Elasticsearch.MappingRankVectorProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("semantic_text") { return .mappingSemanticTextProperty(try Elastic.Elasticsearch.MappingSemanticTextProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sparse_vector") { return .mappingSparseVectorProperty(try Elastic.Elasticsearch.MappingSparseVectorProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("completion") { return .mappingCompletionProperty(try Elastic.Elasticsearch.MappingCompletionProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("constant_keyword") {
                    return .mappingConstantKeywordProperty(try Elastic.Elasticsearch.MappingConstantKeywordProperty.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("counted_keyword") {
                    return .mappingCountedKeywordProperty(try Elastic.Elasticsearch.MappingCountedKeywordProperty.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("alias") { return .mappingFieldAliasProperty(try Elastic.Elasticsearch.MappingFieldAliasProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("histogram") { return .mappingHistogramProperty(try Elastic.Elasticsearch.MappingHistogramProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("exponential_histogram") {
                    return .mappingExponentialHistogramProperty(try Elastic.Elasticsearch.MappingExponentialHistogramProperty.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("ip") { return .mappingIpProperty(try Elastic.Elasticsearch.MappingIpProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("murmur3") { return .mappingMurmur3HashProperty(try Elastic.Elasticsearch.MappingMurmur3HashProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("token_count") { return .mappingTokenCountProperty(try Elastic.Elasticsearch.MappingTokenCountProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("geo_point") { return .mappingGeoPointProperty(try Elastic.Elasticsearch.MappingGeoPointProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("geo_shape") { return .mappingGeoShapeProperty(try Elastic.Elasticsearch.MappingGeoShapeProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("point") { return .mappingPointProperty(try Elastic.Elasticsearch.MappingPointProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shape") { return .mappingShapeProperty(try Elastic.Elasticsearch.MappingShapeProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("byte") { return .mappingByteNumberProperty(try Elastic.Elasticsearch.MappingByteNumberProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("double") { return .mappingDoubleNumberProperty(try Elastic.Elasticsearch.MappingDoubleNumberProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("float") { return .mappingFloatNumberProperty(try Elastic.Elasticsearch.MappingFloatNumberProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("half_float") { return .mappingHalfFloatNumberProperty(try Elastic.Elasticsearch.MappingHalfFloatNumberProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("integer") { return .mappingIntegerNumberProperty(try Elastic.Elasticsearch.MappingIntegerNumberProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("long") { return .mappingLongNumberProperty(try Elastic.Elasticsearch.MappingLongNumberProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("scaled_float") {
                    return .mappingScaledFloatNumberProperty(try Elastic.Elasticsearch.MappingScaledFloatNumberProperty.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("short") { return .mappingShortNumberProperty(try Elastic.Elasticsearch.MappingShortNumberProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("unsigned_long") {
                    return .mappingUnsignedLongNumberProperty(try Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("date_range") { return .mappingDateRangeProperty(try Elastic.Elasticsearch.MappingDateRangeProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("double_range") { return .mappingDoubleRangeProperty(try Elastic.Elasticsearch.MappingDoubleRangeProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("float_range") { return .mappingFloatRangeProperty(try Elastic.Elasticsearch.MappingFloatRangeProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("integer_range") { return .mappingIntegerRangeProperty(try Elastic.Elasticsearch.MappingIntegerRangeProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ip_range") { return .mappingIpRangeProperty(try Elastic.Elasticsearch.MappingIpRangeProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("long_range") { return .mappingLongRangeProperty(try Elastic.Elasticsearch.MappingLongRangeProperty.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("icu_collation_keyword") {
                    return .mappingIcuCollationProperty(try Elastic.Elasticsearch.MappingIcuCollationProperty.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("object") { return .mappingObjectProperty(try Elastic.Elasticsearch.MappingObjectProperty.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mappingBinaryProperty(let value): try Elastic.Elasticsearch.MappingBinaryProperty.coder.json(value)
                case .mappingBooleanProperty(let value): try Elastic.Elasticsearch.MappingBooleanProperty.coder.json(value)
                case .mappingDynamicProperty(let value): try Elastic.Elasticsearch.MappingDynamicProperty.coder.json(value)
                case .mappingJoinProperty(let value): try Elastic.Elasticsearch.MappingJoinProperty.coder.json(value)
                case .mappingKeywordProperty(let value): try Elastic.Elasticsearch.MappingKeywordProperty.coder.json(value)
                case .mappingMatchOnlyTextProperty(let value): try Elastic.Elasticsearch.MappingMatchOnlyTextProperty.coder.json(value)
                case .mappingPercolatorProperty(let value): try Elastic.Elasticsearch.MappingPercolatorProperty.coder.json(value)
                case .mappingRankFeatureProperty(let value): try Elastic.Elasticsearch.MappingRankFeatureProperty.coder.json(value)
                case .mappingRankFeaturesProperty(let value): try Elastic.Elasticsearch.MappingRankFeaturesProperty.coder.json(value)
                case .mappingSearchAsYouTypeProperty(let value): try Elastic.Elasticsearch.MappingSearchAsYouTypeProperty.coder.json(value)
                case .mappingTextProperty(let value): try Elastic.Elasticsearch.MappingTextProperty.coder.json(value)
                case .mappingVersionProperty(let value): try Elastic.Elasticsearch.MappingVersionProperty.coder.json(value)
                case .mappingWildcardProperty(let value): try Elastic.Elasticsearch.MappingWildcardProperty.coder.json(value)
                case .mappingDateNanosProperty(let value): try Elastic.Elasticsearch.MappingDateNanosProperty.coder.json(value)
                case .mappingDateProperty(let value): try Elastic.Elasticsearch.MappingDateProperty.coder.json(value)
                case .mappingAggregateMetricDoubleProperty(let value): try Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty.coder.json(value)
                case .mappingDenseVectorProperty(let value): try Elastic.Elasticsearch.MappingDenseVectorProperty.coder.json(value)
                case .mappingFlattenedProperty(let value): try Elastic.Elasticsearch.MappingFlattenedProperty.coder.json(value)
                case .mappingNestedProperty(let value): try Elastic.Elasticsearch.MappingNestedProperty.coder.json(value)
                case .mappingObjectProperty(let value): try Elastic.Elasticsearch.MappingObjectProperty.coder.json(value)
                case .mappingPassthroughObjectProperty(let value): try Elastic.Elasticsearch.MappingPassthroughObjectProperty.coder.json(value)
                case .mappingRankVectorProperty(let value): try Elastic.Elasticsearch.MappingRankVectorProperty.coder.json(value)
                case .mappingSemanticTextProperty(let value): try Elastic.Elasticsearch.MappingSemanticTextProperty.coder.json(value)
                case .mappingSparseVectorProperty(let value): try Elastic.Elasticsearch.MappingSparseVectorProperty.coder.json(value)
                case .mappingCompletionProperty(let value): try Elastic.Elasticsearch.MappingCompletionProperty.coder.json(value)
                case .mappingConstantKeywordProperty(let value): try Elastic.Elasticsearch.MappingConstantKeywordProperty.coder.json(value)
                case .mappingCountedKeywordProperty(let value): try Elastic.Elasticsearch.MappingCountedKeywordProperty.coder.json(value)
                case .mappingFieldAliasProperty(let value): try Elastic.Elasticsearch.MappingFieldAliasProperty.coder.json(value)
                case .mappingHistogramProperty(let value): try Elastic.Elasticsearch.MappingHistogramProperty.coder.json(value)
                case .mappingExponentialHistogramProperty(let value): try Elastic.Elasticsearch.MappingExponentialHistogramProperty.coder.json(value)
                case .mappingIpProperty(let value): try Elastic.Elasticsearch.MappingIpProperty.coder.json(value)
                case .mappingMurmur3HashProperty(let value): try Elastic.Elasticsearch.MappingMurmur3HashProperty.coder.json(value)
                case .mappingTokenCountProperty(let value): try Elastic.Elasticsearch.MappingTokenCountProperty.coder.json(value)
                case .mappingGeoPointProperty(let value): try Elastic.Elasticsearch.MappingGeoPointProperty.coder.json(value)
                case .mappingGeoShapeProperty(let value): try Elastic.Elasticsearch.MappingGeoShapeProperty.coder.json(value)
                case .mappingPointProperty(let value): try Elastic.Elasticsearch.MappingPointProperty.coder.json(value)
                case .mappingShapeProperty(let value): try Elastic.Elasticsearch.MappingShapeProperty.coder.json(value)
                case .mappingByteNumberProperty(let value): try Elastic.Elasticsearch.MappingByteNumberProperty.coder.json(value)
                case .mappingDoubleNumberProperty(let value): try Elastic.Elasticsearch.MappingDoubleNumberProperty.coder.json(value)
                case .mappingFloatNumberProperty(let value): try Elastic.Elasticsearch.MappingFloatNumberProperty.coder.json(value)
                case .mappingHalfFloatNumberProperty(let value): try Elastic.Elasticsearch.MappingHalfFloatNumberProperty.coder.json(value)
                case .mappingIntegerNumberProperty(let value): try Elastic.Elasticsearch.MappingIntegerNumberProperty.coder.json(value)
                case .mappingLongNumberProperty(let value): try Elastic.Elasticsearch.MappingLongNumberProperty.coder.json(value)
                case .mappingScaledFloatNumberProperty(let value): try Elastic.Elasticsearch.MappingScaledFloatNumberProperty.coder.json(value)
                case .mappingShortNumberProperty(let value): try Elastic.Elasticsearch.MappingShortNumberProperty.coder.json(value)
                case .mappingUnsignedLongNumberProperty(let value): try Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.coder.json(value)
                case .mappingDateRangeProperty(let value): try Elastic.Elasticsearch.MappingDateRangeProperty.coder.json(value)
                case .mappingDoubleRangeProperty(let value): try Elastic.Elasticsearch.MappingDoubleRangeProperty.coder.json(value)
                case .mappingFloatRangeProperty(let value): try Elastic.Elasticsearch.MappingFloatRangeProperty.coder.json(value)
                case .mappingIntegerRangeProperty(let value): try Elastic.Elasticsearch.MappingIntegerRangeProperty.coder.json(value)
                case .mappingIpRangeProperty(let value): try Elastic.Elasticsearch.MappingIpRangeProperty.coder.json(value)
                case .mappingLongRangeProperty(let value): try Elastic.Elasticsearch.MappingLongRangeProperty.coder.json(value)
                case .mappingIcuCollationProperty(let value): try Elastic.Elasticsearch.MappingIcuCollationProperty.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
