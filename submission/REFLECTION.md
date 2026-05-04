# Bài học rút ra (Reflection)

Trong quá trình thực hành và tìm hiểu về kiến trúc Data Lakehouse, Anti-pattern mà tôi nhận thấy bản thân mình dễ mắc phải nhất khi tự triển khai thực tế là vấn đề **"Small File Problem"** (Để hệ thống sinh ra quá nhiều file nhỏ). 

Khi xây dựng các pipeline đẩy dữ liệu liên tục vào tầng Bronze (ví dụ: ghi log API mỗi phút một lần), bản năng của lập trình viên là cứ để hệ thống tự động `append` (thêm mới) dữ liệu. Tuy nhiên, tôi thường quên mất việc thiết kế bước dọn dẹp định kỳ. Hậu quả là theo thời gian, ổ cứng sẽ chứa hàng vạn file nhỏ li ti. Điều này làm cho siêu dữ liệu (metadata) phình to, Transaction Log trở nên cồng kềnh, khiến engine (như DuckDB hay Spark) mất quá nhiều thời gian chỉ để mở file, dẫn đến tốc độ truy vấn chậm đi gấp nhiều lần.

Qua bài Lab này (cụ thể là bài `02_optimize_zorder`), tôi nhận ra việc thiết lập lịch trình tự động chạy lệnh `OPTIMIZE` để gộp file và `Z-ORDER` để sắp xếp lại dữ liệu không chỉ là thao tác "có thì tốt", mà là bước **bắt buộc phải có** để giữ cho hệ thống Lakehouse không bị sụp đổ vì chính dữ liệu của mình.
