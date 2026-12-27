public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch {
    public enum QueryDslDecayFunction: Hashable, Sendable, JSON.Coded {
        indirect case queryDslUntypedDecayFunction(Elastic.Elasticsearch.QueryDslUntypedDecayFunction)
        indirect case queryDslDateDecayFunction(Elastic.Elasticsearch.QueryDslDateDecayFunction)
        indirect case queryDslNumericDecayFunction(Elastic.Elasticsearch.QueryDslNumericDecayFunction)
        indirect case queryDslGeoDecayFunction(Elastic.Elasticsearch.QueryDslGeoDecayFunction)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.QueryDslDecayFunction {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .queryDslUntypedDecayFunction(try Elastic.Elasticsearch.QueryDslUntypedDecayFunction.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .queryDslDateDecayFunction(try Elastic.Elasticsearch.QueryDslDateDecayFunction.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .queryDslNumericDecayFunction(try Elastic.Elasticsearch.QueryDslNumericDecayFunction.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .queryDslGeoDecayFunction(try Elastic.Elasticsearch.QueryDslGeoDecayFunction.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queryDslUntypedDecayFunction(let value): try Elastic.Elasticsearch.QueryDslUntypedDecayFunction.coder.json(value)
                case .queryDslDateDecayFunction(let value): try Elastic.Elasticsearch.QueryDslDateDecayFunction.coder.json(value)
                case .queryDslNumericDecayFunction(let value): try Elastic.Elasticsearch.QueryDslNumericDecayFunction.coder.json(value)
                case .queryDslGeoDecayFunction(let value): try Elastic.Elasticsearch.QueryDslGeoDecayFunction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
