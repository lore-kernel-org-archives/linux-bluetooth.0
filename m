Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265820;
	b=xaO5vTrkfzLt6xnsTRIKbKqUuLVeg9oXQe2rOfIWw9dBbC7ftPH1mZihZsQAqvGYcP8H
	 9+8xWRXuBUMxD+SyvmAZDBMwh9h0D7vmVTVt3shg3jUh/InjNS1NqgFkC1Xp/x82ZjRpP
	 XD4gan4JvhhDw1BEVXY9eaYcx1n48weLbz7L7XN8f1aJRvYss+uEqc2cZLB7r2W25oXV0
	 aECe0US94M66RozwGqOMLexIMaAiwZSg0orImBd4t/Mxthp++nDsMOPm9P3G54J+rAwYY
	 rff6sg2brCxEC/cBD6iqegaysz7GB+SAVbjyofoonea8pTHXKYoqI1eEuFF3Mm7PEbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265820;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fXwvXLcNua5I1YqH6D8mCaA+TZSDoxSVXxyTyDYxOds=;
	b=MHP9WYAGmp674Kp6ui0oScr0i0t5GOcgy8h5wnyPckwyvXEcLWKPczfXW5PHS2XWWxAj
	 eZE2a1VihpD1Jb2mYcLjyFdoaFs87tQS6mDtMmJ8b0NIKMJLdpUG1JDl9/kQam3wmSmxt
	 NirX4BzX5uxNouI2nF8JtY77Tz22L9RP3qy1HmSjbooCHLGRJFjyoabifvrDeJRiTser/
	 +uZj3HJqAwMcEUWu4nzCA/EiBFe5pyv66trd5GIYAhnw5YG5R0MmFKBuB/6Ga84ArzGtO
	 BYYhP+S3i2533GJUPrVJqfJoTfpPXAfFr3m4SDxAvaMiNvqAWQwkSw6KGZi1TOQXrDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pl74JnHB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C21606A322;
	Thu,  3 Dec 2026 02:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75C21606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pl74JnHB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3065Fo306544;
	Thu, 3 Dec 2026 02:43:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=fXwvXLcNua5I1YqH6D8mCaA+TZSDoxSVXxy
	TyDYxOds=; b=Pl74JnHBIYDXErqemz0pbnEU5tAJT7SBZyqGb6mgPaTXeKNJ7WB
	UNbzMWdLQ3q101PGTprP1v+BWKaYD4W7PFHN4F5XsPipjfOtKWm3UcS1UQR3FDlH
	2Vr2J5MPKrJxRGeKzKED79/tIqqyKS7XRDcgN5Cyuw3JrWVbX6v1x7586L9rglQO
	tnvCpomJO/iy1nzPBgoKyblvcJUDT0j6YtCnOfSyXbH6DR3Fa7EZ/tdw9IXlwo2O
	MaDORLav4lXf/8zxbn94N3S7do0ibDDCLyt/5T32443iLsUIN8VAtzJhwbcl+qwN
	cXuifH/u7sy90YQTpMDz5xFDehC3odIHJQw==
Received: from aptaippmta01.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaqrt9wkq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 02:43:31 +0000 (GMT)
Received: from pps.filterd (aptaippmta01.qualcomm.com [127.0.0.1])
	by APTAIPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B32hTqO2811359;
	Thu, 3 Dec 2026 02:43:29 GMT
Received: from shuaz-gv.ap.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B32hS9P2811352
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 02:43:28 +0000 (GMT)
Received: by shuaz-gv.ap.qualcomm.com (Postfix, from userid 4467449)
	id 76B4768D; Thu,  3 Dec 2026 10:43:28 +0800 (CST)
From: Shuai Zhang <shuai.zhang@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, chejiang@qti.qualcomm.com,
        quic_chezhou@quicinc.com, wei.deng@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, mengshi.wu@oss.qualcomm.com,
        Cheng Jiang <cheng.jiang@oss.qualcomm.com>,
        Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: [PATCH v3] Bluetooth: hci_qca: Wait for baudrate change event on WCN6750/6855/7850
Date: Thu,  3 Dec 2026 10:43:27 +0800
Message-Id: <20261203024327.2187822-1-shuai.zhang@oss.qualcomm.com>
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
X-Proofpoint-GUID: JQw2cSXcKHPyx2G1ELk-V3sJrk8lFnVW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxMCBTYWx0ZWRfX7wrooSbo6u2s
 PnW0WANJvPx6gRWO/Mw15Sa46gmMRZoiDxMLmZe9wn3cLyD2pa9QJI1xkM9qKZym32OczQ+Jkh/
 VGWWq+dDwaWjpzldE5z19i5pdWthFhU=
X-Proofpoint-ORIG-GUID: JQw2cSXcKHPyx2G1ELk-V3sJrk8lFnVW
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b10d753 cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=kjT_PE3ImQTsrNBdYyAA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxMCBTYWx0ZWRfX0kAR/40tWsmZ
 4f7niYdW9WkawcN/pNFLBbuUkj4SM8DMzBg2s5hetw9K6kZ0SztKBnFxLGL5w9NF30gcL4PavRC
 pxhStrhpaspD63vyD0kXBETF4GsavxJjhorii0XnQnjItk08tp4DCHHzfoNSC0kqPB0Jyxlp1NM
 uzzce6BrbFVqw4kUjmzLY06So5Nse7ld6rwhPWw7dsCcpNjyPPtmsY8cASdw2e75oxMcP7zSDtg
 zQNCaoWMAsizH6txSflPW3jvSONeo04zYsWBNvis7C36R5in+MFeN1/kptkjvZhqvh6/IAS/Xo4
 o0Im2RzFj0P+3VgTfo58Y7Nq7x7VHOAeu4FcEVSpA0A9bfCDqDJPNBAMZfJ75ti7QzSJcTMjPP5
 lKBckE4tZOif8BvH/xhyin3w+yHymSth4M2d1XauiSF0yYQ4KG4KtRVCrSj2mxMR7uvbd4mwygH
 KNgfvsgzEQXk8P6h+ug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030010

From: Cheng Jiang <cheng.jiang@oss.qualcomm.com>

The baudrate change command (0xfc48) is written straight to the UART, so
the HCI core does not track it. WCN6750, WCN6855 and WCN7850
answer it with a Command Complete event. The event arrives while the
first firmware download command is pending and ends up as:

  Bluetooth: hci0: unexpected event for opcode 0xfc48

Handle these SoCs like WCN3990: drop the event in
qca_recv_event() and wait for it in qca_set_speed().

Getting the event also confirms that the controller really switched to
the new baudrate. Without the wait, a mismatch between host and
controller only shows up later as a firmware download timeout.

Signed-off-by: Cheng Jiang <cheng.jiang@oss.qualcomm.com>
Signed-off-by: Shuai Zhang <shuai.zhang@oss.qualcomm.com>
---
changes for v3
 -- Drop QCC2072, it will be resubmitted once QCC2072 support is upstream
Link v2 https://lore.kernel.org/all/20261202131436.3448000-1-shuai.zhang@oss.qualcomm.com/
changes for v2
 -- Change the commit author
Link v1 https://lore.kernel.org/all/20261202110933.2986272-1-shuai.zhang@oss.qualcomm.com/
---
 drivers/bluetooth/hci_qca.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index b6d7d0120..5c65ae44a 100644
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
@@ -1527,6 +1530,9 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 
 		switch (soc_type) {
 		case QCA_WCN3990:
+		case QCA_WCN6750:
+		case QCA_WCN6855:
+		case QCA_WCN7850:
 			reinit_completion(&qca->drop_ev_comp);
 			set_bit(QCA_DROP_VENDOR_EVENT, &qca->flags);
 			break;
@@ -1563,6 +1569,9 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 
 		switch (soc_type) {
 		case QCA_WCN3990:
+		case QCA_WCN6750:
+		case QCA_WCN6855:
+		case QCA_WCN7850:
 			/* Wait for the controller to send the vendor event
 			 * for the baudrate change command.
 			 */
-- 
2.34.1

