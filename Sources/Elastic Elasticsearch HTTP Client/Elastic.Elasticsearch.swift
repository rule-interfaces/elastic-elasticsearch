#if HTTPClient
    public import Elastic_Elasticsearch
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110

    extension Elastic.Elasticsearch {
        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            key: Elastic.Elasticsearch.Key,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            client
                .origin(origin)
                .header(IETF.RFC.`9110`.Field(name: .authorization, value: try .init("ApiKey \(key.description)")))
                .header(IETF.RFC.`9110`.Field(name: .accept, value: try .init("application/json")))
        }
    }
#endif
