public import Elastic_Elasticsearch

extension Elastic.Elasticsearch.API {
    public enum Laws {}
}

extension Elastic.Elasticsearch.API.Laws {
    public static func reads(_ call: Elastic.Elasticsearch.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Elastic.Elasticsearch.API.router)
    }
}
