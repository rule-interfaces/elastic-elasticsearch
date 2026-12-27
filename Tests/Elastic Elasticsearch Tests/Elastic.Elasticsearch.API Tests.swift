import Byte
import Elastic_Elasticsearch
import HTTP
import HTTP_Router
import IETF_RFC_9110
import JSON
import Testing

@Suite struct `Elastic.Elasticsearch.API Tests` {}

extension `Elastic.Elasticsearch.API Tests` {
    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func sorted(_ json: JSON) -> JSON {
        if let members = json.object {
            return .object(members.map { ($0.key, sorted($0.value)) }.sorted { $0.0 < $1.0 })
        }
        return json.array.map { .array($0.map(sorted)) } ?? json
    }

    static func query(_ text: Swift.String) throws -> Elastic.Elasticsearch.QueryDslQueryContainer {
        let query = try Elastic.Elasticsearch.QueryDslQueryContainer.coder.parse(json: json(text))
        #expect(try sorted(Elastic.Elasticsearch.QueryDslQueryContainer.coder.json(query)) == sorted(json(text)))
        return query
    }

    @Test(arguments: [
        #"{"index":{"_index":"test","_id":"1"}}"#,
        #"{"delete":{"_index":"test","_id":"2"}}"#,
        #"{"create":{"_index":"test","_id":"3"}}"#,
    ])
    func `the action lines of the bulk example are read and written back`(line: Swift.String) throws {
        let operation = try Elastic.Elasticsearch.BulkOperation.coder.parse(json: Self.json(line))
        #expect(try Self.sorted(Elastic.Elasticsearch.BulkOperation.coder.json(operation)) == Self.sorted(Self.json(line)))
    }

    @Test
    func `the example of a search request is read and written back`() throws {
        let example = #"{"query":{"term":{"user.id":"kimchy"}}}"#
        let request = try Elastic.Elasticsearch.API.Search.RequestValues.CallAsFunctionQuery.coder.parse(json: Self.json(example))
        #expect(try Self.sorted(Elastic.Elasticsearch.API.Search.RequestValues.CallAsFunctionQuery.coder.json(request)) == Self.sorted(Self.json(example)))
    }

    @Test
    func `the example of an index reply is read`() throws {
        let reply = try Elastic.Elasticsearch.WriteResponseBase.coder.parse(
            json: Self.json(
                #"{"_shards":{"total":2,"failed":0,"successful":2},"_index":"my-index-000001","_id":"W0tpsmIBdwcYyG50zbta","_version":1,"_seq_no":0,"_primary_term":1,"result":"created"}"#
            )
        )
        #expect(reply.id == "W0tpsmIBdwcYyG50zbta")
        #expect(reply.result == .created)
        #expect(reply.shards.total == 2)
    }

    @Test
    func `a refusal is read with its type and its reason`() async throws {
        let api = Elastic.Elasticsearch.API(sending: { _ in
            let body = #"{"error":{"type":"index_not_found_exception","reason":"no such index [a]"},"status":404}"#
            return HTTP.Router.Response(status: .notFound, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
        })
        await #expect(
            throws: Elastic.Elasticsearch.Failure.refused(.notFound, type: "index_not_found_exception", reason: "no such index [a]")
        ) {
            _ = try await Elastic.Elasticsearch.Path(api).get()
        }
    }

    @Test
    func `a query names its field and takes a value or the whole object`() throws {
        #expect(try Self.query(#"{"term":{"user.id":"kimchy"}}"#).term?["user.id"] == .any(.text("kimchy")))
        #expect(
            try Self.query(#"{"term":{"user.id":{"value":"kimchy","boost":2.5}}}"#).term?["user.id"]
                == .full(.init(value: .text("kimchy"), boost: 2.5))
        )
        #expect(try Self.query(#"{"terms":{"user.id":["kimchy","elkbee"],"boost":0.5}}"#).terms?.additional.keys.sorted() == ["user.id"])
        #expect(try Self.query(#"{"match":{"message":"this is a test"}}"#).match?.keys.sorted() == ["message"])
        #expect(
            try Self.query(#"{"geo_distance":{"distance":"200km","pin.location":{"lat":40.5,"lon":-70.5}}}"#).geoDistance?.additional.keys.sorted()
                == ["pin.location"]
        )
    }

    @Test
    func `a sort names a field with an order or with options`() throws {
        let text = #"[{"post_date":{"order":"asc","format":"strict_date"}},"user",{"name":"desc"},"_score"]"#
        let sort = try Elastic.Elasticsearch.Sort.coder.parse(json: Self.json(text))

        #expect(try Self.sorted(Elastic.Elasticsearch.Sort.coder.json(sort)) == Self.sorted(Self.json(text)))
        guard case .list(let parts) = sort, parts.count == 4, case .sortOptions(let options) = parts[2] else {
            Issue.record("\(sort)")
            return
        }
        #expect(options.additional["name"] == .choice(.desc))
    }

    @Test
    func `a bucket keeps the aggregations within it`() throws {
        let text = #"{"key":"a","doc_count":2,"price":{"value":1.5}}"#
        let bucket = try Elastic.Elasticsearch.AggregationsStringTermsBucket.coder.parse(json: Self.json(text))

        #expect(bucket.docCount == 2)
        #expect(bucket.additional.keys.sorted() == ["price"])
        #expect(try Self.sorted(Elastic.Elasticsearch.AggregationsStringTermsBucket.coder.json(bucket)) == Self.sorted(Self.json(text)))
    }

    @Test
    func `whole numbers are sent without a fraction`() async throws {
        let api = Elastic.Elasticsearch.API(sending: { request in
            #expect(request.target.reference == "/_search?batched_reduce_size=5")
            let content = Swift.String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
            #expect(content == #"{"from":10,"min_score":0.5,"size":20}"#)
            return HTTP.Router.Response(status: .notFound)
        })

        await #expect(throws: Elastic.Elasticsearch.Failure.refused(.notFound, type: nil, reason: nil)) {
            _ = try await Elastic.Elasticsearch.Path(api).search(.init(batchedReduceSize: 5), .init(from: 10, minScore: 0.5, size: 20))
        }
    }
}
