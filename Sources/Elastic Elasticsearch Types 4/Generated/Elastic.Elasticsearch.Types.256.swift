public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch {
    public enum SearchRescoreProfile: Hashable, Sendable, JSON.Coded {
        indirect case searchQueryRescoreProfile(Elastic.Elasticsearch.SearchQueryRescoreProfile)
        indirect case searchScriptRescoreProfile(Elastic.Elasticsearch.SearchScriptRescoreProfile)
        indirect case searchLearningToRankRescoreProfile(Elastic.Elasticsearch.SearchLearningToRankRescoreProfile)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SearchRescoreProfile {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("query") { return .searchQueryRescoreProfile(try Elastic.Elasticsearch.SearchQueryRescoreProfile.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("script") { return .searchScriptRescoreProfile(try Elastic.Elasticsearch.SearchScriptRescoreProfile.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("learning_to_rank") {
                    return .searchLearningToRankRescoreProfile(try Elastic.Elasticsearch.SearchLearningToRankRescoreProfile.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchQueryRescoreProfile(let value): try Elastic.Elasticsearch.SearchQueryRescoreProfile.coder.json(value)
                case .searchScriptRescoreProfile(let value): try Elastic.Elasticsearch.SearchScriptRescoreProfile.coder.json(value)
                case .searchLearningToRankRescoreProfile(let value): try Elastic.Elasticsearch.SearchLearningToRankRescoreProfile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
