public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON

extension Elastic.Elasticsearch {
    public enum QueryDslRangeQuery: Hashable, Sendable, JSON.Coded {
        indirect case queryDslUntypedRangeQuery(Elastic.Elasticsearch.QueryDslUntypedRangeQuery)
        indirect case queryDslDateRangeQuery(Elastic.Elasticsearch.QueryDslDateRangeQuery)
        indirect case queryDslNumberRangeQuery(Elastic.Elasticsearch.QueryDslNumberRangeQuery)
        indirect case queryDslLongNumberRangeQuery(Elastic.Elasticsearch.QueryDslLongNumberRangeQuery)
        indirect case queryDslTermRangeQuery(Elastic.Elasticsearch.QueryDslTermRangeQuery)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.QueryDslRangeQuery {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .queryDslUntypedRangeQuery(try Elastic.Elasticsearch.QueryDslUntypedRangeQuery.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .queryDslDateRangeQuery(try Elastic.Elasticsearch.QueryDslDateRangeQuery.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .queryDslNumberRangeQuery(try Elastic.Elasticsearch.QueryDslNumberRangeQuery.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .queryDslLongNumberRangeQuery(try Elastic.Elasticsearch.QueryDslLongNumberRangeQuery.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .queryDslTermRangeQuery(try Elastic.Elasticsearch.QueryDslTermRangeQuery.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queryDslUntypedRangeQuery(let value): try Elastic.Elasticsearch.QueryDslUntypedRangeQuery.coder.json(value)
                case .queryDslDateRangeQuery(let value): try Elastic.Elasticsearch.QueryDslDateRangeQuery.coder.json(value)
                case .queryDslNumberRangeQuery(let value): try Elastic.Elasticsearch.QueryDslNumberRangeQuery.coder.json(value)
                case .queryDslLongNumberRangeQuery(let value): try Elastic.Elasticsearch.QueryDslLongNumberRangeQuery.coder.json(value)
                case .queryDslTermRangeQuery(let value): try Elastic.Elasticsearch.QueryDslTermRangeQuery.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
