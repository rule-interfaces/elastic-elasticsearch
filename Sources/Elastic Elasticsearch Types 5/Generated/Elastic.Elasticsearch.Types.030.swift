public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON

extension Elastic.Elasticsearch {
    public enum SecurityQueryApiKeysApiKeyAggregate: Hashable, Sendable, JSON.Coded {
        indirect case aggregationsCardinalityAggregate(Elastic.Elasticsearch.AggregationsCardinalityAggregate)
        indirect case aggregationsValueCountAggregate(Elastic.Elasticsearch.AggregationsValueCountAggregate)
        indirect case aggregationsStringTermsAggregate(Elastic.Elasticsearch.AggregationsStringTermsAggregate)
        indirect case aggregationsLongTermsAggregate(Elastic.Elasticsearch.AggregationsLongTermsAggregate)
        indirect case aggregationsDoubleTermsAggregate(Elastic.Elasticsearch.AggregationsDoubleTermsAggregate)
        indirect case aggregationsUnmappedTermsAggregate(Elastic.Elasticsearch.AggregationsUnmappedTermsAggregate)
        indirect case aggregationsMultiTermsAggregate(Elastic.Elasticsearch.AggregationsMultiTermsAggregate)
        indirect case aggregationsMissingAggregate(Elastic.Elasticsearch.AggregationsMissingAggregate)
        indirect case aggregationsFilterAggregate(Elastic.Elasticsearch.AggregationsFilterAggregate)
        indirect case aggregationsFiltersAggregate(Elastic.Elasticsearch.AggregationsFiltersAggregate)
        indirect case aggregationsRangeAggregate(Elastic.Elasticsearch.AggregationsRangeAggregate)
        indirect case aggregationsDateRangeAggregate(Elastic.Elasticsearch.AggregationsDateRangeAggregate)
        indirect case aggregationsCompositeAggregate(Elastic.Elasticsearch.AggregationsCompositeAggregate)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyAggregate {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["value"]) {
                    do throws(JSON.Error) {
                        return .aggregationsCardinalityAggregate(try Elastic.Elasticsearch.AggregationsCardinalityAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["value"]) {
                    return .aggregationsValueCountAggregate(try Elastic.Elasticsearch.AggregationsValueCountAggregate.coder.parse(json: json))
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
                        return .aggregationsMultiTermsAggregate(try Elastic.Elasticsearch.AggregationsMultiTermsAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["doc_count"]) {
                    do throws(JSON.Error) {
                        return .aggregationsMissingAggregate(try Elastic.Elasticsearch.AggregationsMissingAggregate.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["doc_count"]) {
                    return .aggregationsFilterAggregate(try Elastic.Elasticsearch.AggregationsFilterAggregate.coder.parse(json: json))
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["buckets"]) {
                    do throws(JSON.Error) {
                        return .aggregationsFiltersAggregate(try Elastic.Elasticsearch.AggregationsFiltersAggregate.coder.parse(json: json))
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
                    return .aggregationsCompositeAggregate(try Elastic.Elasticsearch.AggregationsCompositeAggregate.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aggregationsCardinalityAggregate(let value): try Elastic.Elasticsearch.AggregationsCardinalityAggregate.coder.json(value)
                case .aggregationsValueCountAggregate(let value): try Elastic.Elasticsearch.AggregationsValueCountAggregate.coder.json(value)
                case .aggregationsStringTermsAggregate(let value): try Elastic.Elasticsearch.AggregationsStringTermsAggregate.coder.json(value)
                case .aggregationsLongTermsAggregate(let value): try Elastic.Elasticsearch.AggregationsLongTermsAggregate.coder.json(value)
                case .aggregationsDoubleTermsAggregate(let value): try Elastic.Elasticsearch.AggregationsDoubleTermsAggregate.coder.json(value)
                case .aggregationsUnmappedTermsAggregate(let value): try Elastic.Elasticsearch.AggregationsUnmappedTermsAggregate.coder.json(value)
                case .aggregationsMultiTermsAggregate(let value): try Elastic.Elasticsearch.AggregationsMultiTermsAggregate.coder.json(value)
                case .aggregationsMissingAggregate(let value): try Elastic.Elasticsearch.AggregationsMissingAggregate.coder.json(value)
                case .aggregationsFilterAggregate(let value): try Elastic.Elasticsearch.AggregationsFilterAggregate.coder.json(value)
                case .aggregationsFiltersAggregate(let value): try Elastic.Elasticsearch.AggregationsFiltersAggregate.coder.json(value)
                case .aggregationsRangeAggregate(let value): try Elastic.Elasticsearch.AggregationsRangeAggregate.coder.json(value)
                case .aggregationsDateRangeAggregate(let value): try Elastic.Elasticsearch.AggregationsDateRangeAggregate.coder.json(value)
                case .aggregationsCompositeAggregate(let value): try Elastic.Elasticsearch.AggregationsCompositeAggregate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
