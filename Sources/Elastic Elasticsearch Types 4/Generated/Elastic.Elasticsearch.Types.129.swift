public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch {
    public enum QueryDslDistanceFeatureQuery: Hashable, Sendable, JSON.Coded {
        indirect case queryDslUntypedDistanceFeatureQuery(Elastic.Elasticsearch.QueryDslUntypedDistanceFeatureQuery)
        indirect case queryDslGeoDistanceFeatureQuery(Elastic.Elasticsearch.QueryDslGeoDistanceFeatureQuery)
        indirect case queryDslDateDistanceFeatureQuery(Elastic.Elasticsearch.QueryDslDateDistanceFeatureQuery)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.QueryDslDistanceFeatureQuery {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["origin", "pivot", "field"]) {
                    do throws(JSON.Error) {
                        return .queryDslUntypedDistanceFeatureQuery(try Elastic.Elasticsearch.QueryDslUntypedDistanceFeatureQuery.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["origin", "pivot", "field"]) {
                    do throws(JSON.Error) {
                        return .queryDslGeoDistanceFeatureQuery(try Elastic.Elasticsearch.QueryDslGeoDistanceFeatureQuery.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["origin", "pivot", "field"]) {
                    return .queryDslDateDistanceFeatureQuery(try Elastic.Elasticsearch.QueryDslDateDistanceFeatureQuery.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queryDslUntypedDistanceFeatureQuery(let value): try Elastic.Elasticsearch.QueryDslUntypedDistanceFeatureQuery.coder.json(value)
                case .queryDslGeoDistanceFeatureQuery(let value): try Elastic.Elasticsearch.QueryDslGeoDistanceFeatureQuery.coder.json(value)
                case .queryDslDateDistanceFeatureQuery(let value): try Elastic.Elasticsearch.QueryDslDateDistanceFeatureQuery.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
