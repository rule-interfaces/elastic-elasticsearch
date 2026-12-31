public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherSearchInputRequestDefinition: Hashable, Sendable, JSON.Coded {
        public var body: Elastic.Elasticsearch.SearchSearchRequestBody?
        public var indices: Elastic.Elasticsearch.Indices?
        public var indicesOptions: Elastic.Elasticsearch.IndicesOptions?
        public var searchType: Elastic.Elasticsearch.WatcherSearchInputRequestDefinition.SearchType?
        public var template: Elastic.Elasticsearch.WatcherSearchTemplateRequestBody?
        public var restTotalHitsAsInt: Bool?

        @inline(never)
        public init(
            body: Elastic.Elasticsearch.SearchSearchRequestBody? = nil,
            indices: Elastic.Elasticsearch.Indices? = nil,
            indicesOptions: Elastic.Elasticsearch.IndicesOptions? = nil,
            searchType: Elastic.Elasticsearch.WatcherSearchInputRequestDefinition.SearchType? = nil,
            template: Elastic.Elasticsearch.WatcherSearchTemplateRequestBody? = nil,
            restTotalHitsAsInt: Bool? = nil
        ) {
            self.body = body
            self.indices = indices
            self.indicesOptions = indicesOptions
            self.searchType = searchType
            self.template = template
            self.restTotalHitsAsInt = restTotalHitsAsInt
        }
    }
}

extension Elastic.Elasticsearch.WatcherSearchInputRequestDefinition.SearchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "query_then_fetch": .queryThenFetch
            case "dfs_query_then_fetch": .dfsQueryThenFetch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queryThenFetch: "query_then_fetch"
        case .dfsQueryThenFetch: "dfs_query_then_fetch"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherSearchInputRequestDefinition {
    public enum SearchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queryThenFetch
        case dfsQueryThenFetch
        case other(String)
    }
}
