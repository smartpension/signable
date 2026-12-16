# frozen_string_literal: true

module Signable
  module Query
    class Client

      include HTTParty

      DOWNLOAD_TIMEOUT = 30

      def initialize
        self.class.base_uri "https://#{Signable.configuration.base_url}/v1"
        self.class.basic_auth Signable.configuration.api_key, ''
        self.class.default_options[:verify] = false
      end

      def all(entry_point, offset, limit)
        response = self.class.get "/#{entry_point}", query: { offset: offset, limit: limit }
        Response.new response
      end

      def find(entry_point, id)
        response = self.class.get "/#{entry_point}/#{id}"
        Response.new response
      end

      def update(entry_point, id, object)
        response = self.class.put "/#{entry_point}/#{id}", body: jsonify(object.form_data)
        Response.new response
      end

      def create(entry_point, object)
        response = self.class.post "/#{entry_point}", body: jsonify(object.form_data).compact
        Response.new response
      end

      def delete(entry_point, id)
        response = self.class.delete "/#{entry_point}/#{id}"
        Response.new response
      end

      def cancel(entry_point, id)
        response = self.class.put "/#{entry_point}/#{id}/cancel"
        Response.new response
      end

      def remind(entry_point, id)
        response = self.class.put "/#{entry_point}/#{id}/remind"
        Response.new response
      end

      # Returns the raw file (PDF, or ZIP for multi-document envelopes), so the body is not JSON.
      # TLS verification is enforced here, unlike the other calls (see #initialize).
      def download(entry_point, id)
        response = self.class.get "/#{entry_point}/#{id}/download", verify: true, timeout: DOWNLOAD_TIMEOUT
        Response.new response
      end

      private

      def jsonify(hash)
        hash.each do |key, value|
          hash[key] = value.to_json if value.is_a? Array
        end

        hash
      end

    end
  end
end
