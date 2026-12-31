public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_5
public import JSON

extension Elastic.Elasticsearch {
    public enum MsearchRequestItem: Hashable, Sendable, JSON.Coded {
        indirect case msearchMultisearchHeader(Elastic.Elasticsearch.MsearchMultisearchHeader)
        indirect case searchSearchRequestBody(Elastic.Elasticsearch.SearchSearchRequestBody)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.MsearchRequestItem {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .msearchMultisearchHeader(try Elastic.Elasticsearch.MsearchMultisearchHeader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .searchSearchRequestBody(try Elastic.Elasticsearch.SearchSearchRequestBody.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .msearchMultisearchHeader(let value): try Elastic.Elasticsearch.MsearchMultisearchHeader.coder.json(value)
                case .searchSearchRequestBody(let value): try Elastic.Elasticsearch.SearchSearchRequestBody.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
