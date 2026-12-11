Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967069;
	b=Sj8e58OzkcnnrmSnx6I40eL8aSynFHo02jM6elWqBfJm3Yr1tQ4dmx01db/R/sf0TqRQ
	 yoq+ANazxS+wvMZhwk46YF3out40qZ9pUMabyprA8/kTSXnwUSQy1L+2gh2dG8eNEMuGU
	 jTT4T7gFj15THmanIBfywZDHxDGFwoLjZV4p5fDj4DkQAh2P3eK0DxwolvQm8eF2kiGNK
	 gmesC+i18vzwY7OtI89lNjDgFaL0y7foXsQW5CgprARUGTpGwf/HvYeftJIp0V60uwAsa
	 HyEffYM4xIP1C4NCJkGDX4qiJJVuGzsQ1mbt8SZNA68Ws/8KNJEi4ao8RjyoDJRkCWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=y4EZ4DZURUSFnCQKOsU0d45GVnTvTo6rPervk4IRANY=;
	b=Q8Pmz3KA8YYdmqd7i2vGnw3gRDns7CuU8vyFE9vLCOypnthDuc8s1Vsfqqr3SXRF/gtT
	 Z8mMjvhwCgzzFJGAByb04nyjb3FaXKiZWQA+7zwIF+9MUHCPEws32EKeW/p6STmrJOWxJ
	 rDDG38QvlYYAKPQOFO4LOLrwsVDCF1BWnlYNaMJHCb5yOqycl5EsAmyLZyW+nToxcVopr
	 IU+kJ9zJFo6ryclg7jiICRpb1KTL0zI+oIGB8R4ADyAG+VIGI3qSu+nybsE+7xDszM9Az
	 wffdUzLgg5ZGrhTmcbAciDUW+WTMLaOl+GqUm9bfv9g6kJ400d6E2qt4JjaESLDLT5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YPst2coT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aP1JcsAQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5843C606A336
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 05:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5843C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YPst2coT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aP1JcsAQ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uD9k1847523
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 05:31:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y4EZ4DZURUSFnCQKOsU0d45GVnTvTo6rPervk4IRANY=; b=YPst2coTvOnAt3LX
	3KfDTtYWn5MWhELrLA/kzifP5DGiVsV9iDpG4ziTBUByJlQ4SAxYDJlXbgnjf60q
	n4O0l4GtvWOZvWU/tUhiTmO2BzDNLv3wQ7RI66UsdoQ7eHYyquY6CB4UN4YxRPMW
	acbwBlhGfFQ4SiP1OS4G9BEUBXbOzfZM32OxZJXS5N7aiFqSRgpqQc984l2M+Fq+
	lEjZPqrM/+MUWPHLI1DOiy+TW1du0Ruh8u2oju/1BT1j9F1XS8bVQdFVrQa1V/fR
	v8atw7aEPmGhmBwJQ4Qf766D8SPkb9PTfsmFe21TYr48Vh/mMw7fIBcD+W3YXwy4
	+inXUw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fb8w44-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 05:31:08 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f439ebdb49so1425245ad.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:31:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796967068; x=1797571868; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y4EZ4DZURUSFnCQKOsU0d45GVnTvTo6rPervk4IRANY=;
        b=aP1JcsAQXTkClXEFAuBC8s+w/TbLIJms1hmMMpfvDTYmzXMF2pRA3b7Dz/JyW61PDX
         wCEx6TRH2cZ92d6pGLR8LxlGIT/wSkfxPu5bXsuWfCy87PDdMF5iVINMW457u3ptb043
         j15hMW84LKYuJbRDlF//I2wvTXoviYSkUlRjZ5fr8xGcfh8vixJVbWwrm8SReWa/nwcI
         y/fUj2Wy2GwgYcWf78VrAoZmX0bXuYLK/9GJPxGDhijBYLh59EvLJytcyDcRuN7JWO0+
         uXCLzQEBuO3zH6XeOQY1tpX47G6yRO60XKjfM+4rfBJ4IHbjZwnW3Hjkwdpt50i1vhPg
         iJdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967068; x=1797571868;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y4EZ4DZURUSFnCQKOsU0d45GVnTvTo6rPervk4IRANY=;
        b=dgfp+zPp2FoMy8YWW/YV+NVRYXYumLCWNEtb5fAtwKuLny9oy4z/d/MBB9rS4NUc9l
         0J0XYHCJg9sBcw3Ow8VhQULy96lAh+akJ2ka89QbviZOb6lN5U2yF95xAfSe90IEwLWR
         JC5VXje8qTkRXrajgTZEl61sYK2Zz7MnyI6zCAfc2SZUSssbPCs4FRmaNFVDxt0Ej0+7
         qr4I3j2kX7yiRdyCBIKbd+PCjo3PxFIWbFKI+BQubEHKcCGgYqwTR0eOp40zF6c+J6AB
         z2BAvO9ndnSmR8KdLTMCy3EPu4omNgIqh92CYBIZtnMBmEskYsoTY5HIlTZvgzF4O32O
         u1nQ==
X-Forwarded-Encrypted: i=1; AL+hErElf3ZyQZPNg+SIRzJehXSFvTgYq9qVv/9qWV+8+NwxZGzL8klWfLuuRn1H6k10Q5vTsIi55TToFK3p+7fInsE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQAMJGnsfmRRXZ2YbWcEnpID/V3d0sFXp46r1hllOrA2NlGW4g
	TfcTJUdu+1LwcAQMiXW/t3Xig0RLBKK+Ze5I4P5Us/o7rrQVhgvWKSgCZhxD3cB1UaSVUuLUqY3
	XPfs9RTX9ViEPZASer2Lkqh6KDvC7XoP4PyWOY4frey6Sqj6f57C7dyNHo7dssEsaEZjoI3s=
X-Gm-Gg: AZFdTZdzg4d1uOsR6LV3lHYOM3z6qYDxkY9PvLTIRH9eIQo1PekXLP/fRwHp9Y0wnjH
	HlMvAiwXNAvKd1f8hpbkb/p+OFtzN6pO+OYCd0RvgEk8VzPS9kEENlw/BbRsEStn87H+y/ATWnO
	VuulBqcmY2U0GPTlveB+53a8ptjTqHNMeTHH7cRtWU8sC822BLAOYMhgWEjZ5HEw2h5cM9Ql43f
	qLzCFoEW0UxttZfjN6LQdbLdOS8ttJjf9Gkxd1L7WejhdJ7qaM3uIKiRDmg6rz8BGyAH8H7g9x3
	0XfVsdHsx5HM9d393l40nK7Egui0/RuiYb0ACFs2tCRrIagoV3Z+dJXSiQ8YzvCfM0DnR5DT9mZ
	hOAuYXm/3gE8PjrLXkA3hwns9D5UG0HwIhckose1UIhSfA3KjBpB7JRvUD4rxKDggD9uLa+ygI4
	tzZlfU3HkRXvqiaC/yQzjL
X-Received: by 2002:a17:902:f647:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f47b593ce4mr26994105ad.1.1796967067983;
        Thu, 10 Dec 2026 21:31:07 -0800 (PST)
X-Received: by 2002:a17:902:f647:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f47b593ce4mr26993725ad.1.1796967067505;
        Thu, 10 Dec 2026 21:31:07 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9763basm7959925ad.13.2026.12.10.21.31.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:31:07 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 21:31:03 -0800
Subject: [PATCH 1/2] Bluetooth: hci_conn: Introduce
 HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE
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
Message-Id: <20261210-fix_hfp-v1-1-b1abf827d314@oss.qualcomm.com>
References: <20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com>
In-Reply-To: <20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com>
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>,
        Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>, stable@vger.kernel.org,
        regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX5Qu5eyu7Aw14
 ZLhPg5xkhrMD5PMe0DxQk0tBnzpIlkQVGiR4wwLuW0mVjjwr7sxlWM+OlpJgtv1eUdSh2PQaCKs
 Cr4ELrWD5BWnG4oFtvA52jnKSp9jylU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX3goFEwTV7WpC
 Ze/GPhhUnO7TYjGQGTwE5zLas8hExAUdZZ8pGV51JdnqVI8BtLokyHLqJk/7+0f3826bSYYstPe
 /9B8a/UJmSM0l5cqj9jijcm62By51WC/auphPx+Ok8fbhjFaXVpoBKsJ8bbWuE8umZLFmYZqUMS
 ic8oBQ18u5+ZYbV5oyh5OnsvBLgD0/bB1wLz0YHg4EROujz2QY/wRth2BqkizoevkjCKTwfrxLs
 BY7RDsZ5r8DDcGEyotFPil1MS37Qmln/8D+GGWz/2/pkEo7hzUSEBZ0wDKrsi6RRmsV+Se3/fd1
 hzeByula+GyAviP2pkroN22BjcFxGd/7u/raZo78LGfmIrNqaC3mrl5nSjzz56AdGe+YEJ3XQA8
 oSGxmhCdcu45fnjsZY8+jo5ZzvORjfe9OGKY1SY9AMdG13ijqsEe6pd/EjYQiCPDecG3y5L2wFC
 xctFPu6NvOg0IOeK3Nw==
X-Proofpoint-ORIG-GUID: C47f4vwjGD0-BOJAiDkivuoaWZeDDjtm
X-Proofpoint-GUID: C47f4vwjGD0-BOJAiDkivuoaWZeDDjtm
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1b8a9c cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=vW8Em88gJ0fmBBKWW4cA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021

Core spec v4.1 introduced HCI_Enhanced_Setup_Synchronous_Connection,
and has had the requirement below for HCI data path since then:

  "The Host shall set the Input_Transport_Unit_Size and
   Output_Transport_Unit_Size to be equal. For HCI Host transport
   the Host shall set them to 0."

But some controllers violate the requirement and reject
HCI_Enhanced_Setup_Synchronous_Connection with "Invalid HCI Command
Parameters".

Introduce the quirk for such controllers. When it is set,
hci_enhanced_setup_sync() does not set [Input|Output]_Transport_Unit_Size
to 0 for HCI data path.

Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
Cc: stable@vger.kernel.org
Cc: regressions@lists.linux.dev
Cc: Kiran K <kiran.k@intel.com>
Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
 include/net/bluetooth/hci.h | 12 ++++++++++++
 net/bluetooth/hci_conn.c    | 10 +++++++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index ac64780274a5..50ba26f77b34 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -266,16 +266,28 @@ enum {
 	 * When this quirk is set, disables the use of
 	 * HCI_OP_ENHANCED_SETUP_SYNC_CONN command to setup SCO connections.
 	 *
 	 * This quirk can be set before hci_register_dev is called or
 	 * during the hdev->setup vendor callback.
 	 */
 	HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN,
 
+	/*
+	 * For HCI_Enhanced_Setup_Synchronous_Connection, its
+	 * [Input|Output]_Transport_Unit_Size shall be set to 0 for HCI data
+	 * path as required by Core spec. But some controllers reject 0 with
+	 * "Invalid HCI Command Parameters". When this quirk is set,
+	 * hci_enhanced_setup_sync() does not set them to 0.
+	 *
+	 * This quirk can be set before hci_register_dev is called or
+	 * during the hdev->setup vendor callback.
+	 */
+	HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE,
+
 	/*
 	 * When this quirk is set, the HCI_OP_LE_SET_EXT_SCAN_ENABLE command is
 	 * disabled. This is required for some Broadcom controllers which
 	 * erroneously claim to support extended scanning.
 	 *
 	 * This quirk can be set before hci_register_dev is called or
 	 * during the hdev->setup vendor callback.
 	 */
diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index efeeb78585c4..1556cc3a2cf9 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -277,29 +277,33 @@ static int configure_datapath_sync(struct hci_dev *hdev, struct bt_codec *codec)
 
 static int hci_enhanced_setup_sync(struct hci_dev *hdev, void *data)
 {
 	struct conn_handle_t *conn_handle = data;
 	struct hci_conn *conn = conn_handle->conn;
 	__u16 handle = conn_handle->handle;
 	struct hci_cp_enhanced_setup_sync_conn cp;
 	const struct sco_param *param;
+	bool broken_hci_tu_size;
 
 	if (!hci_conn_valid(hdev, conn))
 		return -ECANCELED;
 
 	bt_dev_dbg(hdev, "hcon %p", conn);
 
 	configure_datapath_sync(hdev, &conn->codec);
 
 	conn->state = BT_CONNECT;
 	conn->out = true;
 
 	conn->attempt++;
 
+	broken_hci_tu_size = hci_test_quirk(hdev,
+					    HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE);
+
 	memset(&cp, 0x00, sizeof(cp));
 
 	cp.handle   = cpu_to_le16(handle);
 
 	cp.tx_bandwidth   = cpu_to_le32(0x00001f40);
 	cp.rx_bandwidth   = cpu_to_le32(0x00001f40);
 
 	hci_dev_lock(hdev);
@@ -322,17 +326,17 @@ static int hci_enhanced_setup_sync(struct hci_dev *hdev, void *data)
 		cp.in_coded_data_size = __cpu_to_le16(16);
 		cp.out_coded_data_size = __cpu_to_le16(16);
 		cp.in_pcm_data_format = 2;
 		cp.out_pcm_data_format = 2;
 		cp.in_pcm_sample_payload_msb_pos = 0;
 		cp.out_pcm_sample_payload_msb_pos = 0;
 		cp.in_data_path = conn->codec.data_path;
 		cp.out_data_path = conn->codec.data_path;
-		if (conn->codec.data_path) {
+		if (conn->codec.data_path || broken_hci_tu_size) {
 			cp.in_transport_unit_size = 1;
 			cp.out_transport_unit_size = 1;
 		}
 		break;
 
 	case BT_CODEC_TRANSPARENT:
 		if (!find_next_esco_param(conn, esco_param_msbc,
 					  ARRAY_SIZE(esco_param_msbc)))
@@ -350,17 +354,17 @@ static int hci_enhanced_setup_sync(struct hci_dev *hdev, void *data)
 		cp.in_coded_data_size = __cpu_to_le16(16);
 		cp.out_coded_data_size = __cpu_to_le16(16);
 		cp.in_pcm_data_format = 2;
 		cp.out_pcm_data_format = 2;
 		cp.in_pcm_sample_payload_msb_pos = 0;
 		cp.out_pcm_sample_payload_msb_pos = 0;
 		cp.in_data_path = conn->codec.data_path;
 		cp.out_data_path = conn->codec.data_path;
-		if (conn->codec.data_path) {
+		if (conn->codec.data_path || broken_hci_tu_size) {
 			cp.in_transport_unit_size = 1;
 			cp.out_transport_unit_size = 1;
 		}
 		break;
 
 	case BT_CODEC_CVSD:
 		if (conn->parent && lmp_esco_capable(conn->parent)) {
 			if (!find_next_esco_param(conn, esco_param_cvsd,
@@ -383,17 +387,17 @@ static int hci_enhanced_setup_sync(struct hci_dev *hdev, void *data)
 		cp.in_coded_data_size = __cpu_to_le16(16);
 		cp.out_coded_data_size = __cpu_to_le16(16);
 		cp.in_pcm_data_format = 2;
 		cp.out_pcm_data_format = 2;
 		cp.in_pcm_sample_payload_msb_pos = 0;
 		cp.out_pcm_sample_payload_msb_pos = 0;
 		cp.in_data_path = conn->codec.data_path;
 		cp.out_data_path = conn->codec.data_path;
-		if (conn->codec.data_path) {
+		if (conn->codec.data_path || broken_hci_tu_size) {
 			cp.in_transport_unit_size = 16;
 			cp.out_transport_unit_size = 16;
 		}
 		break;
 	default:
 		goto unlock;
 	}
 

-- 
2.34.1

