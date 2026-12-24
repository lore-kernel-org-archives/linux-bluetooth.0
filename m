Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097857;
	b=LCVEeRLVu63NaTj/ZOx5jc8SuqKAMpXas+xpI0IIzO4IW001GEZEHw1DfECDd30TYV+Z
	 awXcON2+/HtNWVYCWRTR+pBHRjJRRXjimeDQiuh9aYX/dh1M/Hx4+x6w0JdmVEQuC/fwx
	 cO0ej08alz2XwH9qZVf5omQlDSisq43714OdO6qssTGYuVxwUwn6XF2aXQvCKaWUJcmb5
	 izhOOsdq//Tot+K7ZzgQVVf2pG8umSkn+6jacOENgdP5s9qfvoHoqt9Ru7RfFX9uUhPi3
	 NmQAHPU+Hji5c6tjynwiK0beoip5DasTSSlWuoSXzZu3Uj/d6dL0gWCLUMdzFRQU29g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097857;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k7A7uFl2ItjG/KKHMyngplC5NNl6tC2HpaXAisFAhIY=;
	b=NgjtpobQZ9Y1xuU4mka4L0GyIzfxbPb4BT3j6KThxEiz1b5zxIlcVGwgjJZEQI/ufMVv
	 OGO22WE7ZgmOd2r81/tqYCGwQ55/xfCGjq3XU6M0VRboC9O+UlEhQVB0tmNlxaxeEjVwm
	 JjC8cldXddIb563UwVcUwoXUoHYjgo3FHa8hwW59VYgKwJv6FbqxZtkBYGdkLO8Ogi9Lj
	 Nt/3s60vlISUw83POG9Bsl45LBc2u9MdHdfDNDQBGvW7nzjscI6/qBjqPLZdb5t3pn6j7
	 xp3ORwEF+Z8HAMrqRy/n6MnmOmTQB2kjjufo+3K9GFxdW1wiE7Zo7BGZbklmJTUZj2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ICfCKrSW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fWvLQfcv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E3A606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 07:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E3A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ICfCKrSW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fWvLQfcv
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5ShdA3661117
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 07:37:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k7A7uFl2ItjG/KKHMyngplC5NNl6tC2HpaXAisFAhIY=; b=ICfCKrSWRYgHWY80
	ptsrNiQggVC2Yd58NNozEBGkp8EwQTWD9xDlXxamb7H9x5BWHTfQckY2V37FDgVW
	ITTmhaZVi86tTKmhL7KcZTtUhI9rZ8s9MpzrtmsdSPPqdFTKdk1jVVdXNdVf4QuD
	HpFeEx8cFGJDg8mdaRdcvVlzQymAPNmuLOfrqm+deYYUeJWxvoQb/8d8x+GjHwx5
	QWL6diFozyOQ2rw9NVazrA7rguMLPapqXLi0Ez/rEbW5xvpFOeYxKrWmMK9aXc14
	FcvTQLR43B+9gl08VsA0dg9xuUe1q2PWf0OSCMUt7mEMBQ13nQM+SbBAj1CSif/k
	IzyxbA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcekrbu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 07:37:36 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso2486376a91.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 23:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798097856; x=1798702656; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k7A7uFl2ItjG/KKHMyngplC5NNl6tC2HpaXAisFAhIY=;
        b=fWvLQfcvb0QOqXOSAGPxeh0eWrmqSYe6/Xt3JIeVOUi2klTCV/7oIxWi7Pr2IR4iuf
         k6BYlvWJAN625O9LOECYME6JIJUy/XHAlQaOmrC8sPXN9JTwe3sR7M0u13mmSiT6Srpk
         N7GzlXwr658A/AEpWLo/FUg1WNFCSF1jsNX1+2GmKVmwjrMW9BUKzWipSu7ECnY6dQbD
         91g8mfDMG0kqcUy6Kg2SqXEPgbtIkC8ak6aTJ638QGzWBobdm9opv/85a0DLT/6StKtq
         NIPIHql4DjLWG+gXp0Yp46ki9I1U/kPCxUDI7fYnFI9JMKT75scKwePisYpdbiaG7HT5
         m6Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097856; x=1798702656;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k7A7uFl2ItjG/KKHMyngplC5NNl6tC2HpaXAisFAhIY=;
        b=B7KcjDDs4cf0cp+V7txoPQl5eFGE7HDp6O6YjLQKfXQFL/OohQQzmpNt6QWVwC2xYS
         2/dJeu8CzB1MNt8TPT5scQwID8CXpyYvmLOFWtnLthla5d/C+yrpcdouc15lfXCWSXSD
         a+8OWDQL0gHb4PMnWhnZA+KjYNa2qvxlJf/PAx8YA/T3HBLiFOmacpDX9v3C1GlGszNh
         rziO1LMkWao0fjjoceiG1qwgjB6FZ2GqCEjEohbSwJhuXTlmrlMDo2vG77Gg5hyFQPco
         iOZkIwqCApjs9GUu8AJsqk5gswfvQBCyWgTSruDNEGADEA3vHJnWM7Rdn8txu9uYdNCo
         TdGg==
X-Forwarded-Encrypted: i=1; AL+hErFpIabizWs+G+x6D1/zlLirYoqLZEKSXUPMEngpa1ZUu1EA1Fpqb0cDNbmQdNFM0rTvQ3EAYMUxYEbz1+9OU5c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJn4RVMJUy6muyFp1IKPQ2uKggPVvQHVmOOeXxRADAHUBTUz3X
	7a62TcffwImpBdLRvI+AQClllEgHfcn7hb6IwEe62KrQYdmrEWF8gjGHV/8Qu1LRQ98jCIL5qF8
	FUYk+bRbNKU7SRYmEN+8BAs7Xn0IqN9NJ4qQIHy+GeuTgUXtXf3U50MQiSMRdB3ByDwHVx9Q=
X-Gm-Gg: AZFdTZd6PK8R2TlZuuvymZlco2VkAL/ZbLAGbwgEllO9y6xm6KWw+lwhsozdlPI3YMe
	B1gEatbopj8c73fQWYdLHfxc90FbJQ3m64HivIQSLL57YWhW5iEL2goMcoDYfZGjLCcq4C5HN+d
	JhuZ7rF1yjswmOxArjYVrAars15iIudM+4n52q/1eshCoKhmUPWsoO1VRFk84gpcMxzlwON9G1J
	K7ZAWZv1cQybW11yVg71UcZo/pbJSpGeUVn1gPjof8SMO2rQkR3mM3DeKIolnvefH1SwiH3gm65
	i7zWiTQFPrj8oEO702n+gnQsDz/MU2x3zBg38KJOkAenVXOPup5NElX9WsxklrYZiNYt4aTbBMD
	ObBcoyfSRIFhNzK+ByKzktKMdoZC+LXouuJDRAmUeAm1NeqpeclDGtcGu4FJY62jkkjyhOPs6ZI
	JJqW4zchcESDXTb+M=
X-Received: by 2002:a17:90b:3911:b0:3bb:82db:b414 with SMTP id 98e67ed59e1d1-3bbbb451602mr6343159a91.21.1798097855770;
        Wed, 23 Dec 2026 23:37:35 -0800 (PST)
X-Received: by 2002:a17:90b:3911:b0:3bb:82db:b414 with SMTP id 98e67ed59e1d1-3bbbb451602mr6343132a91.21.1798097855218;
        Wed, 23 Dec 2026 23:37:35 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bab2sm12603126b3a.34.2026.12.23.23.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:37:34 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 15:37:20 +0800
Subject: [PATCH v2 2/2] Bluetooth: qca: add QCA6595 support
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
Message-Id: <20261224-qca6595-bt-support-v2-2-7c2117cba675@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com>
In-Reply-To: <20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798097842; l=6282;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=rvpe8l6az1LJPTHRvnRTKq3ouvqK8vKB3LwvpItz1Tg=;
 b=75fz6InSWRc5zVnRg9gFxxMgW4T/lwc7LySbl2KuBw+0V3xB0nvS3hxshHTN+h687wDvVj7ZC
 tNE3rENQ6yMBl+qDtIpSQ+HJcU0EJPxGgumkBYrWi9hncSQcLxPcPYP
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2ccbc0 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=hEvFiPB85x_SHy8LEmMA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: hWgoiHACwVT2fV7qkL6gpA38sDExdxV9
X-Proofpoint-GUID: hWgoiHACwVT2fV7qkL6gpA38sDExdxV9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX2EBIs826Wyhh
 u5S6vYeT0JvdsVzcw331ZzABE4BloXHyEb3MBVcE5DjBXDmXbX2UJmAyM+hNN3zTIuAKvN1FrKR
 mVNdkp5W8qZEaAHnUNoWHeOXrNjH99A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX9kVDisP9Tmn7
 eRTOl6yEo6zijHFUPSOJzR9CoWJmB32zrmTamCi1seEbPPRMxHJXkkkqsaeRHZWRxPMuvSJdCSv
 upla5GI7O349dbLqukCeFI0cwZ9Pmftr3tUJf7wxOtO7tZ+LrH6z1jSEWkdY9xo6ns5XqPfFGF6
 75UejQGljhV/B+y6xxJIKSQLoxBOMCP1cSHRZfImljEbDLPxRt8vwqGXPKEgLLWrbnzjPPtnveR
 K9cYhuLDndFuDjd/90WVzDb6xJgYQm1uewbOJDPJFuUJfgo2DmvfwSnZuJh4u+Rdmv5nR31hPT9
 WIdhZGy9Zi+E0tYQauoURuGnE0nGTMa52JXh27W4wNMd/DhE1iqkv6lakSgPFWNo1h4CL/aPiCA
 HLMQRf5eb8I+da7IyqIAclxvDMUHdG1upCDSJpsYqBAeujPu4fz38VgqH4LNqL2jIRE8zbXDScp
 IYsh0DOycbyv05Z6hMg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240029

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
 drivers/bluetooth/hci_qca.c | 21 ++++++++++++++++++++-
 3 files changed, 34 insertions(+), 2 deletions(-)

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
index 7b4a5ac4f473..cb877da9be26 100644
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
@@ -1561,6 +1564,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		case QCA_WCN3998:
 		case QCA_WCN6750:
 		case QCA_QCA2066:
+		case QCA_QCA6595:
 		case QCA_WCN6855:
 		case QCA_WCN7850:
 			hci_uart_set_flow_control(hu, false);
@@ -1910,6 +1914,7 @@ static int qca_power_on(struct hci_dev *hdev)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		ret = qca_regulator_init(hu);
@@ -1991,6 +1996,10 @@ static int qca_setup(struct hci_uart *hu)
 		soc_name = "qca2066";
 		break;
 
+	case QCA_QCA6595:
+		soc_name = "qca6595";
+		break;
+
 	case QCA_WCN3950:
 	case QCA_WCN3988:
 	case QCA_WCN3990:
@@ -2033,6 +2042,7 @@ static int qca_setup(struct hci_uart *hu)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		if (qcadev && qcadev->bdaddr_property_broken)
@@ -2067,6 +2077,7 @@ static int qca_setup(struct hci_uart *hu)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		break;
@@ -2166,6 +2177,12 @@ static const struct qca_device_data qca_soc_data_qca6390 __maybe_unused = {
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
@@ -2329,7 +2346,7 @@ static void qca_power_off(struct hci_uart *hu)
 		pwrseq_disable(qcadev->pwrseq);
 		set_bit(QCA_BT_OFF, &qca->flags);
 		return;
-        }
+	}
 
 	switch (soc_type) {
 	case QCA_WCN3988:
@@ -2341,6 +2358,7 @@ static void qca_power_off(struct hci_uart *hu)
 
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 		gpiod_set_value_cansleep(qcadev->bt_en, 0);
 		msleep(100);
@@ -2892,6 +2910,7 @@ static const struct of_device_id qca_bluetooth_of_match[] = {
 	{ .compatible = "qcom,qca2066-bt", .data = &qca_soc_data_qca2066},
 	{ .compatible = "qcom,qca6174-bt" },
 	{ .compatible = "qcom,qca6390-bt", .data = &qca_soc_data_qca6390},
+	{ .compatible = "qcom,qca6595-bt", .data = &qca_soc_data_qca6595},
 	{ .compatible = "qcom,qca9377-bt" },
 	{ .compatible = "qcom,wcn3950-bt", .data = &qca_soc_data_wcn3950},
 	{ .compatible = "qcom,wcn3988-bt", .data = &qca_soc_data_wcn3988},

-- 
2.43.0

