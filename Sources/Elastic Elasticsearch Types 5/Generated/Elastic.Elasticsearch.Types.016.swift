public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON

extension Elastic.Elasticsearch {
    public enum SearchSuggest: Hashable, Sendable, JSON.Coded {
        indirect case searchCompletionSuggest(Elastic.Elasticsearch.SearchCompletionSuggest)
        indirect case searchPhraseSuggest(Elastic.Elasticsearch.SearchPhraseSuggest)
        indirect case searchTermSuggest(Elastic.Elasticsearch.SearchTermSuggest)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SearchSuggest {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["length", "offset", "text", "options"]) {
                    do throws(JSON.Error) {
                        return .searchCompletionSuggest(try Elastic.Elasticsearch.SearchCompletionSuggest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["length", "offset", "text", "options"]) {
                    do throws(JSON.Error) {
                        return .searchPhraseSuggest(try Elastic.Elasticsearch.SearchPhraseSuggest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["length", "offset", "text", "options"]) {
                    return .searchTermSuggest(try Elastic.Elasticsearch.SearchTermSuggest.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchCompletionSuggest(let value): try Elastic.Elasticsearch.SearchCompletionSuggest.coder.json(value)
                case .searchPhraseSuggest(let value): try Elastic.Elasticsearch.SearchPhraseSuggest.coder.json(value)
                case .searchTermSuggest(let value): try Elastic.Elasticsearch.SearchTermSuggest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
