Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407722;
	b=JEMG0VC5od0+3AhszBHo8FhPGBGoU4uC7JRibkMjNZTBaNqWdDI4vSf3IXePMd3CZORp
	 4ywt5BfIOkXpSrmT+G72suHQfBqVIpDR6ZOUearo1VKXpiSuIQcgcgTC79P4tJAcaHjdy
	 6+onji+z98XYrjRR0CKF4jvlAxm5sg1eupHlh2szOqQKNJCwacFzFjb2vRTAkHQQjnEZW
	 jgNZ2hp/D+f0gWCRTVkTcLA7/mIzeEju/qAtRYY/wFdoEN8MHYDvKffhJ43Mx6Jq6JgQ4
	 6tu9Pbq5zQhbGhahBBUsXzj6PKQetJGqHdXM78q0g3gglroHw+OQhUlxWWW2mWbFwRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407722;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4o41513Wl+Q0L1Ne0SZxLtbYTgL1Jy4OpvF7yw1wLDQ=;
	b=sWx3BWDwYpJzZfsxZO6Fns7CzOc3QSD7b0sTJIOM51EnZGu8tMAILtR/hOGHOpE/3AGj
	 G+DnnR3ma0z8EO5S3i7x97ihnMApbdUfjqIHtWSSAthrXSIjbytMFrPfTA6BgN78MZacW
	 8QcukeeCz8IRM1TDLdylYhgbss0cuIbPjcbH8+u/Qf1IkEmF0wmD7gEWYvDbiuEeNU7fH
	 SlhOw5ysylpiSx8rzsbz5lzk1GraRCxZ4teC7ws6ofiPeosa6rq8MEXAVlW7z3Ft7FjW+
	 aVOdZXLerD/r9HDCi8o0YgC39XlSwzWRFxxhPqb9PUQeur06QL56fx+373zWwYv/ClQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AJ0bFwC9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0Vz9rjc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA81F606A327
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA81F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AJ0bFwC9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0Vz9rjc
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1b3Em2147359
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:55:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4o41513Wl+Q0L1Ne0SZxLt
	bYTgL1Jy4OpvF7yw1wLDQ=; b=AJ0bFwC9hIFT0rj8hkVqmTQh/4VOP/GqIhNRJC
	vAys6R8B0FrGBxiIXtiv2qosuS8qE1vwREbpqmAJMGZnjNvKp+9e2ZH+RrifcHiT
	/5Nmho5CxvXnhTK1GkVNRxPklk/PkIV0IeSPrRW80AnJZi9TcfB02ka07XgxgwBr
	BJNs50RIcXWQ3RZDR8GaSbmhyxmniPYoEJ1XHZtLwY5z0uhebaWwbWWdy720Cf3l
	2I6XU7YiMFK49Z4X19uOdVNMvmgXBsbmKl+EXHzdJXP89goapBBJHQGBPOyBCROS
	YMPqOTQ40HU8vFiIO1XndAnatrL8u4Ih2qFOnpFaniGq8YkA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7smws-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:55:20 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3838b531addso288796eec.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 23:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407719; x=1798012519; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4o41513Wl+Q0L1Ne0SZxLtbYTgL1Jy4OpvF7yw1wLDQ=;
        b=i0Vz9rjcSHjAAFydWWn7N9WJMbbk9ZyJsEhiZDi4tHjI6DzzuieICaDQmHR1Kd6Qps
         ysRdtPgbGOsMF+FRw7aIzHrcdz5M3Nsf8LQ3z8F/TSRG2Qx+cissZsvckHiZ0EjD2FPG
         IxNW3TK4fi6TkO0OU7gDIYxUyv0oyzmOZzut6vaqSeMQ54pLYaZOTjpcbGihWfLvLba+
         satMZ0HjuXMyOwgmws7u/CmC5uvDzdgVa9KsoDGIBn33ONYD9zqHLKMrCyR/CK4Pl8r8
         KmRuvO60p03k5aOBNfA3zktawj2ZpI55VPK7qQIdU92Dp2NSh/IC4+bZGnGbw0w/bZ5H
         eiTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407719; x=1798012519;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4o41513Wl+Q0L1Ne0SZxLtbYTgL1Jy4OpvF7yw1wLDQ=;
        b=UGxsaZK5kavpdk7xAOrUJMN41WqPERjXb1L7UYrWrpAy1y7Ze78atiuKsb6u4hca//
         4Z/h9/ywmP4tP9EDJRlZRHX3HeCjgIpNQ7dDdspe75TfdXNJo5B8T/2D50OZvwCupA/x
         fqw+y6Lz3GWwg3fwMxwKmiEeW25gTy8dHJZcadWMjbnAZxfv5+LkG8moGEIRwdZCzDQp
         P36x26nhey8zTbQY+RtU8UJod3KQpDz/hT+hKn/NkvuVTqkBWTUcy4R0JMEnylbJ0EcE
         DloWS9FzqZqICSgLkDeMwsSL2hwLo5yYYnh1FRuJ0r9+8Jxg+iuLJ/mhWKbQ++N6hjmx
         +j5A==
X-Forwarded-Encrypted: i=1; AL+hErHBaILn40O2bw0wal5x895k3axKHOOkD7xE7l6a/5Zkevrs3vw6sLaZ9KwyBXlgSV88O1ojlPslYuz5RAEu5DY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8QDt426oDlEY2Fq2BDlO6NV7bdtfwKiv1vzvljCq2/ilk94aB
	oYskg80/bPdLmyUZlxwRZR4tGqHp/J5VW9bUlFo5oWhvmKe2iCwz28HtxqBtD8ezFYJIxLhZYCO
	qIgFGHxb/SaJ9NNaUnYd4+kaM2tqhWG7ObwGZN5eUU6cUxOnjnEKzpsataEdL1VvqSXpI9lrXi4
	fk7nx/kw==
X-Gm-Gg: AZFdTZeLSumP4gHaR3ux6rG/i4I1nn6+pxQIv5Ig/7vsfrHu3rT9MT4zt4xjKs4EJfi
	5KKjdZRhv47wnsfb8UtcDl0VJtUh+luVNeVic5mBCYZ6QZePAsFTijnVA60E7AYkvA6d4fH6XA3
	yQKyb5JiiKSqPiV1sM4ECtPNUsp4BsbXyGrK9So3MpwMs1wVov5MUxULml2QBUm8aGFA62h/mwE
	PxKy0Qr+Klj3WvUaQWuyqc18Liyf9O3BWW2SXyO3nB2TKgn8aXtNQfJ5dB8CInwzySVCq2SAoYf
	IlhUoLhDhBrGPEupFGsqndjkjqoXV9Ap4eXruY0ilXWJFLQJs08BLCTyLGl0nzl2SAiF0wzhKMO
	Gc1J1fxpkUEbkdxqXq6fzLWV0siagJ+MJcr++JS04vLM8kv2oELIHoUFFSi7+gGdC18wo4ztGUj
	PRsJJnyT1o4uOUx+IvWwnxxTiAnHLbJsU=
X-Received: by 2002:a05:701a:6982:20b0:1b6:2f33:5324 with SMTP id a92af1059eb24-1b84c45bb17mr2734322c88.0.1797407719356;
        Tue, 15 Dec 2026 23:55:19 -0800 (PST)
X-Received: by 2002:a05:701a:6982:20b0:1b6:2f33:5324 with SMTP id a92af1059eb24-1b84c45bb17mr2734307c88.0.1797407718748;
        Tue, 15 Dec 2026 23:55:18 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm9117772c88.6.2026.12.15.23.55.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:55:18 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 23:55:14 -0800
Subject: [PATCH] Bluetooth: btusb: QCA: Add board IDs 0x0310 and 0x0312 for
 QCA2066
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
Message-Id: <20261215-btusb_qca2066-v1-1-62bffc20b2c8@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAOFDImsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3aSS0uKk+MLkRCMDMzNdEyMLc1MjEzOj5DQLJaCegqLUtMwKsHn
 RsRB+cWlSVmpyCcgQpdpaAP3czWpxAAAA
X-Change-ID: 20261215-btusb_qca2066-428752462cf8
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, Zijun Hu <zijun.hu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXy126CS9O4Ev9
 5mdJGBg8AV9pVRw4EK61K/xWCR2CsJp0ktnkHh45VaeOWEwDiPECi3F+Dbov6l6k8Oa2hugLhCT
 yylXIFDncY+XosdaoCYd0Kh3E+ASRtDeP2R5GeszTwdRvm90DAwtLU87X38wuJ3JClQ9OO6GLZw
 /Q6F2lDoOzACeTzYmvXrL2KszdA8/JyTlUPrt+3WmQ7xAqaCjLV0uPiPiniMxgfbxllCBO9vrqE
 4ijdniDNFDVox3K/LJmDHThh4Q5moaeqY69qm2n1sr/j4HeaMCLAq5JuoTD1kauFBwTV0Mf6SfE
 UQEnvjALI2+OPOp78zrBbhuitpNKOecXoTryOM0ifCYTdYVD3K9OxmdEN2ce/ALuYthReykZKqv
 6pVmhjLIVSOtgFi4bCaOBnpXjkXVHk/XQ2GjVDjm5sGKkyTxWNn7/M99bekTX6bAzuw9q8Y51BB
 mhb+Ya5CgvK/+vp0VvA==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b2243e8 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=JQB94e62CXEBIIISmtcA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX19O4Q2VRQrVV
 TA/CQPcGfxFeWeqpOq83XNUiFha83kr9vMzOJ+2PnGhFyNXE9Z6WNl+urNVs4ve5Qi0gLN6hAxf
 hpB7mmeXkBEXEV1W8MwhEo9/TFuEtUo=
X-Proofpoint-ORIG-GUID: mF3T3gahCng9qrYWhw-ScCz6TuDSNG1B
X-Proofpoint-GUID: mF3T3gahCng9qrYWhw-ScCz6TuDSNG1B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

There are QCA2066 (ROM version 0x00130201) modules with board IDs
0x0310 and 0x0312 for custom requirements. They need the board
specific firmware from the 'qca/QCA2066/' directory of linux-firmware.

To ensure the right firmware is downloaded and Bluetooth comes up,
add entries for these board IDs to qca_custom_btfws[].

Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
 drivers/bluetooth/btusb_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 1390dbd0988d..a6df8f42c14e 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -3643,16 +3643,18 @@ static const struct qca_device_info qca_devices_table[] = {
 	{ 0x00130200, 40, 4, 16 }, /* WCN6855 2.0 */
 	{ 0x00130201, 40, 4, 16 }, /* WCN6855 2.1 */
 	{ 0x00190200, 40, 4, 16 }, /* WCN785x 2.0 */
 };
 
 static const struct qca_custom_firmware qca_custom_btfws[] = {
 	{ 0x00130201, 0x030A, "QCA2066" },
 	{ 0x00130201, 0x030B, "QCA2066" },
+	{ 0x00130201, 0x0310, "QCA2066" },
+	{ 0x00130201, 0x0312, "QCA2066" },
 	{ },
 };
 
 static u16 qca_extract_board_id(const struct qca_version *ver)
 {
 	u16 flag = le16_to_cpu(ver->flag);
 	u16 board_id = 0;
 

---
base-commit: d01a7af308a4190533103debd3ac7604c3189018
change-id: 20261215-btusb_qca2066-428752462cf8

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

