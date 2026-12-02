Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217294;
	b=FsMUWEdNgaUrmM0CRzh+5mdwqSi2z1kbs4Xo3qki8UBkaRUDraGNz61eQUK+M2SBl2hv
	 6ZQU03K/gkQl3LIMOdpcbKBN1PDT/TjasU5cSvgr9hbQCP7q9Sf9PV3PgC8ZiH6GCBvrJ
	 AAqW2zfmfszaGp6WcepbHECPnrUsOQK0ohJoJgL01rJ1v76vmCHCh7KIM/GoKcrBef/al
	 RmvNq6PN7RZ84/vaozxXaUgBP8s+WFhrqcS4Aou1eQAtrwxjzeAeAvnARjGtLOhJnXdv8
	 4tV13/qhAYUKo9wiT1yk9avp1qQh3hqbBu3VCMClSxYC2l4yk9zrP5OSN87kymIS/mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iHNozJnUidQRsDa6eLocZxpJ50PsB4cJV5PbjDTjkV8=;
	b=MGVi4kun3SkgL2PU3hetUKVyKMzBGnDyP7yenUuzh17VPOdOi4Axe9snEMsgE+YS6h/u
	 Uxai/bJHdT1W6Qa1OIi/0TpscjvDPEJcPVljSEKyEpYpnW2XtkJ81x9FZ9IspajRnwV+3
	 IaMYZnPW5C85EB0B+TPgoB+U0+Pnic/mr46Vxsxbc/2GmPM1DR5n0x55ToToSMxToIUSq
	 0F81qSQjJ16nQUzgiBBfhcWe6+oD8iROhGkxskCgUNPTbyITo8tWOPG8OTVQVaL59ilJ3
	 IzO+ywaw342BcyL0otSQxmzUTGmCN7uUdMTpgUk1lq/fMd7UlyWK5B/foOGWv4t6YbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CpMYTQRG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D630606A31A;
	Wed,  2 Dec 2026 13:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D630606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CpMYTQRG
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BkSac672453;
	Wed, 2 Dec 2026 13:14:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=iHNozJnUidQRsDa6eLocZxpJ50PsB4cJV5P
	bjDTjkV8=; b=CpMYTQRGWSrEDsjvDeXROj0zO1OgMsc0BmptLR0tIKniE/YtcSD
	9L+vPK+MO51udIlFuXBUsx0fwz0/MP65eLMaSn6kftFb+H8yThgTPmRbLAC5Kwz+
	XoZOZl4tORufaq4tnAzY0Tul5Qv5vZRHeL+NZWr/s92WaV1akXzfN2qZSh+I0pA2
	BRZByxxw3+yq+fYyU6FYGNMn6Cfn4wMhOezqXXyYQi/ploI8mUq4+W+mBVktosyy
	rwJiiS5GKtQ/qetsDQfsDBJD5xrBozbXKJJlBqoZOr6cBw5t3rL6IWNYUx/i3q7Z
	b/glYxl+sRCmyIVG5+Ugjy7cAehZJBP/cYA==
Received: from aptaippmta02.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm3pqf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 13:14:44 +0000 (GMT)
Received: from pps.filterd (aptaippmta02.qualcomm.com [127.0.0.1])
	by APTAIPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2DECwb1886016;
	Wed, 2 Dec 2026 13:14:42 GMT
Received: from shuaz-gv.ap.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA02.qualcomm.com (PPS) with ESMTPS id 6B2DEfgh1886529
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 13:14:42 +0000 (GMT)
Received: by shuaz-gv.ap.qualcomm.com (Postfix, from userid 4467449)
	id EA4965F1; Wed,  2 Dec 2026 21:14:40 +0800 (CST)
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
Subject: [PATCH v2] Bluetooth: hci_qca: Wait for baudrate change event on WCN6750/6855/7850/QCC2072
Date: Wed,  2 Dec 2026 21:14:36 +0800
Message-Id: <20261202131436.3448000-1-shuai.zhang@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MiBTYWx0ZWRfX0+PH/xvRluhD
 97R2cTaAgB9bLQl3Dgv78OlQ4YvGNbnl7KXsKigf9oSvdAllQo1Oyc/fMxW2mXeIRbFAO3gHztZ
 2IlPnRBnHoDYZuWRRB8XgCbtEqBY8SY=
X-Proofpoint-ORIG-GUID: WUNZP-bTJDdCjgvrzyOI6Qj9U-0raYax
X-Proofpoint-GUID: WUNZP-bTJDdCjgvrzyOI6Qj9U-0raYax
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MiBTYWx0ZWRfXwfH8dtEQoygE
 YiPsjemM3lUa+M4sGVTfS5XEbLaqFP08W1kqA/FdDjHTPAI48i19k3DbzCugHP901YQP6ZmjYGs
 dKmmwSCa5pYPENoaOh5DYPL94zoIcc38LC/Vx+PtrBrkV7iG8XEeR8FZeHRo5i2y9ooMzbBLIij
 uOSe3JDBSvukQNhvyMwHfZdj1J6hNaA/tbHRTaoQ2HtqxQJUJO0Kae09ovK7cVN5ZBUNy9qH9XJ
 3M5nmOi03QrwJ+SteS/jA4T910NVi1H14oWqi7dYJSDQeV7dtVZgpSXUMtDLt3/iaimM0ctDX6B
 /munq6fzrnbda8N/3AVp9v4q+q0ULJ/Mum8wGFnWoz/LXO9LuBhZ5mE1dZWD5NwvDtW/2PpFwW7
 FP/M40ubddlvswC0hS1lircNHOVRKkH9/yh0qkin8YTtCh9rVF7986Jol4Bc+H+pue2jlifhRgn
 cugWnJFP+tIUQBQR5fQ==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b1019c5 cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=HMeSDyb2hytlkPiQSC0A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020052

From: Cheng Jiang <cheng.jiang@oss.qualcomm.com>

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
changes for v2
 -- Change the commit author
 -- Link v1
    https://lore.kernel.org/all/20261202110933.2986272-1-shuai.zhang@oss.qualcomm.com/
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

