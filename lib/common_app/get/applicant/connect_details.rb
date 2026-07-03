module CommonApp
  module Get
    module Applicant
      class ConnectDetails
        attr_reader :request_id

        def initialize(request_id)
          @request_id = request_id
        end

        def call
          connect_details
        end

        private

        def connect_details
          RestApi.new(method, endpoint).call
        end

        def method
          'get'
        end

        def endpoint
          "applicant/connect/details/#{request_id}"
        end
      end
    end
  end
end
