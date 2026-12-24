Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100200;
	b=hVJFjpKMJrKhBdjgIqEn2Wd9Kk1wPvbviZAj0T8CuKFQl3J2fWzbRwJ83CDEaEAqHkUI
	 azG7QvFdxnmrwBRbJsmfhtzjzvL3ooJT/cB+A23+/rSxz1yomaVuSz63P6EuNpl5UOWpf
	 2MKmsjMZ9hwCuelmETP5atdCZKlcgZH8fBje9HedyUtw9FlRCJw5E2uIsGljmGt6otd5D
	 WW3FTkuWc+DqDOR3asqgU29nC57SDMuKxNqBAnfX1kEWlmT3kooZl/LXdfiES4F7i31xB
	 cJ24JwFbmHK3H88M+Ld6M1dcFS0vf8BNs9xM04S98ombOmcpxZO+TVCkRh4pMKciTfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IN+8K9tNp3wxF/vZ7W2qev+UPcQuGDkIT/53KSPnzWY=;
	b=BHH6euoLieweXQgfxlSixVXKwKlXpgMY5F+YEzwbKUnxkJSO/Y9V6tD/B2r5nWbuIIYk
	 Lh3bDCkLefDXjfyRqx/6Nbp5yQXNuiAuKnU7ihz6TdIpbmMg82+cLxYQKRMWrmG2YE2WI
	 wgAnSeBfpE1S+OyfAx/GPx18XNAvKQ/O66qeUdp470U8Z723vezTfkoyIvFyTTAF5FCAs
	 +kC5yiRZPBTZcqJfVLVUFjIMCx/v3pIDNgm8tO6vJAylWZqkKjdLPXrJ/Y7rW+V4Zd9hn
	 YEy3h5Ll3QgNsdEhuccSrToiib7J16mgSnNGOvZI6gRLgfRde5CC3ocLy86qS8fGtzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VnFtTJMb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UFJOEHT8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568EC606A320
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 08:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 568EC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VnFtTJMb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UFJOEHT8
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SNr03721879
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 08:16:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IN+8K9tNp3wxF/vZ7W2qev+UPcQuGDkIT/53KSPnzWY=; b=VnFtTJMbuDFOwB0A
	onXgxyiNPccU9F0Uhq1p63Nljral3d0ZcAZGdIEF0LoS/4ss7UakEZlRHKBeIVdC
	i1zWX1EDXdwu3+XCF8dzY4AtAmbsOQy0wdLx9q+7uX54eSqusEJXUwnuoin3mF3m
	d8FehrThZ/4uHa+wG3NXfYu0a0heAp7J2lSexryMIOf6fkyMcBs3hOV7qkhaG2Nu
	1pCFtQJzsP1IJiBzlKvVexbVgmsl6IoIPu8kyC4rcXd0GaLyW5lCPdraCG8/CsaW
	zJUDS/InkyPjc37vazLHscdhccw91z3idQhCtFZvvkYpBw+PB/R2qlhyoV9P5Zbk
	jhGgRA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbctybr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 08:16:39 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa8523538so2824744eec.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 00:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798100198; x=1798704998; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IN+8K9tNp3wxF/vZ7W2qev+UPcQuGDkIT/53KSPnzWY=;
        b=UFJOEHT8OIDTtYZKE+RcN72tDUJSmSyuJg33+Q5n2IzkYNn33jom6823MJp7/DLHUh
         Vi/ADPWE+oQvjGnKrCY4s/7QSyWJNsJ1k+i1kIA2n/YhFLfNz9pKlZK9tg43PvSnwizI
         gSdDJHS/PtDs1A0Qf2oxmawU8nKz/Z6keKa1apRICl7Kzg+d9WF2rlkLCLWRC2ugQYxm
         +KRBwsHaW7/jNfvYy8dBk3K/mQjTQS9kqqntoeBnzplhzFzmKGAICfq/xp8o5VQOWGHu
         HhNqZ/w2Chj8hAfr0zQjGLn6rFqTw7rrhoZWtU6zpDb423CVfDb3QTg059wj9MDJBku0
         R6cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100198; x=1798704998;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IN+8K9tNp3wxF/vZ7W2qev+UPcQuGDkIT/53KSPnzWY=;
        b=Dp81IPnWTnoAksnhv2zgAmVappG8bagz2kjDelX2MQBfb90+zA+Su60NcryJ8BWme0
         BaReCuP4NjePBkxKmqvHexJC06MMeoUo7XcfxmeZrw92H1Sl2Einhf9ji17KgyLQlfqq
         FNZ4aXGFZOdcD0hNr1Ph5d5mJNGfpKpn/sdQtqc56mHWyRWD2Boz/QZCVyPryjgnJAra
         YymZ5vLaXTlzcBxhJQfBkLiDUnHrFR75CUuVjo4FmkjMhBQ8IXt0Gd+aJPI3LhCIPnFU
         CCMZIFXKoxULP9ob6CXog3iqMaaqMNkopTbZc0KkkSOMxZRDnSGrto/mmlpyhkCxDNuF
         nt1A==
X-Forwarded-Encrypted: i=1; AL+hErGfZS3ShtmMPdoA4xy8bvc1WD1HiwfjdZKzFWRmgab6eAJoa9H6cuV5IF+QF95dkjjVotNrpmgEuCEMpnH50Bo=@vger.kernel.org
X-Gm-Message-State: AB4q+uECmWFTTNfSTpBUF/RVUbg/zSO3DHW/0r6KNXiw62/icA5MyOIF
	aodVsjKdK9BG2kBGpUXr/9RgsdMBpleBWWRWA2HO1sbcFWRVZ6jM5kTzSJj4CXXcyXNbgoI3zrK
	9k6La84lT4MyUOlJQvy8ugyba0TMUfIupiWkEx5Eq/Smbl+GLnCsF2ILsxejMUa6qP/CG034=
X-Gm-Gg: AZFdTZfPOtLYjKU96iVwbjdkxHB6TVeU5kE03Z8gz+FYdlS/AQxRlvnGOWfj9DrXsnl
	zMYEZVX4Gj5waAF+4DbpjpSccM7j0OkAYtc1fM352kt1cOWkSyZwJPsERgeezX8icOpltcEPZKS
	pzOh+Is50HYrkbxP2qCnykgwH449bfwFA03ehGQy6eY/yZFsKwnVp7MW6pCtAGfpVJsS50+bgUi
	gcOdNhXppRGheQROUqapCIG85eXYvhqjz5bBEGgiVqe6HyiApABAmZ+uVhOpYv7C+emAfcOYxOc
	qjXoPi7pSg3DxwhAEoFWPKWhb4dwRKy63xT4QPIsNCr5f9rBLOmTWcs8vu3IbEHBm6YS7bLRk4k
	TRKAPoLMDmFG7fQ2E5LsDFIa8tyAPDZVm/1F9d3XMiJmrj/41ywTC7LILNpGcFI+LP4H+eRBvV5
	5JlN3Q1B+eaC0L8YU=
X-Received: by 2002:a05:693c:239d:20b0:387:435c:c223 with SMTP id 5a478bee46e88-38b279592d3mr7205518eec.32.1798100198125;
        Thu, 24 Dec 2026 00:16:38 -0800 (PST)
X-Received: by 2002:a05:693c:239d:20b0:387:435c:c223 with SMTP id 5a478bee46e88-38b279592d3mr7205480eec.32.1798100197460;
        Thu, 24 Dec 2026 00:16:37 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm60862913eec.24.2026.12.24.00.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:16:37 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 16:16:25 +0800
Subject: [PATCH v3 2/2] Bluetooth: qca: add QCA6595 support
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-qca6595-bt-support-v3-2-49834b21deec@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v3-0-49834b21deec@oss.qualcomm.com>
In-Reply-To: <20261224-qca6595-bt-support-v3-0-49834b21deec@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX4hWBqwhKoBpm
 1m6Uja+vgdAnycxml4mrvfY2lykVLhfoizAKlzbAEICcGI8e9gFmJRxxPs2QEmjCiYBxWf5adJn
 y1XPpXKcXEiF6D1ooHV+r7oWSQNQ4eo=
X-Proofpoint-ORIG-GUID: eSAxqGcUQuAj0qQx2F03vEANZ_m-m-yN
X-Proofpoint-GUID: eSAxqGcUQuAj0qQx2F03vEANZ_m-m-yN
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2cd4e7 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=hEvFiPB85x_SHy8LEmMA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX5JTmD0OskKW5
 nYGjXFS9SM5Opfi/CYowDmBc2KI7BN+u6S2b0aFvns5+6V4/b3gPXsJo8+3qXDphDl0NYNw2ZK2
 X+S06ZQULNqSFjRUTFqqb/JLWFNJj+GnuVhYtP0z0Fm0YonYcTiVKcjLUR+/xZsjaVHfX/IpWs/
 o8LUq+JTAI1MPz9w/HulPdanzKZdWHjgsuaTqMEqkSgvRxjPZdc+UjTsEzSlVJ6+qMV4Izaoxa5
 aMDCU0JAAoq2LHwjlrf+FCx7dAbjRnIagv1VDPsjaGxT0NBwZTm+9JFLiWt7H7iQ1/bakfXS2M+
 JRcWZKjcWVtgp4txlIbM+Hi2ieICalLvNiX2jianMUb7THuZ3BRkng/29sVmU9ks0uue+7JgWrO
 jx1BP3ef3K3xoFp3oo2aaxr0uxGKTqQwozqLv4lPfcynq4EU6DpMvs39tlTwtJ2wDTSk88khFL7
 Y+rZbMORffv4fhztxPw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240032

Add support for the Qualcomm QCA6595 (Genoa) Bluetooth controller.
QCA6595 is a UART-based Bluetooth controller in M.2 Key-E form
factor. Power sequencing is handled by the pwrseq-pcie-m2 driver.

The firmware uses the "gn" prefix: gnbtfw for the patch binary and
gnnv for the NVM configuration. The chip advertises wideband speech
and valid LE states capabilities.

Also fix a whitespace error in qca_power_off().

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
 drivers/bluetooth/btqca.c   | 14 +++++++++++++-
 drivers/bluetooth/btqca.h   |  1 +
 drivers/bluetooth/hci_qca.c | 23 ++++++++++++++++++++++-
 3 files changed, 36 insertions(+), 2 deletions(-)

diff --git a/drivers/bluetooth/btqca.c b/drivers/bluetooth/btqca.c
index 2b186de8f64d..428c21f899e0 100644
--- a/drivers/bluetooth/btqca.c
+++ b/drivers/bluetooth/btqca.c
@@ -793,6 +793,10 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 			snprintf(config.fwname, sizeof(config.fwname),
 				 "qca/htbtfw%02x.tlv", rom_ver);
 			break;
+		case QCA_QCA6595:
+			snprintf(config.fwname, sizeof(config.fwname),
+				 "qca/gnbtfw%02x.tlv", rom_ver);
+			break;
 		case QCA_WCN3950:
 			snprintf(config.fwname, sizeof(config.fwname),
 				 "qca/cmbtfw%02x.tlv", rom_ver);
@@ -860,7 +864,8 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 	/* Give the controller some time to get ready to receive the NVM */
 	msleep(10);
 
-	if (soc_type == QCA_QCA2066 || soc_type == QCA_WCN7850)
+	if (soc_type == QCA_QCA2066 || soc_type == QCA_QCA6595 ||
+	    soc_type == QCA_WCN7850)
 		qca_read_fw_board_id(hdev, &boardid);
 
 	/* Download NVM configuration */
@@ -886,6 +891,12 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 			snprintf(config.fwname, sizeof(config.fwname),
 				 "qca/htnv%02x.bin", rom_ver);
 			break;
+		case QCA_QCA6595:
+			qca_get_nvm_name_by_board(config.fwname,
+						  sizeof(config.fwname),
+						  "gnnv", soc_type, ver,
+						  rom_ver, boardid);
+			break;
 		case QCA_WCN3950:
 			if (le32_to_cpu(ver.soc_id) == QCA_WCN3950_SOC_ID_T)
 				variant = "t";
@@ -985,6 +996,7 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 	case QCA_WCN3991:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		/* get fw build info */
diff --git a/drivers/bluetooth/btqca.h b/drivers/bluetooth/btqca.h
index 8f3c1b1c77b3..51acd279d582 100644
--- a/drivers/bluetooth/btqca.h
+++ b/drivers/bluetooth/btqca.h
@@ -155,6 +155,7 @@ enum qca_btsoc_type {
 	QCA_WCN3991,
 	QCA_QCA2066,
 	QCA_QCA6390,
+	QCA_QCA6595,
 	QCA_WCN6750,
 	QCA_WCN6855,
 	QCA_WCN7850,
diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index 7b4a5ac4f473..e7406ed08bc9 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -1389,6 +1389,7 @@ static int qca_set_baudrate(struct hci_dev *hdev, uint8_t baudrate)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		usleep_range(1000, 10000);
@@ -1477,6 +1478,7 @@ static int qca_check_speeds(struct hci_uart *hu)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		if (!qca_get_speed(hu, QCA_INIT_SPEED) &&
@@ -1521,6 +1523,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		case QCA_WCN3998:
 		case QCA_WCN6750:
 		case QCA_QCA2066:
+		case QCA_QCA6595:
 		case QCA_WCN6855:
 		case QCA_WCN7850:
 			hci_uart_set_flow_control(hu, true);
@@ -1534,6 +1537,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		case QCA_WCN3950:
 		case QCA_WCN3990:
 		case QCA_WCN6750:
+		case QCA_QCA6595:
 		case QCA_WCN6855:
 		case QCA_WCN7850:
 			reinit_completion(&qca->drop_ev_comp);
@@ -1561,6 +1565,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		case QCA_WCN3998:
 		case QCA_WCN6750:
 		case QCA_QCA2066:
+		case QCA_QCA6595:
 		case QCA_WCN6855:
 		case QCA_WCN7850:
 			hci_uart_set_flow_control(hu, false);
@@ -1574,6 +1579,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		case QCA_WCN3950:
 		case QCA_WCN3990:
 		case QCA_WCN6750:
+		case QCA_QCA6595:
 		case QCA_WCN6855:
 		case QCA_WCN7850:
 			/* Wait for the controller to send the vendor event
@@ -1910,6 +1916,7 @@ static int qca_power_on(struct hci_dev *hdev)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		ret = qca_regulator_init(hu);
@@ -1991,6 +1998,10 @@ static int qca_setup(struct hci_uart *hu)
 		soc_name = "qca2066";
 		break;
 
+	case QCA_QCA6595:
+		soc_name = "qca6595";
+		break;
+
 	case QCA_WCN3950:
 	case QCA_WCN3988:
 	case QCA_WCN3990:
@@ -2033,6 +2044,7 @@ static int qca_setup(struct hci_uart *hu)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		if (qcadev && qcadev->bdaddr_property_broken)
@@ -2067,6 +2079,7 @@ static int qca_setup(struct hci_uart *hu)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		break;
@@ -2166,6 +2179,12 @@ static const struct qca_device_data qca_soc_data_qca6390 __maybe_unused = {
 	.num_vregs = 0,
 };
 
+static const struct qca_device_data qca_soc_data_qca6595 __maybe_unused = {
+	.soc_type = QCA_QCA6595,
+	.num_vregs = 0,
+	.capabilities = QCA_CAP_WIDEBAND_SPEECH | QCA_CAP_VALID_LE_STATES,
+};
+
 static const struct qca_device_data qca_soc_data_wcn3950 __maybe_unused = {
 	.soc_type = QCA_WCN3950,
 	.vregs = (struct qca_vreg []) {
@@ -2329,7 +2348,7 @@ static void qca_power_off(struct hci_uart *hu)
 		pwrseq_disable(qcadev->pwrseq);
 		set_bit(QCA_BT_OFF, &qca->flags);
 		return;
-        }
+	}
 
 	switch (soc_type) {
 	case QCA_WCN3988:
@@ -2341,6 +2360,7 @@ static void qca_power_off(struct hci_uart *hu)
 
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 		gpiod_set_value_cansleep(qcadev->bt_en, 0);
 		msleep(100);
@@ -2892,6 +2912,7 @@ static const struct of_device_id qca_bluetooth_of_match[] = {
 	{ .compatible = "qcom,qca2066-bt", .data = &qca_soc_data_qca2066},
 	{ .compatible = "qcom,qca6174-bt" },
 	{ .compatible = "qcom,qca6390-bt", .data = &qca_soc_data_qca6390},
+	{ .compatible = "qcom,qca6595-bt", .data = &qca_soc_data_qca6595},
 	{ .compatible = "qcom,qca9377-bt" },
 	{ .compatible = "qcom,wcn3950-bt", .data = &qca_soc_data_wcn3950},
 	{ .compatible = "qcom,wcn3988-bt", .data = &qca_soc_data_wcn3988},

-- 
2.43.0

