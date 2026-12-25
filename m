Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798211797;
	b=LuTvd1xfEOifW40g1lBdCKfZ9qSHWvCWIz7M4TZD0ZuCOQE1sYYYAByoG/gFPyI3rQId
	 6FCkjZBfRPPHeklaRIL58bRh82WSa4aZX3IYy1ABlEXjCQyvgWcP1gZZJXaGb7NuCw0kE
	 zqYYSiaJbmbwXzMoYsdmvaC1jEkUYuyzIBzoMm7btWk/NVn+FLYtVBZA3ouKnW/5QqFTC
	 LdO79UtePMl4jv2/B4wiEkbzHYfty4XCtVZ8EJ62YrdiOxgDrhCfDsK1W9o/TiKV8mp1V
	 y5l22WcljaWuM0wfM0ElZvJEiR0s/zcQXrbfkaf7E0gEho0MNf4n1QlF9DmYP57fruQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211797;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uPAdwZR2gMvsEHepfF05ATfZTZi+3ppTyqJtBKv/t1k=;
	b=WtLZt7Db/te2rNRlxkgKC3z9qjySaBkMrxJtjyGQK6sKCQn/5lTEoq67QijVouo0ReWl
	 8LAC/cloYuiMcnd0DsQfSXy4FOzYBAEuBMqTFjcuEhtuQYg0oT46xL7EPP4INqn2f5PcL
	 ka2d4wv3JC93Eh4QLgBnKvn+k9YJus9SFQjAB9IgQL+Vd/YTsLejqi3Ut4kCiGqBPii9X
	 V59W57wkP46E83Hq3NaV3e2WFWJ0ONw6pLORqKG5sAw5JNAb4SoeRzWixAHBOpJ6yEC0f
	 VeWQrBLVsyZvMj66HBvbUKA1jrfEH+YpjRddsmwm4fSS42QFZzq64PKQz8r2nl06dag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pcFsgpnM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy3YgvOM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D89606A329
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 15:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D89606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pcFsgpnM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy3YgvOM
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPCBb1s499540
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 15:16:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uPAdwZR2gMvsEHepfF05ATfZTZi+3ppTyqJtBKv/t1k=; b=pcFsgpnMuDVDwcBA
	CRz6Y2JXziUQX+4lgpMNNkUdI96865d/ep9Q6agZGabia/vNpzizd3wjJDKj+8rX
	pNhklvKgxVwL5Ieyj11b4EnljwEbHAwoN/IadQau6tlD/wRPFeWjVRsZHKY2DnAm
	bYSOrViYgJNogG/CvyOSaJ8X6THwsjRESb+2tusQ/MhfWVdGbw6Y7Gb60Tj1iGlB
	ZLBmnCx/x4yDL7rYillHSsuFskqJWDFsVa/xbYd6W88Uvux0GwcBvLTksd79zauM
	FpndN5q1UNWgsnCKRx60iI2eHGXTeqAaSclynY+T7VlMaulffk9WV/8kS9Q8CiT4
	NWB6Qw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js86bacxw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 15:16:36 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aa7b42477so6198266eec.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 07:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798211796; x=1798816596; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uPAdwZR2gMvsEHepfF05ATfZTZi+3ppTyqJtBKv/t1k=;
        b=Dy3YgvOMbdGAFXFnRNZdqVn4/QnuBN437FsUfLzoUL7A+RAtqeAv4khrG6Qgr2vR12
         vwsiyMJuoiXJQCRi/g2aJceF5gmDlJ01M12ix9AFP7Y3aAkGuk3YtIofkBwTyerAi9lS
         8B1amG4XetajrE+UftGR6W+X7fK+Mi5dgKjYpI23aMAIUwjc3EhfIjcGL7hfYPGNxNFm
         nZSRzVyC2/6yJGLpsw+YNIjklkiE3S05dLQfOUznaydg1UgoqeUanywg7yB7HXAA/Rtg
         U60Lu41HqXyJn6sKKZ96ikPvJrNIj4J9VjPLy9UalJHKgTXFV0Hb79dk6HCUNo32Y0Zz
         Hiww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798211796; x=1798816596;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uPAdwZR2gMvsEHepfF05ATfZTZi+3ppTyqJtBKv/t1k=;
        b=nYMSfTBWcG0zVH7MROMVFWI70WQnSfLC5tznUi11P5EjwTRYlrV7iS/aOP1oXImVOx
         pZkzv7Y38Kvm1vFNo/uaEbbZtSZtO6CQK7hRdVMaAZncDQ8Up0GKjpfn3PEuKO3KyvHk
         qCoPb6D7UY+abea/ug7qu8qDetEBzfSkjFQ+Sl+ULGdSb14ZnZGDV2DoZkR5DJDSblu9
         OmVgB8dg693dgghoxIxtA91hIGGMjK6n2/ZtLqCcOT6jx8zVdTZQRzLYX9pnQFpNYYTV
         TEfexv+/VKIxLAmZbs9pq0qvhICLBFijquuU2fyQkkdbZGJ9knWSeGvWM5VhgDgeprNu
         nfTg==
X-Forwarded-Encrypted: i=1; AL+hErFhRw0UfTqMyzgTbCaqNYsX21G+3soXdMUJrUt11ePzviQSqIjrigKC5hqExWHTVHXT9pd10I2C6xZyWTKx4eA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFsGUkIzOqTuVqNYcN0lS9JMpmKfEBSECpDCF+gGdlIm1QYBaj
	K+dhfL3xFZdNNAK4zmIdXxjaPmyab4N2iPbAHuG7cAeBp0K9Fq514NLfU3SAJr/3yYD3SND+KqS
	7IJnFqVlKLoh9exFn6gO5Jp9mCruy92eDBs7k8VZGPajCJ5s20gesQrUbt78qM86/2bFpR/+1Z/
	Uh4ItBtA==
X-Gm-Gg: AZFdTZdh47RkUS4cmRrA/ObFdGThluY+3qKV2yKl0RDvlC66kxb3bU5jI8BIf3MZbUa
	xZh3oHrdiJpgJHK22g9utk0wTQxWPWqjnhaXgcrR6Krcn2HIjDwnAtuwm0RcVuNQ/g9KUIQtB20
	rmApzWwklli+pmBBwm3PjtmLfkPxtz/JVUQjd487jlKD6l3fMjTqMFICrTy+3XAwijVMod2fNKg
	q89hz/jIDKrGF7FnAwYAKMk8bfzbZyIKOP5V3cYzz6Z+/UBmPT38ZaLmUn+aUcrR4J8uD8qGaJe
	p2JT2LTT/3zxYDwYzfvkos3a9fBN+BTbR8pew2PSHl75SK3OqU4flwBq6TYsW40hS1CrskSpdwr
	YfBB8MYc4xGtsNp1WPfrdwVP+DDog8eEf1H8nDylkN96g9/26+x4Z8FHdt5A3QCMr88j9lM4cEv
	fjN1LPj3rGjtSnn0U=
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr17822993eec.5.1798211795531;
        Fri, 25 Dec 2026 07:16:35 -0800 (PST)
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr17822955eec.5.1798211794850;
        Fri, 25 Dec 2026 07:16:34 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm28674378eec.29.2026.12.25.07.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:16:34 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 23:16:21 +0800
Subject: [PATCH v6 2/2] Bluetooth: qca: add QCA6595 support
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
Message-Id: <20261225-qca6595-bt-support-v6-2-873611105267@oss.qualcomm.com>
References: <20261225-qca6595-bt-support-v6-0-873611105267@oss.qualcomm.com>
In-Reply-To: <20261225-qca6595-bt-support-v6-0-873611105267@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798211783; l=6782;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=ilvv5aVqswIz2DDs8gbD3mk/Uh5TwCZs+LdU5gRNF3s=;
 b=PZ6Bl7pGtuzcSI3JJqdG4DMsKv/UCRe4J8uuHsyZPVEXUhJIYh5dGCCRWZXDcKWF5dIV9YBYc
 BcH77Ccte+wAOF1MLAS8ls66Evox5PE503F1zgdyIoehTq8AcRxr8RJ
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX2elKVfTeztKi
 BuujY/xImby1JpimJ9JhiWKfRBZ29QdqCZTuRObfdWPPmD5q6fmy9a6xlHakwY6nHElQqTzZBr1
 pi93zRvBF1LT86mVIcSop96f8vSmLMo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfXxJ2xzMm7u8bl
 tX2Ruql834JeJhNk9H4HWWPIA7AzSTN0dVq8i1K3U0aTlumnkv5WF5FGsJ5SoNEtFn6aAIioFh4
 nBuXP3IrHyVpfk5SOydOeh/KCR5hyKJRg1y8A9i2iXSa5kdwTzLCSjAKw9WxYKrCpkj8fjvPdDG
 PBL2RYJjin+ZClB3A9zLaozUAq0hl+GyxKTSzhacL0Hj5Sv4Ts5drGagVojThpuVX5DliEcJFsY
 fEOInDKu677ZXYpTmGhkwR+U85siexvbB97TzF3i/DGRVX4JdFAmJdi2dOPsoPa3YS6M3om0d2F
 6GiiiNYsE5Rsdwu2GI56AzHTfsbUta+mrm/hH4CRQZTDLwbMSnWKz385wTnGWCBYXBxmXPQ2FSh
 pRrUaMM7oEMsaesEnkbb1uJmKqoMf8krlTGS8K7L5Qy7rBo3uFNmF6fyYEtWoC/p3x01X9FjQYD
 MuLtbLEobLvrZ4kq+Jg==
X-Proofpoint-ORIG-GUID: sYFgJIMy7FiCkDbSQrQuPuyjYfC-R7D7
X-Authority-Analysis: v=2.4 cv=Cr8q4X4D c=1 sm=1 tr=0 ts=6b2e88d4 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=hEvFiPB85x_SHy8LEmMA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: sYFgJIMy7FiCkDbSQrQuPuyjYfC-R7D7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 clxscore=1015 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250060

Add support for the Qualcomm QCA6595 (Genoa) Bluetooth controller.
QCA6595 is a UART-based Bluetooth controller in M.2 Key-E form
factor. Power sequencing is handled by the pwrseq-pcie-m2 driver.

The firmware uses the "gn" prefix: gnbtfw for the patch binary and
gnnv for the NVM configuration. The chip advertises wideband speech
and valid LE states capabilities.

Also fix a whitespace error in qca_power_off().

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
 drivers/bluetooth/btqca.c   | 15 +++++++++++++++
 drivers/bluetooth/btqca.h   |  1 +
 drivers/bluetooth/hci_qca.c | 23 ++++++++++++++++++++++-
 3 files changed, 38 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btqca.c b/drivers/bluetooth/btqca.c
index 2b186de8f64d..b364ca9b2c96 100644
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
@@ -886,6 +890,13 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 			snprintf(config.fwname, sizeof(config.fwname),
 				 "qca/htnv%02x.bin", rom_ver);
 			break;
+		case QCA_QCA6595:
+			qca_read_fw_board_id(hdev, &boardid);
+			qca_get_nvm_name_by_board(config.fwname,
+						  sizeof(config.fwname),
+						  "gnnv", soc_type, ver,
+						  rom_ver, boardid);
+			break;
 		case QCA_WCN3950:
 			if (le32_to_cpu(ver.soc_id) == QCA_WCN3950_SOC_ID_T)
 				variant = "t";
@@ -941,6 +952,9 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 	}
 
 	switch (soc_type) {
+	case QCA_QCA6595:
+		/* Logging configured by NVM, not by an explicit HCI command from the driver */
+		break;
 	case QCA_QCA2066:
 	case QCA_QCA6390:
 	case QCA_WCN3950:
@@ -985,6 +999,7 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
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

