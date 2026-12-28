Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435716;
	b=bKNyswMOyWX/HBp61jV7Oax93Hvq+XFgaPlYaYsqgTWJuERzpzkcNqNZM56+vxn+5bK1
	 yUgCCSONd3S1njIzO0RVRFJwLA2LJd33pSPQ71vgFD405bTxJ5PGCNixv/UUORHJdbmaV
	 0cXdG+TvGaEijN2eEGH1TU1Z1d+h8HPdw+veCcJxOX4vYUwoCCz5QgaYlvf1ZwgV0qD4p
	 hNmOwDNk+j2poM53GDTz30ZIC+41poSQEwlyS8dnuEYstn8ibG5++j5HAKotKJrZHIwwk
	 1jSb2kiUHy4YoiUwdtj6MSoDYZqehd6qO7LSqvPqEp9xIBPtOoaqbvp9uQ+ASKL39lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=b4Z3jBBossTSDtL7DpPP1XkbGEnxBObZCaxk4K4jeHs=;
	b=FVqfvvEOHNG4u+hakbW7AP0XXzEi5fmWsNy+tNp8hkeligHlkDY3Hnpn8iCEVOXfAFTv
	 TXbh0omDW9bhAFw1hCnztlZN0NXDWH+YjQS1+MO/S8rnesmJ1sfVmElMpKiTdj++v0xQd
	 M33mVjD9/OrIo7WsZQyHVD/iqsRNgsUTkDfvLPVNy1Txux1Jp7owrjKPvmiyRgNcwhO/e
	 baddLyEWbqwKH9a8jW2d4KigNh/n5Stwr8+9oTzUJTGVG1lDKSkK3+E2eRP8u6Mi1kBVc
	 or5UfAZ9udjb1pGvKsVZVqt8YRYCQ34KEh/uEuxTJrcyU5ZGOYn6F1rydu4cEJsNyyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a77h2Iyq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PYNMwszx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A004A606A68F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 05:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A004A606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a77h2Iyq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PYNMwszx
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pa3b3817791
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 05:28:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b4Z3jBBossTSDtL7DpPP1XkbGEnxBObZCaxk4K4jeHs=; b=a77h2Iyqd3W7Qio3
	o8PQzjuLnZja2y0JQI6W98tvfnb0r851lLLfp8cNGGSzpIKo1MaPBbI2GtBjAntE
	I/0btWSqEY2XDAYij16hPK/8+WR1az5CcfPsiEVVE/w/B2jGncZR42QK3E6REopd
	x9i/N6yrv1brqxB1ybERD/uX/Szpr+YzfUU6Nx4pOL8SnIIfH6LzD3iNRhkfoSgK
	3ueQOh8Z/AwfQoBhuP17NcBsvBUj+3nN9Wgej4wyDlLEra0OWmmN1O3QjIDcqxV9
	g54CBJaxuQgEuOFdx0zmInoXSE1R/lua/gf77vxBN55Sx3SAbh7efW+Yzot6AiSO
	u46d3w==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55ym0t0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 05:28:33 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8660fa615ddso351364a34.3
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 21:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798435713; x=1799040513; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b4Z3jBBossTSDtL7DpPP1XkbGEnxBObZCaxk4K4jeHs=;
        b=PYNMwszxxYj3kV6oZWCTB6kU1go9omIIY79ZPbmNCdF6riw9pysjMxganL95Kes1oW
         sIgGdb+F2s/T8XisERF6Y9pPVowKvdXxsQUtDhrNrlT+gbw74vmiIuaCwjY16YxGU8IF
         QTBXN6h9amsYrZm6XXWuBASu8HrynKrdqjvDEQEf+wSBKM4aLQjgfTLMny04/lm7c0EY
         dgB2YcIm8wmccvFDP1sU8NdqE0GBopl2QM+I73CgbwkrmNohcLS/sMKMWp+62Fx11I/g
         DikLv7gH/Kghlof2KX35+UnnXp1NHoYb0td+v+vEo3Uct6DGl4ZEsM7SYFlrNno6WxQX
         ox6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798435713; x=1799040513;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b4Z3jBBossTSDtL7DpPP1XkbGEnxBObZCaxk4K4jeHs=;
        b=Yj1Z5LpgEhpkkjptvo2Xo5yI3N3KlzgB/nXswMzVp1BRoVsWQyD3mPDmM1ubR5OJJz
         SDFl3GeoSpgFs5+VpsVPykxccmgKjPnBXNS3Yu8MMIgSewIW5isV6K8KbsAsPhlLZOvE
         U+M9yMpZGiUfPXJuGuKDGHzy85W+NWJyWV9+cEgMeqgqhJK8mtg5dCf5INl+72RjmzgN
         p2ancBurSkQ0CM8CB5Z9caNatXzXb+tUIKhR2qhb/nmRIPja1AM/2rq+Q91+rU1wU6Vy
         LTt2WIaOjY7zEt0LzSlD2Rbo+M9zYSIzeG5KU+Q9z4Rb2zy0QaghOkQYADfurSqse8RU
         LPGQ==
X-Forwarded-Encrypted: i=1; AL+hErE0kDFIF26t/Z4riPT9/FQR9TXUGcDg6AXPmeeqhPNLPX5HHzDudwm0vte6QdeoXO9A5UNxIKMKvTSM7KFHgoI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKId1IWLpGimsV7ORzcXkoxGcKdkPG2nJ2NbC/rEQOpzVscIT8
	IYAQP0SO7ucF+4SGDgzQgAZL7rPcWWp6R79LEtGALq/gPdbOAY+57bPtgT86ZIoTUlNUy2NbpyJ
	oOJNRwUPQ0YxA7jDbhaveu24GIPx2g7VQ3WMk0g3a8FTOOZyeZ8IG2HHeeGLGzX1Ik8lTXVlylx
	cJP4E=
X-Gm-Gg: AZFdTZfGnBgA37iE3+AbIFnmsaqUhfG+K0fmOFPyw2LASf3wNzvVRG9LpXCk6bOg5o8
	QdptFG4zoKcFc7qUKDRf7elsl2ZA0L/+6Wj6QrrAoagBQiUr04OO1T9VKqeuK4MITIGXqTRK5b2
	DqRbRlgKWfTdTy7SDykZX9TQl/0VhS0OKSJaI9Z1hbBWIlXfhmJr98+j5aafXyASfTB7obFLWdE
	i12Pv5g01hYRnbd5KXgjs9d+0hw1PDVb11Qd3lQnYEMEQsG5olTE1BFSg/3OZjqGr5X3pNs7WI2
	toX5roivVjpN/KCA2Kxb+LAVVtghB5xL0FpLZnCJa5i8XYsQEZ0Rm1gNn2zHqqxYEcGcK05pH4F
	3WNcLeyIeZPUERtiLk6dw2MWBQSzFMveekRueWeIkqAslhLPH7i2bdXU+EiS1r4zIJdkDtKR2OK
	wPvrBRRIsXIcteADbbBxP8e2hmZDxS934=
X-Received: by 2002:a05:6820:a284:10b0:71a:ef18:ef3 with SMTP id 006d021491bc7-73ab46a8bbamr14760690eaf.0.1798435712416;
        Sun, 27 Dec 2026 21:28:32 -0800 (PST)
X-Received: by 2002:a05:6820:a284:10b0:71a:ef18:ef3 with SMTP id 006d021491bc7-73ab46a8bbamr14760682eaf.0.1798435711776;
        Sun, 27 Dec 2026 21:28:31 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm20971747eaf.3.2026.12.27.21.28.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:28:31 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 21:28:20 -0800
Subject: [PATCH 2/2] Bluetooth: btusb_qcom: Simplify memdump after
 driver-local devcoredump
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
Message-Id: <20261227-btusb_memdump-v1-2-52cb5329ed32@oss.qualcomm.com>
References: <20261227-btusb_memdump-v1-0-52cb5329ed32@oss.qualcomm.com>
In-Reply-To: <20261227-btusb_memdump-v1-0-52cb5329ed32@oss.qualcomm.com>
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>,
        Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMCBTYWx0ZWRfX2ghLgPT9SMmW
 LeLXSBsulM49cPmZZpNlSTNnWAkAxcCC0+DcEVPnu933npSyn7WC7bW7OB79MNUrXxfpWCU3oLZ
 BsjtgPY3pLoKNprJHEM64THl465gFHQ=
X-Proofpoint-ORIG-GUID: Ryx5Oh5zvrzR72Vu-D3-WbHurti2Bhfw
X-Proofpoint-GUID: Ryx5Oh5zvrzR72Vu-D3-WbHurti2Bhfw
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b31f381 cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=I3wLzCGQijdrLV4hBhwA:9 a=QEXdDO2ut3YA:10
 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMCBTYWx0ZWRfX1AfRDjLL+Waj
 Mdl2gwfnCWg0oVdXA3t2F78KFP7KDprHX02tF5o6HmEB5lVaTDHPymlVTRcr0cXce3tT5JAucyI
 iccGkfyf9gp6QXOg4B/oikGVtrzDAsA9aqDY/+MTZHvZv7a2tWsMbkHx2k+9F/CmxjMBWtqqaJ9
 YJUsxNP1jspA0Vs36F8cuymrctfxsq01kQX+8I8ZEcCTa3e8xuQy3fbpSeGnjCke6iCQKOtl4l7
 B9aBuC3lDCY7mFDhVKYGqu/eBfMhwXnIZNSiXUTZl3EQyRZYo/+eZJjQbcnpo6HE9J2D5RIsydt
 Z+25FGlIj81jZgHOJHJZzqhV8ZluWIGhMgy4ZnMjiqZMiHicQV9qQYLkvnlDx+R57XKKOMrpeVF
 3HtCz+kAKwDCfg8x8KOt4SFpB4whe6SwS0T+1tqM694fnlP8X3pnZJp2riLcvYj3Db7tgvy47w4
 1r5Nzi1p8OE4+KEh4TA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280020

Simplify memdump with the synchronous driver-local devcoredump
qhci_devcd_*() as follows:

- Unify the memdump header building into btqcom_memdump_hdr(), which
  calls the hook xport_hdr() to add extra transport-specific info to
  the first header, and pads all headers uniformly.

- Factor out memdump size and pending flags calculation into
  btqcom_get_memdump_size_flags().

- Remove md_submit_err, md_submit_size, btqcom_memdump.submit_size,
  md_state, and their logs, which are redundant since qhci_devcd_*()
  already tracks its own state and has the necessary logs.

- Remove md_ready and QBT_FLAG_MEMDUMP and always register devcoredump,
  since qhci_devcd_*() works the same whether CONFIG_DEV_COREDUMP is
  enabled or not.

Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
 drivers/bluetooth/btusb_qcom.c | 392 ++++++++++++++---------------------------
 1 file changed, 133 insertions(+), 259 deletions(-)

diff --git a/drivers/bluetooth/btusb_qcom.c b/drivers/bluetooth/btusb_qcom.c
index 18c20e5a3cb1..76f4aef755de 100644
--- a/drivers/bluetooth/btusb_qcom.c
+++ b/drivers/bluetooth/btusb_qcom.c
@@ -81,18 +81,16 @@ static const char *qbtc_category_name(int category)
 /* BTC has PERI / TME-L subsystem */
 #define QBT_FLAG_HAS_PERI		BIT(0)
 #define QBT_FLAG_HAS_TMEL		BIT(1)
 /* BTC supports AOSP / MSFT vendor extension */
 #define QBT_FLAG_AOSP_EXT		BIT(4)
 #define QBT_FLAG_MSFT_EXT		BIT(5)
 /* BTC supports software reset */
 #define QBT_FLAG_SW_RESET		BIT(6)
-/* BTC supports memdump */
-#define QBT_FLAG_MEMDUMP		BIT(7)
 /* take foundry as a factor to select NVM */
 #define QBT_FLAG_FOUNDRY_NVM		BIT(8)
 /* select NVM based on board ID to download */
 #define QBT_FLAG_BID_NVM		BIT(9)
 /* fall back to the default NVM if no board-ID-specific NVM exists */
 #define QBT_FLAG_NVM_FALLBACK		BIT(10)
 /* reset PERI HCI by QHCI instead of QDFU */
 #define QBT_FLAG_RESET_PERI_HCI		BIT(11)
@@ -131,17 +129,17 @@ struct qbtc_id {
 	u32		rom_version;
 	const char	*name;
 	const struct qbtc_info *btc_info;
 };
 
 /* multi-subsys BTC here */
 #define QBTC_INFO_FLAGS_MSUBSYS	(QBT_FLAG_HAS_PERI | QBT_FLAG_AOSP_EXT | \
 				 QBT_FLAG_MSFT_EXT | QBT_FLAG_SW_RESET | \
-				 QBT_FLAG_MEMDUMP | QBT_FLAG_BID_NVM | \
+				 QBT_FLAG_BID_NVM | \
 				 QBT_FLAG_NVM_FALLBACK | QBT_FLAG_CMD_TIMEOUT_MEMDUMP)
 
 static const struct qbtc_info qbtc_msubsys_qcc2072 = {
 	.category = QBTC_CAT_MSUBSYS,
 	.flags    = QBTC_INFO_FLAGS_MSUBSYS,
 	.fw_dir   = "qca/QCC2072",
 };
 
@@ -671,25 +669,22 @@ struct qhci_devcd {
 };
 
 /*
  * struct btqcom_memdump - collect memdump from a QHCI subsys
  * @size: total memdump size to collect
  * @subsys: QHCI subsys this memdump belongs to
  * @seqno: next expected sequence number
  * @from: which channel this memdump comes from, marked by hci_skb_pkt_type()
- * @submit_size: bytes submitted to HCI devcoredump for the subsys
  */
 struct btqcom_memdump {
 	u32 size;
 	int subsys;
 	u16 seqno;
 	u8 from;
-
-	u32 submit_size;
 };
 
 /*
  * struct btqcom_data - transport-independent per-device common data, allocated as hci priv
  * @drv_name: driver name
  * @btc_name: human-readable BTC name
  * @category: driver-perspective BTC category (legacy/unified/multi-subsys)
  * @flags: QBT_FLAG_* flags for BTC/board and default config
@@ -699,20 +694,16 @@ struct btqcom_memdump {
  * @board_id: BT board ID
  * @ver: BT version
  * @build_info: BT firmware build info string
  * @fw_dir: firmware directory configured by user via sysfs
  * @fw_logging: firmware logging configured by user via sysfs
  * @misc_flags: flags made from QBT_MISC_* bits defined above
  * @work_flags: flags made from QBT_WORK_* bits defined above
  * @dwork: delayed work to handle @work_flags
- * @md_ready: memdump functionality is ready
- * @md_state: devcoredump state as notified by the HCI devcoredump core
- * @md_submit_err: first error submitting to HCI devcoredump, 0 if none
- * @md_submit_size: total bytes submitted to HCI devcoredump, headers included
  * @md_pending_flags: QMD_FLAG_PENDING_* flags tracking per-subsystem memdump
  * @md: per-subsystem memdump collection track
  * @devcd: driver-local HCI devcoredump
  * @req_mutex: serializes sync requesters
  * @req_wait_q: wait queue for the requester
  * @req_spinlock: protects @req_state, @req, and @*req
  * @req_state: request state, see enum qhci_req_state
  * @req: the in-flight request, valid while @req_state is QHCI_REQ_PEND
@@ -735,20 +726,16 @@ struct btqcom_data {
 
 	const char *fw_dir;
 	u8 fw_logging;
 
 	unsigned long misc_flags;
 	unsigned long		work_flags;
 	struct delayed_work	dwork;
 
-	bool md_ready;
-	enum devcoredump_state md_state;
-	int md_submit_err;
-	u32 md_submit_size;
 	unsigned long md_pending_flags;
 	struct btqcom_memdump md;
 	struct qhci_devcd devcd;
 
 	struct mutex		req_mutex;
 	wait_queue_head_t	req_wait_q;
 	spinlock_t		req_spinlock;
 	int			req_state;
@@ -1059,78 +1046,77 @@ static int qhci_devcd_complete(struct hci_dev *hdev)
 static const u32 btqcom_memdump_maxsize[] = {
 	[QHCI_SUBSYS_PERI]	= SZ_256K,
 	[QHCI_SUBSYS_BT]	= SZ_1M,
 	[QHCI_SUBSYS_UWB]	= 0,
 	[QHCI_SUBSYS_TMEL]	= SZ_256K,
 	[QHCI_SUBSYS_INVALID]	= SZ_1M,
 };
 
-/*
- * btqcom_memdump_hdr_room - helper to fill a memdump header up to 512 bytes
- * @skb: the devcoredump header skb to fill
- *
- * Return: bytes safe to write into @skb.
- */
-static int btqcom_memdump_hdr_room(struct sk_buff *skb)
-{
-	int end_marker_len = sizeof(HCI_DEVCD_HDR_END_MARKER) - 1;
-	/*
-	 * don't use skb_tailroom(): observed to differ from requested
-	 * alloc_size - skb->len
-	 */
-	int avail_room = HCI_DEVCD_HDR_SIZE_MAX - skb->len;
-	u8 *ptr;
-
-	/* 1 char + '\n' at least */
-	if (avail_room >= end_marker_len + 2)
-		return avail_room - end_marker_len;
-
-	if (avail_room == end_marker_len)
-		return 0;
-
-	/* Avoid a blank line ('\n\n') in the header */
-	skb_trim(skb, HCI_DEVCD_HDR_SIZE_MAX - end_marker_len - 1);
-	ptr = skb_tail_pointer(skb) - 1;
-	if (*ptr == '\n')
-		*ptr = ' ';
-	skb_put_u8(skb, '\n');
-
-	return 0;
-}
-
 /*
  * btqcom_memdump_hdr - build the 512B memdump header
  * @hdev: the HCI device
- * @skb: the skb to build the header into
+ * @is_first: whether the header to build is the first one
  *
+ * The first header also carries generic and transport-specific info.
  * Its 'Memdump Size' field is the size of the following payload.
+ *
+ * Return: the header skb, or an ERR_PTR() on failure.
  */
-static void btqcom_memdump_hdr(struct hci_dev *hdev, struct sk_buff *skb)
+static struct sk_buff *btqcom_memdump_hdr(struct hci_dev *hdev, bool is_first)
 {
+	int end_marker_len = strlen(HCI_DEVCD_HDR_END_MARKER);
 	struct btqcom_data *qbt_data = hci_get_priv(hdev);
-	int avail_room = btqcom_memdump_hdr_room(skb);
+	struct qhci_devcd *qcd = &qbt_data->devcd;
 	struct btqcom_memdump *md = &qbt_data->md;
 	struct qbtc_subsys_data *subsys_data;
-	char buf[HCI_DEVCD_HDR_SIZE_MAX];
 	struct qhci_btc_ver *btc_ver;
+	struct sk_buff *hdr_skb;
 	const char *build_info;
 	u16 board_id;
+	size_t size;
 	int len = 0;
+	char *buf;
 
-	if (!avail_room)
-		return;
+	hdr_skb = alloc_skb(HCI_DEVCD_HDR_SIZE_MAX, GFP_KERNEL);
+	if (!hdr_skb)
+		return ERR_PTR(-ENOMEM);
 
-	len += scnprintf(buf + len, sizeof(buf) - len, "Header Size: %d\n",
+	buf = hdr_skb->data;
+	size = HCI_DEVCD_HDR_SIZE_MAX - end_marker_len;
+	if (is_first) {
+		/*
+		 * Compatible with the HCI devcoredump which appends '\0'.
+		 * DONE is used since only qhci_devcd_complete() creates
+		 * the devcoredump.
+		 */
+		len += scnprintf(buf + len, size - len,
+				 "Bluetooth devcoredump\nState: %d\n",
+				 HCI_DEVCOREDUMP_DONE);
+		len += 1;
+
+		len += scnprintf(buf + len, size - len, "Driver: %s\n",
+				 qbt_data->drv_name);
+		len += scnprintf(buf + len, size - len, "Vendor: Qualcomm\n");
+		len += scnprintf(buf + len, size - len, "Controller Name: %s\n",
+				 qbt_data->btc_name);
+		len += scnprintf(buf + len, size - len, "Controller Category: %s\n",
+				 qbtc_category_name(qbt_data->category));
+
+		if (qcd->xport_hdr)
+			len += qcd->xport_hdr(hdev, buf + len, size - len);
+	}
+
+	len += scnprintf(buf + len, size - len, "Header Size: %d\n",
 			 HCI_DEVCD_HDR_SIZE_MAX);
-	len += scnprintf(buf + len, sizeof(buf) - len, "Memdump Size: %u\n",
+	len += scnprintf(buf + len, size - len, "Memdump Size: %u\n",
 			 md->size);
-	len += scnprintf(buf + len, sizeof(buf) - len, "Channel: %s\n",
+	len += scnprintf(buf + len, size - len, "Channel: %s\n",
 			 qhci_pkt_type_name(md->from));
-	len += scnprintf(buf + len, sizeof(buf) - len, "Owner: %s\n",
+	len += scnprintf(buf + len, size - len, "Owner: %s\n",
 			 qhci_subsys_name(md->subsys));
 
 	switch (md->subsys) {
 	case QHCI_SUBSYS_PERI:
 		subsys_data = &qbt_data->subsys[QBTC_SUBSYS_PERI];
 		btc_ver = &subsys_data->ver;
 		board_id = subsys_data->board_id;
 		build_info = subsys_data->build_info;
@@ -1143,285 +1129,205 @@ static void btqcom_memdump_hdr(struct hci_dev *hdev, struct sk_buff *skb)
 		break;
 	default:
 		btc_ver = &qbt_data->ver;
 		board_id = qbt_data->board_id;
 		build_info = qbt_data->build_info;
 		break;
 	}
 
-	len += scnprintf(buf + len, sizeof(buf) - len, "SoC Version: 0x%08x\n",
+	len += scnprintf(buf + len, size - len, "SoC Version: 0x%08x\n",
 			 btc_ver->soc_ver);
-	len += scnprintf(buf + len, sizeof(buf) - len, "ROM Version: 0x%04x\n",
+	len += scnprintf(buf + len, size - len, "ROM Version: 0x%04x\n",
 			 btc_ver->rom_ver);
-	len += scnprintf(buf + len, sizeof(buf) - len, "Patch Version: 0x%04x\n",
+	len += scnprintf(buf + len, size - len, "Patch Version: 0x%04x\n",
 			 btc_ver->patch_ver);
-	len += scnprintf(buf + len, sizeof(buf) - len, "Board ID: 0x%04x\n",
+	len += scnprintf(buf + len, size - len, "Board ID: 0x%04x\n",
 			 board_id);
-	len += scnprintf(buf + len, sizeof(buf) - len, "Firmware Version: %s\n",
-			 build_info);
-
-	if (len > avail_room) {
-		bt_dev_warn(hdev, "memdump header truncated (%d -> %d bytes)",
-			    len, avail_room);
-		len = avail_room;
-		if (buf[len - 2] == '\n')
-			buf[len - 2] = ' ';
-		buf[len - 1] = '\n';
+
+	len += snprintf(buf + len, size - len, "Firmware Version: %s\n",
+			build_info);
+	if (len > size) {
+		len = size;
+		bt_dev_warn(hdev, "%s memdump header truncated",
+			    qhci_subsys_name(md->subsys));
 	}
 
-	skb_put_data(skb, buf, len);
+	memset(buf + len, 'P', size - len);
+	/* Avoid a blank line ('\n\n') in the header */
+	if (buf[size - 2] == '\n')
+		buf[size - 2] = ' ';
+	buf[size - 1] = '\n';
+
+	skb_put(hdr_skb, size);
+	skb_put_data(hdr_skb, HCI_DEVCD_HDR_END_MARKER, end_marker_len);
+
+	return hdr_skb;
 }
 
 /*
- * btusb_qcom_memdump_hdr - build the 512B external header
- * @hdev: the HCI device
- * @skb: the skb to build the header into
+ * Used as the qhci_dmp_hdr_t callback for qhci_devcd_register() to write
+ * USB-specific memdump header info.
  */
-static void btusb_qcom_memdump_hdr(struct hci_dev *hdev, struct sk_buff *skb)
+static int btusb_qcom_memdump_hdr(struct hci_dev *hdev, char *buf, size_t size)
 {
 	struct btusb_qcom *xport_data = btusb_qcom_xport_data(hdev);
-	int end_marker_len = sizeof(HCI_DEVCD_HDR_END_MARKER) - 1;
-	struct btqcom_data *qbt_data = hci_get_priv(hdev);
-	char buf[HCI_DEVCD_HDR_SIZE_MAX];
-	const char *vendor = "Qualcomm";
-	int avail_room;
 	int len = 0;
 
-	/*
-	 * compatible with the HCI devcoredump which appends '\0'.
-	 * Only qhci_devcd_complete() creates the devcoredump.
-	 */
-	len += scnprintf(buf + len, sizeof(buf) - len,
-			 "Bluetooth devcoredump\nState: %d\n",
-			 HCI_DEVCOREDUMP_DONE);
-	len += 1;
-
-	len += scnprintf(buf + len, sizeof(buf) - len, "Driver: %s\n",
-			 qbt_data->drv_name);
-	len += scnprintf(buf + len, sizeof(buf) - len, "Vendor: %s\n", vendor);
-	len += scnprintf(buf + len, sizeof(buf) - len, "Controller Name: %s\n",
-			 qbt_data->btc_name);
-	len += scnprintf(buf + len, sizeof(buf) - len, "Controller Category: %s\n",
-			 qbtc_category_name(qbt_data->category));
-
-	len += scnprintf(buf + len, sizeof(buf) - len, "VID: 0x%04x\n",
+	len += scnprintf(buf + len, size - len, "VID: 0x%04x\n",
 			 xport_data->idVendor);
-	len += scnprintf(buf + len, sizeof(buf) - len, "PID: 0x%04x\n",
+	len += scnprintf(buf + len, size - len, "PID: 0x%04x\n",
 			 xport_data->idProduct);
 
-	skb_put_data(skb, buf, len);
-
-	btqcom_memdump_hdr(hdev, skb);
-
-	/*
-	 * Deliberately overfill to skb's full 512 bytes, then leverage
-	 * btqcom_memdump_hdr_room() to trim it back to the expected boundary.
-	 */
-	avail_room = HCI_DEVCD_HDR_SIZE_MAX - skb->len;
-	memset(skb_put(skb, avail_room), 'P', avail_room);
-	btqcom_memdump_hdr_room(skb);
-	skb_put_data(skb, HCI_DEVCD_HDR_END_MARKER, end_marker_len);
+	return len;
 }
 
 /* Used as the notify_change_t callback for qhci_devcd_register(). */
 static void btusb_qcom_notify_memdump(struct hci_dev *hdev, int state)
 {
 	struct btusb_qcom *xport_data = btusb_qcom_xport_data(hdev);
 	struct btqcom_data *qbt_data = hci_get_priv(hdev);
-	enum devcoredump_state old_state;
-
-	old_state = qbt_data->md_state;
 
-	bt_dev_dbg(hdev, "memdump notify state: %s -> %s",
-		   hci_devcd_state_name(old_state),
-		   hci_devcd_state_name(state));
 	bt_dev_dbg(hdev, "misc_flags: 0x%lx", READ_ONCE(qbt_data->misc_flags));
-	bt_dev_dbg(hdev, "md_pending_flags: 0x%lx, md_submit_err: %d",
-		   READ_ONCE(qbt_data->md_pending_flags),
-		   READ_ONCE(qbt_data->md_submit_err));
+	bt_dev_dbg(hdev, "md_pending_flags: 0x%lx",
+		   READ_ONCE(qbt_data->md_pending_flags));
 
 	switch (state) {
 	case HCI_DEVCOREDUMP_IDLE:
 		break;
 	case HCI_DEVCOREDUMP_ACTIVE:
 		usb_autopm_get_interface_no_resume(xport_data->intf);
-		bt_dev_dbg(hdev, "memdump notify: get autopm refcount");
 		break;
 	case HCI_DEVCOREDUMP_TIMEOUT:
-		bt_dev_err(hdev, "memdump notify: %s", hci_devcd_state_name(state));
-		qbt_data->md_submit_err = -ETIMEDOUT;
-		qbt_data->md_pending_flags = 0;
+		WRITE_ONCE(qbt_data->md_pending_flags, 0);
 		test_and_clear_bit(QBT_MISC_MEMDUMP_INCOMING,
 				   &qbt_data->misc_flags);
 		fallthrough;
 	case HCI_DEVCOREDUMP_DONE:
 	case HCI_DEVCOREDUMP_ABORT:
 		usb_autopm_put_interface_no_suspend(xport_data->intf);
-		bt_dev_dbg(hdev, "memdump notify: put autopm refcount");
 		break;
 	}
 
-	qbt_data->md_state = state;
-
 	if (state == HCI_DEVCOREDUMP_TIMEOUT)
 		btqcom_reset_async(hdev, 0);
 }
 
 /* handle received memdump frame here */
 
 static inline void btqcom_reset_memdump(struct btqcom_memdump *md)
 {
 	memset(md, 0x00, sizeof(*md));
 	md->subsys  = QHCI_SUBSYS_INVALID;
 }
 
+static u32 btqcom_get_memdump_size_flags(struct btqcom_data *qbt_data,
+					 unsigned long *pending_flags)
+{
+	u32 dump_size;
+
+	if (qbt_data->category != QBTC_CAT_MSUBSYS) {
+		*pending_flags = QMD_FLAG_PENDING_BT;
+		return HCI_DEVCD_HDR_SIZE_MAX + qbt_data->md.size;
+	}
+
+	*pending_flags = QMD_FLAG_PENDING_BT | QMD_FLAG_PENDING_PERI;
+	dump_size = HCI_DEVCD_HDR_SIZE_MAX +
+		    btqcom_memdump_maxsize[QHCI_SUBSYS_BT] +
+		    HCI_DEVCD_HDR_SIZE_MAX +
+		    btqcom_memdump_maxsize[QHCI_SUBSYS_PERI];
+
+	if (qbt_data->flags & QBT_FLAG_HAS_TMEL) {
+		*pending_flags |= QMD_FLAG_PENDING_TMEL;
+		dump_size += HCI_DEVCD_HDR_SIZE_MAX +
+			     btqcom_memdump_maxsize[QHCI_SUBSYS_TMEL];
+	}
+
+	return dump_size;
+}
+
 /*
  * btqcom_submit_memdump - submit one memdump segment to QHCI devcoredump
  * @hdev: the HCI device the memdump comes from
  * @skb: the memdump segment payload
  *
  * See the "Multi-subsys memdump design" block above for the overall scheme
  * this implements.
  *
  * Return: 0 on success,
  *	1 if the memdump ended normally,
  *	a negative errno on failure.
  */
 static int btqcom_submit_memdump(struct hci_dev *hdev, struct sk_buff *skb)
 {
 	struct btqcom_data *qbt_data = hci_get_priv(hdev);
 	struct btqcom_memdump *md = &qbt_data->md;
-	unsigned int dump_size, seg_len;
 	bool is_first_subsys = false;
+	struct sk_buff *hdr_skb;
+	u32 dump_size = 0;
 	int ret = 0;
 
-	dump_size = 0;
-	seg_len = skb->len;
-
 	if (md->seqno == 0) {
 		if (!test_and_set_bit(QBT_MISC_MEMDUMP_INCOMING,
 				      &qbt_data->misc_flags)) {
 			/* wake the waiter in btusb_do_cmd_timeout_work() */
 			wake_up_var(&qbt_data->misc_flags);
 			is_first_subsys = true;
-			qbt_data->md_submit_err = 0;
-			qbt_data->md_submit_size = 0;
-			if (qbt_data->category == QBTC_CAT_MSUBSYS) {
-				qbt_data->md_pending_flags = QMD_FLAG_PENDING_BT |
-							     QMD_FLAG_PENDING_PERI;
-				dump_size = HCI_DEVCD_HDR_SIZE_MAX +
-					    btqcom_memdump_maxsize[QHCI_SUBSYS_BT] +
-					    HCI_DEVCD_HDR_SIZE_MAX +
-					    btqcom_memdump_maxsize[QHCI_SUBSYS_PERI];
-
-				if (qbt_data->flags & QBT_FLAG_HAS_TMEL) {
-					qbt_data->md_pending_flags |= QMD_FLAG_PENDING_TMEL;
-					dump_size += HCI_DEVCD_HDR_SIZE_MAX +
-						     btqcom_memdump_maxsize[QHCI_SUBSYS_TMEL];
-				}
-			} else {
-				qbt_data->md_pending_flags = QMD_FLAG_PENDING_BT;
-				dump_size = HCI_DEVCD_HDR_SIZE_MAX + md->size;
-			}
+			dump_size = btqcom_get_memdump_size_flags(qbt_data,
+								  &qbt_data->md_pending_flags);
 		}
 
 		bt_dev_info(hdev, "%s memdump incoming: %u bytes",
 			    qhci_subsys_name(md->subsys), md->size);
 		bt_dev_dbg(hdev, "md_pending_flags: 0x%lx",
 			   qbt_data->md_pending_flags);
 
 		if (is_first_subsys) {
 			ret = qhci_devcd_init(hdev, dump_size);
 			if (ret) {
 				kfree_skb(skb);
-				bt_dev_err(hdev, "init memdump failed: %pe",
-					   ERR_PTR(ret));
 				return ret;
 			}
 		}
 
-		if (!qbt_data->md_submit_err) {
-			struct sk_buff *hdr_skb;
-
-			hdr_skb = alloc_skb(HCI_DEVCD_HDR_SIZE_MAX, GFP_KERNEL);
-			if (hdr_skb) {
-				if (is_first_subsys)
-					btusb_qcom_memdump_hdr(hdev, hdr_skb);
-				else
-					btqcom_memdump_hdr(hdev, hdr_skb);
-				if (hdr_skb->len < HCI_DEVCD_HDR_SIZE_MAX)
-					skb_put_zero(hdr_skb,
-						     HCI_DEVCD_HDR_SIZE_MAX - hdr_skb->len);
-				ret = qhci_devcd_append(hdev, hdr_skb);
-			} else {
-				ret = -ENOMEM;
-			}
-			if (ret) {
-				qhci_devcd_abort(hdev);
-				kfree_skb(skb);
-				bt_dev_err(hdev, "append memdump header failed: %pe",
-					   ERR_PTR(ret));
-				return ret;
-			}
-			qbt_data->md_submit_size += HCI_DEVCD_HDR_SIZE_MAX;
-			bt_dev_info(hdev, "%s memdump header appended: %u bytes",
-				    qhci_subsys_name(md->subsys), HCI_DEVCD_HDR_SIZE_MAX);
-		}
-	}
-
-	ret = qbt_data->md_submit_err;
-	if (ret) {
-		kfree_skb(skb);
-	} else {
-		ret = qhci_devcd_append(hdev, skb);
-		if (unlikely(ret)) {
+		hdr_skb = btqcom_memdump_hdr(hdev, is_first_subsys);
+		if (IS_ERR(hdr_skb))
+			ret = PTR_ERR(hdr_skb);
+		else
+			ret = qhci_devcd_append(hdev, hdr_skb);
+		if (ret) {
 			qhci_devcd_abort(hdev);
-			bt_dev_err(hdev, "append memdump failed: %pe", ERR_PTR(ret));
-		} else {
-			md->submit_size += seg_len;
-			qbt_data->md_submit_size += seg_len;
+			kfree_skb(skb);
+			return ret;
 		}
+		bt_dev_info(hdev, "%s memdump header appended: %u bytes",
+			    qhci_subsys_name(md->subsys), HCI_DEVCD_HDR_SIZE_MAX);
 	}
 
+	ret = qhci_devcd_append(hdev, skb);
+	if (ret)
+		qhci_devcd_abort(hdev);
+
 	if (md->seqno != QHCI_MEMDUMP_SEQ_LAST)
 		return ret;
 
-	if (md->submit_size == md->size)
-		bt_dev_info(hdev, "%s memdump fully collected",
-			    qhci_subsys_name(md->subsys));
-	else
-		bt_dev_err(hdev, "%s memdump partially collected %u/%u bytes",
-			   qhci_subsys_name(md->subsys), md->submit_size, md->size);
-
 	qbt_data->md_pending_flags &= ~qmd_subsys_to_flag(md->subsys);
 	if (qbt_data->md_pending_flags) {
 		bt_dev_dbg(hdev, "md_pending_flags: 0x%lx",
 			   qbt_data->md_pending_flags);
 		return ret;
 	}
 
 	if (test_and_clear_bit(QBT_MISC_MEMDUMP_INCOMING, &qbt_data->misc_flags))
 		bt_dev_dbg(hdev, "clear MEMDUMP_INCOMING on memdump completion");
 
-	if (ret) {
-		bt_dev_err(hdev, "memdump complete failed: %pe", ERR_PTR(ret));
-		return ret;
-	}
+	if (!ret)
+		ret = qhci_devcd_complete(hdev);
 
-	ret = qhci_devcd_complete(hdev);
-	if (ret) {
-		qhci_devcd_abort(hdev);
-		bt_dev_err(hdev, "memdump complete failed: %pe", ERR_PTR(ret));
-	} else {
-		ret = 1;
-		bt_dev_info(hdev, "memdump completed: %u bytes",
-			    qbt_data->md_submit_size);
-	}
-	return ret;
+	return ret < 0 ? ret : 1;
 }
 
 /*
  * btqcom_handle_memdump - handle one memdump segment
  * @hdev: the HCI device the @skb comes from
  * @skb: the memdump segment to handle
  *
  * Return: 0 on success,
@@ -1506,25 +1412,19 @@ static int btqcom_handle_memdump(struct hci_dev *hdev, struct sk_buff *skb)
 	ret = btqcom_submit_memdump(hdev, skb);
 	if (seq_no != QHCI_MEMDUMP_SEQ_LAST)
 		md->seqno = seq_no + 1;
 
 	goto out_reset_md;
 
 out_abort_md:
 	kfree_skb(skb);
-	if (qbt_data->md_pending_flags && !qbt_data->md_submit_err) {
-		qhci_devcd_abort(hdev);
-		bt_dev_err(hdev, "abort memdump");
-	}
+	qhci_devcd_abort(hdev);
 
 out_reset_md:
-	if (ret < 0 && !qbt_data->md_submit_err)
-		qbt_data->md_submit_err = ret;
-
 	if (seq_no == QHCI_MEMDUMP_SEQ_LAST)
 		btqcom_reset_memdump(md);
 
 	return ret;
 }
 
 /*
  * ============================================================================
@@ -2926,19 +2826,16 @@ static int btusb_do_reset_work(struct hci_dev *hdev, void *type)
 {
 	struct btusb_qcom *xport_data = btusb_qcom_xport_data(hdev);
 	struct gpio_desc *reset_gpio = xport_data->reset_gpio;
 	struct btqcom_data *qbt_data = hci_get_priv(hdev);
 	int ret;
 
 	bt_dev_dbg(hdev, "%s reset: misc_flags(0x%lx)", (char *)type,
 		   READ_ONCE(qbt_data->misc_flags));
-	bt_dev_dbg(hdev, "md_state: %s, md_submit_err: %d",
-		   hci_devcd_state_name(READ_ONCE(qbt_data->md_state)),
-		   READ_ONCE(qbt_data->md_submit_err));
 
 	if (test_and_set_bit(QBT_MISC_RESET_ACTIVE, &qbt_data->misc_flags)) {
 		bt_dev_info(hdev, "reset already in progress");
 		return 0;
 	}
 
 	if (xport_data->prepare_reset)
 		xport_data->prepare_reset(hdev);
@@ -3001,18 +2898,17 @@ static void btqcom_reset_async(struct hci_dev *hdev, unsigned int delay_ms)
  */
 static int btusb_do_cmd_timeout_work(struct hci_dev *hdev,
 				     void *data __maybe_unused)
 {
 	struct btqcom_data *qbt_data = hci_get_priv(hdev);
 	unsigned int wait_ms = 0;
 	int ret = 0;
 
-	if (!(qbt_data->flags & QBT_FLAG_MEMDUMP) ||
-	    !(qbt_data->flags & QBT_FLAG_CMD_TIMEOUT_MEMDUMP))
+	if (!(qbt_data->flags & QBT_FLAG_CMD_TIMEOUT_MEMDUMP))
 		goto out_reset;
 
 	switch (qbt_data->category) {
 	case QBTC_CAT_LEGACY:
 		return -EOPNOTSUPP;
 	case QBTC_CAT_UNIFIED:
 		wait_ms = 800;
 		ret = qbt_error_fatal_cmd(hdev);
@@ -3092,38 +2988,28 @@ static void btusb_qcom_reset(struct hci_dev *hdev)
 	btqcom_reset_async(hdev, 0);
 }
 
 /* Implements hdev->hw_error(). */
 static void btqcom_hw_error(struct hci_dev *hdev, u8 code)
 {
 	const char *subsys_name = qhci_subsys_name(QHCI_SUBSYS_PERI);
 	struct btqcom_data *qbt_data = hci_get_priv(hdev);
-	int res;
 
 	if (!test_bit(QBT_MISC_HWERR_PERI, &qbt_data->misc_flags)) {
 		set_bit(QBT_MISC_HWERR_BT, &qbt_data->misc_flags);
 		subsys_name = qhci_subsys_name(QHCI_SUBSYS_INVALID);
 	}
 
 	bt_dev_info(hdev, "%s hardware error (0x%02x)", subsys_name, code);
 	bt_dev_dbg(hdev, "md_pending_flags: 0x%lx", qbt_data->md_pending_flags);
-	bt_dev_dbg(hdev, "md_submit_err: %d", qbt_data->md_submit_err);
 
-	if (qbt_data->md_pending_flags && !qbt_data->md_submit_err) {
-		res = qhci_devcd_complete(hdev);
-		if (res)
-			bt_dev_err(hdev, "memdump complete on %s hardware error failed: %pe",
-				   subsys_name, ERR_PTR(res));
-		else
-			bt_dev_info(hdev, "memdump completed on %s hardware error: %u bytes",
-				    subsys_name, qbt_data->md_submit_size);
-	}
+	qhci_devcd_complete(hdev);
 
-	qbt_data->md_pending_flags = 0;
+	WRITE_ONCE(qbt_data->md_pending_flags, 0);
 
 	if (test_and_clear_bit(QBT_MISC_MEMDUMP_INCOMING, &qbt_data->misc_flags))
 		bt_dev_dbg(hdev, "clear MEMDUMP_INCOMING on %s hardware error", subsys_name);
 }
 
 static int btusb_qcom_shutdown_unified(struct hci_dev *hdev)
 {
 	struct btqcom_data *qbt_data = hci_get_priv(hdev);
@@ -4053,21 +3939,18 @@ static void devm_btusb_qcom_deinit(void *data)
 {
 	struct btqcom_data *qbt_data = data;
 	struct btusb_qcom *xport_data;
 
 	if (!qbt_data->inited)
 		return;
 
 	xport_data = qbt_data->xport_data;
-	if (qbt_data->md_ready) {
-		qhci_devcd_abort(qbt_data->hdev);
-		mutex_destroy(&qbt_data->devcd.lock);
-		qbt_data->md_ready = false;
-	}
+	qhci_devcd_abort(qbt_data->hdev);
+	mutex_destroy(&qbt_data->devcd.lock);
 	mutex_destroy(&qbt_data->req_mutex);
 	mutex_destroy(&xport_data->tx_mutex);
 
 	qbt_data->inited = false;
 	bt_dev_dbg(qbt_data->hdev, "btusb qcom deinited");
 }
 
 static void __maybe_unused btusb_qcom_deinit(struct btqcom_data *qbt_data)
@@ -4084,28 +3967,26 @@ static void __maybe_unused btusb_qcom_deinit(struct btqcom_data *qbt_data)
  * e.g. @fw_dir and @fw_logging.
  *
  * Return: 0 on success, or a negative errno on failure.
  */
 static int btusb_qcom_init(struct btqcom_data *qbt_data)
 {
 	struct btusb_qcom *xport_data = qbt_data->xport_data;
 	struct hci_dev *hdev = qbt_data->hdev;
+	unsigned int timeout_ms = 8000;
 	int res;
 
 	/* just in case the BTC has been reporting memdump */
-	if (qbt_data->md_ready)
+	if (qbt_data->inited)
 		qhci_devcd_abort(hdev);
 
 	WRITE_ONCE(qbt_data->misc_flags, 0);
 	WRITE_ONCE(qbt_data->work_flags, 0);
 
-	qbt_data->md_state = HCI_DEVCOREDUMP_IDLE;
-	qbt_data->md_submit_err = 0;
-	qbt_data->md_submit_size = 0;
 	qbt_data->md_pending_flags = 0;
 	btqcom_reset_memdump(&qbt_data->md);
 
 	WRITE_ONCE(qbt_data->req, NULL);
 	WRITE_ONCE(qbt_data->req_state, QHCI_REQ_DONE);
 
 	if (qbt_data->inited)
 		return 0;
@@ -4134,26 +4015,21 @@ static int btusb_qcom_init(struct btqcom_data *qbt_data)
 
 	hdev->set_bdaddr        = btqcom_set_bdaddr;
 	hdev->reset             = btusb_qcom_reset;
 	hdev->shutdown          = btusb_qcom_shutdown;
 	hdev->hw_error          = btqcom_hw_error;
 	hdev->handle_ev_vendor  = btqcom_handle_ev_vendor;
 	hdev->recv_vendor_pkt   = btqcom_recv_vendor_pkt;
 
-	qbt_data->md_ready = false;
-	if (qbt_data->flags & QBT_FLAG_MEMDUMP) {
-		unsigned int timeout_ms = 8000;
-
-		if (qbt_data->category == QBTC_CAT_MSUBSYS)
-			timeout_ms = 12000;
-		qhci_devcd_register(hdev, btusb_qcom_trigger_memdump, NULL,
-				    btusb_qcom_notify_memdump, timeout_ms);
-		qbt_data->md_ready = true;
-	}
+	if (qbt_data->category == QBTC_CAT_MSUBSYS)
+		timeout_ms = 12000;
+	qhci_devcd_register(hdev, btusb_qcom_trigger_memdump,
+			    btusb_qcom_memdump_hdr,
+			    btusb_qcom_notify_memdump, timeout_ms);
 
 	/* pairs with smp_load_acquire() in btusb_qcom_disconnect() */
 	smp_store_release(&qbt_data->inited, true);
 
 	bt_dev_dbg(hdev, "btusb qcom inited");
 	return 0;
 }
 
@@ -4275,17 +4151,16 @@ static int btqcom_post_setup(struct hci_dev *hdev)
 	struct btqcom_data *qbt_data = hci_get_priv(hdev);
 	struct qbtc_subsys_data *subsys_data;
 	char *build_info = NULL;
 	char buf[512];
 	int len = 0;
 	int res;
 
 	bt_dev_dbg(hdev, "flags: 0x%lx", qbt_data->flags);
-	bt_dev_info(hdev, "memdump ready? %s", str_yes_no(qbt_data->md_ready));
 
 	qbt_config_fw_logging(hdev, qbt_data->fw_logging);
 
 	hci_set_hw_info(hdev, "%s", qbt_data->btc_name);
 	if (qbt_data->category == QBTC_CAT_MSUBSYS) {
 		subsys_data = &qbt_data->subsys[QBTC_SUBSYS_PERI];
 		if (subsys_data->build_info[0] == '\0') {
 			res = qperi_get_subsys_build_info(hdev, QHCI_SUBSYS_PERI,
@@ -4431,18 +4306,17 @@ int btusb_qcom_disconnect(struct hci_dev *hdev)
 
 	/* pairs with smp_store_release() in btusb_qcom_init() */
 	if (!smp_load_acquire(&qbt_data->inited))
 		return 0;
 
 	bt_dev_dbg(hdev, "disconnection: misc_flags(0x%lx)",
 		   READ_ONCE(qbt_data->misc_flags));
 
-	if (qbt_data->md_ready)
-		qhci_devcd_abort(hdev);
+	qhci_devcd_abort(hdev);
 
 	qperi_tx_sync_cancel_sync(hdev, -ENODEV);
 	if (test_and_clear_bit(QBT_MISC_CMD_TIMEOUT, &qbt_data->misc_flags)) {
 		wake_up_var(&qbt_data->misc_flags);
 		bt_dev_dbg(hdev, "wake command-timeout waiter on disconnection");
 	}
 	disable_delayed_work_sync(&qbt_data->dwork);
 

-- 
2.34.1

