select distinct LATE_PAYMENTS

from {{ source('customers_File', 'CUSTOMER_DATA') }}
