Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209791;
	b=iRMsAatbzsyVWVuX157YBSyjCKzryA/klrnMGVxRpXp7hfgWplMu2eVdlP0cmKfE08+e
	 I/KRQ0IKBXSZU/+nPKaotUAAcLG1PzcJuaEyRtzZlFwsajXhoZECjx+CwwRqyOY5/Hnr9
	 V7wOoz9+iP60zobTYGgI3Zq8BnQ4yf3JUEu1Ucdj2epvAb+3qditZ3vpy86q/F8RbZ5Wj
	 MSR3Pwiz0ciJ77SdrfLPFJIL1DMgjSrrnARKm2f9HtlPXxS2xNSmael6AkCqf/BIRAyX9
	 ex2lrxAlIHdqrIvgu2/1myZWMLJKRwABnzM0VKH76oQdZnxBp2wziLN5oNlcBM2vBSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Jh0LuaLlpMi9kakmrwVcy05K5ksRhDdeEJgimkFy71A=;
	b=p4iT0wi5OJ/JaKsbBHQGznVezdCqc7/zzGyMmsl8kH+FVGusKfJdBmYW2ayuFjWALXtw
	 btHV5K3i0+UsRJkaYucknzYjRrh5q8brjUKFuyXb8A4MuVlrJO1oAs7b+VUqC4xvW+uEf
	 DeOafVpmkbMe/7oSeIULHPLU8sTEtMZwRw/gIQfr0uLcdWZsFPuGy3718Eahj+QY7F/vl
	 WUh0yWHfcxK580VEQaapu/w48QP+TyyZJIJysQWeUCRu4fuusdQvMuirgeN0QuMDRxo4B
	 EYkI3XrhBs708OWWANYY+Ycnb74TfBWV+njiO4zrjqBLFvrUZwtEA/7avKAcMAzxGeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WetlRyry;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5CD606A322;
	Wed,  2 Dec 2026 11:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A5CD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WetlRyry
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B2dQD848594;
	Wed, 2 Dec 2026 11:09:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Jh0LuaLlpMi9kakmrwVcy05K5ksRhDdeEJg
	imkFy71A=; b=WetlRyryPw0z4IsEYSh7En4yDPXHwrkZMkQYozWRWBksu06Rr0T
	xALxTY2UOtm1iJYrgdb/I0hSr9Zfi5nlFREXdIkWC8Nj6oD8z4nHC7vSD63rApGI
	oGVyzId5KlpBYspLpYDn8LYsZE/NDpBgOURjKwSA6r7baJJYGXqFBi1pRdhLtCYX
	ozuv/O75rKIxbYrM9QaexK6dhay1cxRWhb0oaeFfXVs9rg3VvyURsUTn57YnyC4P
	vrGDQLEAb5gDBLTy3aCe7D8j/Rae8sTnB61urFvWpRsJhiKjJpskNYZAF+R2kbMK
	qbIdoYl/s4aXFYuw0P5ntanqAy8Px4wgXzQ==
Received: from aptaippmta02.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj430140-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 11:09:37 +0000 (GMT)
Received: from pps.filterd (aptaippmta02.qualcomm.com [127.0.0.1])
	by APTAIPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B9Z541736993;
	Wed, 2 Dec 2026 11:09:35 GMT
Received: from shuaz-gv.ap.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA02.qualcomm.com (PPS) with ESMTPS id 6B2B9Y4X1736984
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 11:09:35 +0000 (GMT)
Received: by shuaz-gv.ap.qualcomm.com (Postfix, from userid 4467449)
	id F123668D; Wed,  2 Dec 2026 19:09:33 +0800 (CST)
From: Shuai Zhang <shuai.zhang@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, chejiang@qti.qualcomm.com,
        quic_chezhou@quicinc.com, wei.deng@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, mengshi.wu@oss.qualcomm.com,
        Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
        Cheng Jiang <cheng.jiang@oss.qualcomm.com>
Subject: [PATCH v1] Bluetooth: hci_qca: Wait for baudrate change event on WCN6750/6855/7850/QCC2072
Date: Wed,  2 Dec 2026 19:09:33 +0800
Message-Id: <20261202110933.2986272-1-shuai.zhang@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX2ixRjGAzlhis
 t7fo1ARDoz9CmTkbZv3f6SHm44m20vQPwAlZcBmZ6SfAebU8IJU6h6Id89P0h97qgHfJ6H5whOR
 74JlGFG+K75teBTYbf53PoGZ3e2czEpE7sX8OPkmRjMa23rhgA5TTkJdvUISlb4d1Dfo5gU+XHd
 TfndsHn5GLNZzbx/czaXZY1XVGP5Nn3MeYK89xtOukPCzanXRTv7jJcNDxQpYbc1PXBWHkskuTp
 A4RujnjMKn/LYn2Ue3DctnJZyONHQJN8zQotqhgQWKI0zmJhJJTRM3FvRCMawvD4L56ArxIMeg1
 HehFtbWIh/uUuouySs5YDDzP7y5uDF3kyfQomDygzNNpN5war0twaIcM/L9PAAir7FxdtzuFZvk
 ZUJl1sweAKq3EqNwYgKw0zmfqhm6vnp0VaVB6BHJzWhF42EEgiw+73J4cR8KJhsbQ3TzEZ0nXdz
 wrfuVPHbMTgxY38Ukpg==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b0ffc71 cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=HMeSDyb2hytlkPiQSC0A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX82rsdsWiTm+z
 hFsh7+vCK74qMbJpC+a3pVO8gD52UWyCGoxNF0ikJZQ9Do24e11v5iMLKJndmuhO+qtbOyEvJqf
 VsRSjdmm8N77km81zLYmix3BBhOhoeQ=
X-Proofpoint-GUID: NOZ03-OccWYaEIRZYcZ_qW0VU37HThy4
X-Proofpoint-ORIG-GUID: NOZ03-OccWYaEIRZYcZ_qW0VU37HThy4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020044

The baudrate change command (0xfc48) is written straight to the UART, so
the HCI core does not track it. WCN6750, WCN6855, WCN7850 and QCC2072
answer it with a Command Complete event. The event arrives while the
first firmware download command is pending and ends up as:

  Bluetooth: hci0: unexpected event for opcode 0xfc48

Handle these SoCs like WCN3988/WCN3990: drop the event in
qca_recv_event() and wait for it in qca_set_speed().

Getting the event also confirms that the controller really switched to
the new baudrate. Without the wait, a mismatch between host and
controller only shows up later as a firmware download timeout.

Signed-off-by: Cheng Jiang <cheng.jiang@oss.qualcomm.com>
Signed-off-by: Shuai Zhang <shuai.zhang@oss.qualcomm.com>
---
 drivers/bluetooth/hci_qca.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index b6d7d0120..73722bbf1 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -1229,7 +1229,10 @@ static int qca_recv_event(struct hci_dev *hdev, struct sk_buff *skb)
 		 * vendor command).
 		 */
 
-		if (hdr->evt == HCI_EV_VENDOR)
+		/* Newer SoCs answer the baudrate change with a Command Complete
+		 * instead of a vendor event. Drop it too.
+		 */
+		if (hdr->evt == HCI_EV_VENDOR || hdr->evt == HCI_EV_CMD_COMPLETE)
 			complete(&qca->drop_ev_comp);
 
 		kfree_skb(skb);
@@ -1527,6 +1530,10 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 
 		switch (soc_type) {
 		case QCA_WCN3990:
+		case QCA_WCN6750:
+		case QCA_WCN6855:
+		case QCA_WCN7850:
+		case QCA_QCC2072:
 			reinit_completion(&qca->drop_ev_comp);
 			set_bit(QCA_DROP_VENDOR_EVENT, &qca->flags);
 			break;
@@ -1563,6 +1570,10 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 
 		switch (soc_type) {
 		case QCA_WCN3990:
+		case QCA_WCN6750:
+		case QCA_WCN6855:
+		case QCA_WCN7850:
+		case QCA_QCC2072:
 			/* Wait for the controller to send the vendor event
 			 * for the baudrate change command.
 			 */
-- 
2.34.1

