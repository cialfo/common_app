module CommonApp
  module ApplicantRequests
    class UpdateCeebCode
      attr_reader :applicant_id, :ceeb_code

      def initialize(applicant_id, ceeb_code)
        @applicant_id = applicant_id
        @ceeb_code = ceeb_code
      end

      def call
        RestApi.new(method, endpoint, params).call
      end

      private

      def method
        'post'
      end

      def endpoint
        'applicant/school-code'
      end

      def params
        { "ApplicantId": applicant_id, "ceebCode": ceeb_code }
      end
    end
  end
end
