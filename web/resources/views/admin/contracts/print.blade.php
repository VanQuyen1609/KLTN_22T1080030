<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hợp đồng thuê phòng - {{ $contract->tenant->name }}</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Times New Roman', Times, serif;
            font-size: 13pt;
            color: #000;
            background: #fff;
            line-height: 1.6;
        }

        .page {
            width: 210mm;
            min-height: 297mm;
            margin: 0 auto;
            padding: 20mm 20mm 15mm 25mm;
        }

        .header { text-align: center; margin-bottom: 20px; }
        .header .state-name { font-size: 12pt; font-weight: bold; text-transform: uppercase; letter-spacing: 1px; }
        .header .motto { font-size: 12pt; text-decoration: underline; }

        .contract-title { text-align: center; margin: 25px 0 8px; }
        .contract-title h1 { font-size: 16pt; font-weight: bold; text-transform: uppercase; letter-spacing: 2px; }
        .contract-title .contract-number { font-size: 12pt; font-style: italic; margin-top: 4px; }

        .legal-basis {
            text-align: center; font-style: italic; font-size: 11pt; color: #333;
            margin-bottom: 20px; border-bottom: 1px solid #000; padding-bottom: 10px;
        }

        .section { margin-bottom: 18px; }
        .section-title { font-weight: bold; font-size: 13pt; text-transform: uppercase; margin-bottom: 8px; }

        .party-block { margin-bottom: 12px; }
        .party-label { font-weight: bold; font-size: 12.5pt; margin-bottom: 5px; }
        .party-info { padding-left: 20px; }
        .party-info p { margin-bottom: 4px; }

        .clause-content p { margin-bottom: 5px; text-align: justify; }
        .clause-content ul { list-style: none; padding-left: 15px; }
        .clause-content ul li { margin-bottom: 4px; }
        .clause-content ul li::before { content: "- "; }

        .value { font-weight: bold; }

        .signature-section { margin-top: 30px; display: flex; justify-content: space-between; }
        .signature-block { text-align: center; width: 45%; }
        .signature-block .sig-title { font-weight: bold; font-size: 12pt; margin-bottom: 4px; }
        .signature-block .sig-note { font-style: italic; font-size: 10pt; color: #555; margin-bottom: 60px; }
        .signature-block .sig-name { font-weight: bold; margin-top: 5px; border-top: 1px solid #000; padding-top: 4px; }

        .date-line { text-align: right; font-style: italic; margin-bottom: 10px; font-size: 12pt; }

        /* Nút điều khiển - ẩn khi in */
        .print-actions {
            position: fixed; top: 20px; right: 20px;
            display: flex; gap: 10px; z-index: 1000;
        }
        .btn-print {
            background: #4f46e5; color: white; border: none;
            padding: 10px 22px; border-radius: 8px; font-size: 13pt;
            cursor: pointer; font-family: Arial, sans-serif; font-weight: bold;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
        }
        .btn-back {
            background: #6b7280; color: white; border: none;
            padding: 4px 10px; border-radius: 5px; font-size: 12pt;
            cursor: pointer; font-family: Arial, sans-serif; font-weight: bold;
            text-decoration: none; display: inline-flex; align-items: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
        }

        /* Badge thông tin còn thiếu */
        .missing-info {
            background: #fef3c7; border: 1px dashed #f59e0b;
            color: #92400e; padding: 2px 8px; border-radius: 4px;
            font-size: 10pt; font-style: italic;
        }

        @media print {
            .print-actions { display: none; }
            body { background: #fff; }
            .page { padding: 15mm 18mm 15mm 22mm; }
            .missing-info { display: none; }
        }
    </style>
</head>
<body>

@php
    $profile     = $contract->tenant->profile;
    $idCard      = $profile->id_card_number ?? null;
    $dob         = $profile->dob ?? null;
    $address     = $profile->address ?? null;
    $phone       = $contract->tenant->phone ?? null;
    $ownerName   = $settings['owner_name'] ?? null;
    $ownerPhone  = $settings['owner_phone'] ?? null;
    $buildingAddr = $contract->room->building->address ?? null;
@endphp

{{-- Nút điều khiển --}}
<div class="print-actions">
    <a href="{{ route('contracts.show', $contract) }}" class="btn-back">← Quay lại</a>
    <button class="btn-print" onclick="window.print()">🖨️ In hợp đồng</button>
</div>

<div class="page">

    {{-- Quốc hiệu --}}
    <div class="header">
        <div class="state-name">Cộng hòa xã hội chủ nghĩa Việt Nam</div>
        <div class="motto">Độc lập – Tự do – Hạnh phúc</div>
        <div style="text-align:center; font-size: 20px; letter-spacing: 6px; margin-top:2px;">———————</div>
    </div>

    {{-- Tên hợp đồng --}}
    <div class="contract-title">
        <h1>Hợp đồng thuê phòng trọ</h1>
        <div class="contract-number">
            Số: HĐ-{{ str_pad($contract->id, 4, '0', STR_PAD_LEFT) }}/{{ \Carbon\Carbon::parse($contract->start_date)->format('Y') }}
        </div>
    </div>

    {{-- Căn cứ pháp lý --}}
    <div class="legal-basis">
        Căn cứ Bộ luật dân sự nước Cộng hòa xã hội chủ nghĩa Việt Nam;<br>
        Căn cứ nhu cầu và khả năng của hai bên;<br>
        Hai bên cùng thống nhất ký kết hợp đồng thuê phòng trọ với các điều khoản sau:
    </div>

    {{-- Điều 1: Thông tin các bên --}}
    <div class="section">
        <div class="section-title">Điều 1. Thông tin các bên</div>

        {{-- Bên A --}}
        <div class="party-block">
        <div class="party-label">BÊN CHO THUÊ (Bên A):</div>

          <div class="party-info">
        <p>
            <strong>Tên nhà trọ / Khu trọ:</strong>
            <span class="value">{{ $contract->room->building->name }}</span>
        </p>

        <p>
            <strong>Địa chỉ:</strong>
            @if($buildingAddr)
                <span class="value">{{ $buildingAddr }}</span>
            @else
                <span class="missing-info">Chưa có địa chỉ tòa nhà</span>
            @endif
        </p>

        @if($ownerName)
            <p>
                <strong>Chủ hộ:</strong>
                <span class="value">{{ $ownerName }}</span>
            </p>
        @endif

        @if($ownerPhone)
            <p>
                <strong>Số điện thoại:</strong>
                <span class="value">{{ $ownerPhone }}</span>
            </p>
        @endif
    </div>

    <div class="party-info">
        <p>
            <strong>Họ và tên:</strong>
            <strong>Nguyễn Văn Quyến</strong>
        </p>

        <p>
            <strong>Số CCCD:</strong>
            <strong>046204004241</strong>
        </p>

        <p>
            <strong>Ngày sinh:</strong>
            <strong>16/09/2004</strong>
        </p>

        <p>
            <strong>Số điện thoại:</strong>
            <strong>0354693200</strong>
        </p>

        <p>
            <strong>Email:</strong>
            <strong>nvquyen160904@gmail.com</strong>
        </p>
    </div>
</div>

        {{-- Bên B --}}
        <div class="party-block" style="margin-top: 12px;">
            <div class="party-label">BÊN THUÊ (Bên B):</div>
            <div class="party-info">
                <p>
                    <strong>Họ và tên:</strong>
                    <span class="value">{{ $contract->tenant->name }}</span>
                </p>
                <p>
                    <strong>Số CCCD:</strong>
                    @if($idCard)
                        <span class="value">{{ $idCard }}</span>
                    @else
                        <span class="missing-info">Khách thuê chưa cập nhật CCCD</span>
                    @endif
                </p>
                <p>
                    <strong>Ngày sinh:</strong>
                    @if($dob)
                        <span class="value">{{ \Carbon\Carbon::parse($dob)->format('d/m/Y') }}</span>
                    @else
                        <span class="missing-info">Khách thuê chưa cập nhật ngày sinh</span>
                    @endif
                </p>
                <p>
                    <strong>Số điện thoại:</strong>
                    @if($phone)
                        <span class="value">{{ $phone }}</span>
                    @else
                        <span class="missing-info">Chưa có số điện thoại</span>
                    @endif
                </p>
                <p>
                    <strong>Email:</strong>
                    <span class="value">{{ $contract->tenant->email }}</span>
                </p>
                <p>
                    <strong>Địa chỉ thường trú:</strong>
                    @if($address)
                        <span class="value">{{ $address }}</span>
                    @else
                        <span class="missing-info">Khách thuê chưa cập nhật địa chỉ</span>
                    @endif
                </p>
            </div>
        </div>
    </div>

    {{-- Điều 2: Thông tin phòng thuê --}}
    <div class="section">
        <div class="section-title">Điều 2. Thông tin phòng thuê</div>
        <div class="clause-content">
            <p>Bên A đồng ý cho Bên B thuê phòng với các thông tin sau:</p>
            <ul>
                <li>
                    <strong>Phòng số:</strong> <span class="value">{{ $contract->room->room_number }}</span>
                    – Tòa nhà/Khu trọ: <span class="value">{{ $contract->room->building->name }}</span>
                </li>
                @if(!empty($contract->room->area))
                <li><strong>Diện tích:</strong> <span class="value">{{ $contract->room->area }} m²</span></li>
                @endif
                <li><strong>Mục đích sử dụng:</strong> Để ở</li>
            </ul>
        </div>
    </div>

    {{-- Điều 3: Thời hạn thuê --}}
    <div class="section">
        <div class="section-title">Điều 3. Thời hạn thuê</div>
        <div class="clause-content">
            <p>
                Thời hạn thuê phòng từ ngày
                <span class="value">{{ \Carbon\Carbon::parse($contract->start_date)->format('d/m/Y') }}</span>
                đến ngày
                <span class="value">
                    {{ $contract->end_date ? \Carbon\Carbon::parse($contract->end_date)->format('d/m/Y') : '...' }}
                </span>.
            </p>
            <p>Hợp đồng có thể được gia hạn nếu hai bên thỏa thuận trước khi hết hạn tối thiểu <strong>30 ngày</strong>.</p>
        </div>
    </div>

    {{-- Điều 4: Giá thuê và thanh toán --}}
    <div class="section">
        <div class="section-title">Điều 4. Giá thuê và phương thức thanh toán</div>
        <div class="clause-content">
            <ul>
                <li>
                    <strong>Giá thuê hàng tháng:</strong>
                    <span class="value">{{ number_format($contract->room_price, 0, ',', '.') }} đồng</span>
                </li>
                <li>
                    <strong>Tiền đặt cọc:</strong>
                    <span class="value">{{ number_format($contract->deposit, 0, ',', '.') }} đồng</span>
                    (hoàn trả sau khi kết thúc hợp đồng, trừ các khoản nợ và hư hỏng nếu có)
                </li>
                <li><strong>Hình thức thanh toán:</strong> Tiền mặt hoặc chuyển khoản ngân hàng</li>
                <li><strong>Kỳ thanh toán:</strong> Trước ngày <strong>05</strong> hàng tháng</li>
            </ul>
        </div>
    </div>

    {{-- Điều 5: Nghĩa vụ Bên A --}}
    <div class="section">
        <div class="section-title">Điều 5. Quyền và nghĩa vụ của Bên A</div>
        <div class="clause-content">
            <ul>
                <li>Giao phòng đúng thời hạn và đầy đủ tiện nghi như đã thỏa thuận.</li>
                <li>Không được tự ý vào phòng của Bên B khi chưa có sự đồng ý, trừ trường hợp khẩn cấp.</li>
                <li>Bảo trì, sửa chữa các hư hỏng thuộc kết cấu công trình.</li>
                <li>Cung cấp hóa đơn hoặc biên lai thu tiền thuê đầy đủ.</li>
            </ul>
        </div>
    </div>

    {{-- Điều 6: Nghĩa vụ Bên B --}}
    <div class="section">
        <div class="section-title">Điều 6. Quyền và nghĩa vụ của Bên B</div>
        <div class="clause-content">
            <ul>
                <li>Thanh toán tiền thuê đúng hạn, đúng kỳ theo quy định tại Điều 4.</li>
                <li>Giữ gìn phòng thuê sạch sẽ, không gây mất trật tự, tiếng ồn.</li>
                <li>Không tự ý sửa chữa, cải tạo kết cấu phòng khi chưa có sự đồng ý bằng văn bản của Bên A.</li>
                <li>Không cho người khác ở nhờ hoặc cho thuê lại khi chưa có sự đồng ý của Bên A.</li>
                <li>Không chứa, tàng trữ chất cháy nổ, chất độc hại trong phòng.</li>
                <li>Đăng ký tạm trú theo quy định của pháp luật.</li>
                <li>Thông báo trước <strong>30 ngày</strong> nếu muốn chấm dứt hợp đồng trước hạn.</li>
                <li>Trả phòng trong tình trạng tốt, bàn giao đầy đủ tài sản khi kết thúc hợp đồng.</li>
            </ul>
        </div>
    </div>

    {{-- Điều 7: Điều khoản chung --}}
    <div class="section">
        <div class="section-title">Điều 7. Điều khoản chung</div>
        <div class="clause-content">
            <p>Hợp đồng này có hiệu lực kể từ ngày ký. Hai bên cam kết thực hiện đầy đủ các điều khoản đã thỏa thuận.</p>
            <p>Mọi tranh chấp phát sinh sẽ được giải quyết trên cơ sở thương lượng. Nếu không thể giải quyết, hai bên có thể nhờ đến cơ quan pháp luật có thẩm quyền.</p>
            <p>Hợp đồng được lập thành <strong>02 bản</strong>, mỗi bên giữ <strong>01 bản</strong>, có giá trị pháp lý như nhau.</p>
        </div>
    </div>

    {{-- Ngày ký --}}
    <div class="date-line">
        TP. Hồ Chí Minh, ngày {{ \Carbon\Carbon::parse($contract->start_date)->format('d') }}
        tháng {{ \Carbon\Carbon::parse($contract->start_date)->format('m') }}
        năm {{ \Carbon\Carbon::parse($contract->start_date)->format('Y') }}
    </div>

    {{-- Ký tên --}}
    <div class="signature-section">
        <div class="signature-block">
            <div class="sig-title">Bên cho thuê (Bên A)</div>
            <div class="sig-note">(Ký, ghi rõ họ tên)</div>
            <div class="sig-name">{{ $ownerName ?? '................................' }}</div>
        </div>
        <div class="signature-block">
            <div class="sig-title">Bên thuê (Bên B)</div>
            <div class="sig-note">(Ký, ghi rõ họ tên)</div>
            <div class="sig-name">{{ $contract->tenant->name }}</div>
        </div>
    </div>

</div>
</body>
</html>
