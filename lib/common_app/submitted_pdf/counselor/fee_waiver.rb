module CommonApp
  module SubmittedPdf
    module Counselor
      class FeeWaiver < Base
        def endpoint
          "recommender/counselor/#{counselor_id}/#{applicant_id}/fee-waiver/submitted-pdf"
        end
      end
    end
  end
end
